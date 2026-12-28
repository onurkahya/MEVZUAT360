"""Offline pilot importer. Inputs: official rendered HTML, visible text, PDF text, TL icon.
Fail closed on unexpected structure or differing normalized text. No network, no credentials.
Requires lxml; PDF text obtained with pdftotext -layout.
"""
from pathlib import Path
import re, unicodedata, hashlib, json, base64, copy
from lxml import html
P=Path(__file__).resolve().parent
norm=lambda s: re.sub(r'\s+', '', unicodedata.normalize('NFC',s))
sha=lambda s:hashlib.sha256(s.encode('utf-8')).hexdigest()
raw=(P/'source.html.txt').read_text()
source=(P/'source.txt').read_text()
pdf=(P/'pdf.txt').read_text()
assert norm(source)==norm(pdf), 'PDF/HTML disagreement: stop'
root=html.fragment_fromstring(raw,create_parent='div')
d=root.xpath('.//div[@class="WordSection1"]')[0]
assert norm(d.text_content())==norm(source), 'DOM/source disagreement: stop'
icon=(P/'tl.png').read_bytes()
assert icon.startswith(b'\x89PNG\r\n\x1a\n') and len(icon)<10000
allowed={'div','p','b','strong','i','em','span','sup','sub','table','tbody','thead','tr','td','th','a','img','br','u'}
for e in d.iter():
    assert isinstance(e.tag,str) and e.tag in allowed, f'Unexpected element {e.tag}'
    keep={}
    if e.tag in ('td','th'):
        for k in ('colspan','rowspan'):
            if e.get(k): assert e.get(k).isdigit(); keep[k]=e.get(k)
    if e.tag=='img':
        assert e.get('src')=='7.5.19819_dosyalar/image001.png'
        keep={'src':'data:image/png;base64,'+base64.b64encode(icon).decode(),'alt':'Türk lirası simgesi'}
    if e.tag=='a':
        # Preserve original broken HTTP source link as metadata, not a live external link.
        keep={'data-original-href':e.get('href','')}
        e.tag='span'
    e.attrib.clear(); e.attrib.update(keep)
els=list(d)
starts=[]
for i,e in enumerate(els):
    m=re.match(r'^MADDE\s+(\d+)\s*[–-]',e.text_content().strip())
    if m: starts.append((int(m.group(1)),i))
assert [n for n,i in starts]==list(range(1,17))
assert len(d.xpath('.//img'))==1
for n,i in starts: els[i].set('id',f'madde-{n}')
# Article ends before the next article heading, or before chapter heading / footnotes.
foot=next(i for i,e in enumerate(els) if re.match(r'^_{5,}$',e.text_content().strip()))
table=next(i for i,e in enumerate(els) if e.xpath('.//table'))
assert len([e for e in els[foot+1:table] if re.match(r'^\([1-4]\)',e.text_content().strip())])==4
assert '30/1/2026' in els[table].text_content() and '33153' in els[table].text_content()
def h(e): return html.tostring(e,encoding='unicode',with_tail=False,method='html')
articles=[]
for pos,(n,i) in enumerate(starts):
    end=starts[pos+1][1]-1 if pos+1<len(starts) else foot
    if n in (4,10): end-=2
    title=els[i-1].text_content().strip()
    fragment=''.join(h(e) for e in els[i-1:end])
    articles.append((str(n),title,n,'article',fragment,f'madde-{n}'))
els[foot].set('id','dipnotlar'); els[table].set('id','degisiklik-tablosu')
articles += [('Dipnotlar','Dipnotlar',17,'footnote',''.join(h(e) for e in els[foot:table]),'dipnotlar'),('Değişiklik tablosu','Resmî Gazete ve değişiklik tarihleri',18,'other',h(els[table]),'degisiklik-tablosu')]
full=h(d)
assert norm(html.fragment_fromstring(full).text_content())==norm(source)
assert len(articles)==18
assert not re.search(r'<(?:script|iframe|object|embed|style)\b|\son\w+=',full,re.I)
(P/'VER-003_pilot.html').write_text('<!doctype html><html lang="tr"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Fiyat Etiketi Yönetmeliği</title><body>'+full+'</body></html>')
q=lambda s:"'"+str(s).replace("'","''")+"'"
url='https://www.mevzuat.gov.tr/MevzuatMetin/yonetmelik/7.5.19819.htm'
pdfurl='https://mevzuat.gov.tr/File/GeneratePdf?mevzuatNo=19819&mevzuatTur=KurumVeKurulusYonetmeligi&mevzuatTertip=5'
info={'method':'official_html_pdf_text_comparison','verified_date':'2026-12-28','normalized_chars':len(norm(source)),'text_match':True,'article_count':16,'footnote_count':4,'temporary_article_count':0,'annex_count':0,'change_table':True,'embedded_official_tl_png':True,'source_text_sha256':sha(source),'pdf_text_sha256':sha(pdf),'html_sha256':sha(full)}
sql=['-- VER-003, single verified pilot. Do not run if source already exists.','begin;', 'do $pilot$ declare l uuid; v uuid; begin',f"insert into public.legislation(title,legislation_number,legislation_type,category,source_url,official_pdf_url,publication_date,entry_into_force,is_active,source_identifier) values('Fiyat Etiketi Yönetmeliği','19819','Yönetmelik','Tüketicinin Korunması',{q(url)},{q(pdfurl)},'2014-06-28','Yayımı tarihinde',false,'mevzuat:7:5:19819') returning id into l;",f"insert into public.legislation_versions(legislation_id,version_number,full_html,source_text,verification_details,sha256_hex,imported_from_url,publication_status,verified_at) values(l,1,{q(full)},{q(source)},{q(json.dumps(info,ensure_ascii=False))}::jsonb,{q(sha(full))},{q(url)},'verified',now()) returning id into v;"]
for number,title,order,kind,fragment,anchor in articles:
    sql.append(f"insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,{q(number)},{q(title)},{order},{q(kind)},{q(fragment)},{q(anchor)});")
sql += ["if not exists(select 1 from public.legislation_versions where id=v and sha256_hex=encode(extensions.digest(convert_to(full_html,'UTF8'),'sha256'),'hex')) then raise exception 'SHA-256 mismatch'; end if;","if (select count(*) from public.legislation_articles where version_id=v and article_kind='article')<>16 then raise exception 'Missing article'; end if;","update public.legislation_versions set publication_status='published',published_at=now() where id=v;","update public.legislation set current_version_id=v,is_active=true,last_successful_check_at=now(),last_text_change_at=now() where id=l;","insert into public.legislation_update_history(legislation_id,new_version_id,change_status,initiation_source,update_method,approval_status) values(l,v,'first_import','admin','official_html_pdf_verified','not_required');","end $pilot$;","commit;"]
(P/'VER-003_pilot.sql').write_text('\n'.join(sql)+'\n')
(P/'VER-003_verification.json').write_text(json.dumps(info,ensure_ascii=False,indent=2)+'\n')
print(json.dumps(info,ensure_ascii=False,indent=2))
