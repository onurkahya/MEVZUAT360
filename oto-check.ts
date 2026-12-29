// Supabase Edge Function: yon-check / index.ts. No credentials in this file.
import { createClient } from "npm:@supabase/supabase-js@2.49.8";
import { parseHTML } from "npm:linkedom@0.18.12";
const origin="https://onurkahya.github.io";
const headers={"Cache-Control":"no-store"};
const reply=(body:unknown,status=200)=>Response.json(body,{headers,status});
const norm=(s:string)=>s.normalize('NFC').replace(/\s+/gu,' ').trim();
const digest=async(s:string)=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(s))),n=>n.toString(16).padStart(2,'0')).join('');
function requireValid(ok:unknown){if(!ok)throw Error('Incomplete source')}
async function source(url:string){
 const r=await fetch(url,{redirect:'error',signal:AbortSignal.timeout(12000),credentials:'omit'});
 if(!r.ok){const e=Error('HTTP');e.name=r.status===429?'RateLimit':r.status>=500?'TransientHTTP':'HTTP';throw e}
 requireValid(r.headers.get('content-type')?.toLowerCase().includes('text/html')&&r.body);
 const reader=r.body!.getReader(),chunks:Uint8Array[]=[];let size=0;
 try{while(true){const {value,done}=await reader.read();if(done)break;
 size+=value.length;requireValid(size<=2000000);chunks.push(value)}}finally{await reader.cancel()}
 const bytes=new Uint8Array(size);let offset=0;
 for(const part of chunks){bytes.set(part,offset);offset+=part.length}
 const encoding=/charset\s*=\s*["']?(windows-1254|iso-8859-9)/i.test((r.headers.get('content-type')||'')+new TextDecoder().decode(bytes.slice(0,2048)))?'windows-1254':'utf-8';
 const raw=new TextDecoder(encoding,{fatal:true}).decode(bytes);
 requireValid(/<\/body\s*>/i.test(raw)&&/<\/html\s*>/i.test(raw));
 return raw
}
export function parse(raw:string,title:string,num:string){
 const {document}=parseHTML(raw),body=document.body;
 if(num==='19819'){
  const images=Array.from(body.querySelectorAll('img'));
  requireValid(images.length===1);
  const img=images[0];
  requireValid(img.getAttribute('src')==='7.5.19819_dosyalar/image001.png'&&img.getAttribute('width')==='9'&&img.getAttribute('height')==='12'&&/Türk Lirası/.test(norm(img.closest('p')?.textContent||'')));
  img.replaceWith(document.createTextNode('₺'));
 }
 requireValid(body&&!body.querySelector('script,iframe,object,embed,form,svg,img,style,link,math,template,video,audio'));
 const allowed=new Set('div p b strong i em span sup sub table tbody thead tfoot tr td th a br u s strike del ins h1 h2 h3 h4 h5 h6 ol ul li dl dt dd blockquote hr pre code caption colgroup col section article small center'.split(' '));
 for(const node of Array.from(body.querySelectorAll('*'))){
  requireValid(allowed.has(node.localName));
  for(const attr of Array.from(node.attributes)){
   requireValid(!/^on/i.test(attr.name)&&attr.name!=='hidden'&&!/display\s*:\s*none/i.test(attr.value));
   if(!(/^(colspan|rowspan)$/.test(attr.name)&&/^\d{1,3}$/.test(attr.value)))node.removeAttribute(attr.name)
  }
 }
 const text=norm(body.textContent||'');
 requireValid(text.toLocaleUpperCase('tr-TR').includes(title.toLocaleUpperCase('tr-TR'))&&/Yürürlük/i.test(text)&&/Yürütme/i.test(text));
 const tables=Array.from(body.querySelectorAll('table')).filter(t=>/Değişiklik\s*Yapan/i.test(t.textContent||''));
 requireValid(tables.length===1);
 const table=tables[0],dates:string[]=[];
 let changes=false;
 for(const tr of Array.from(table.querySelectorAll('tr'))){
  const cells=Array.from(tr.querySelectorAll('td,th'),c=>norm(c.textContent||''));
  if(/Değişiklik\s*Yapan/i.test(cells.join(' '))){changes=true;continue}
  if(!changes)continue;
  cells.forEach((c,i)=>{
   const m=c.match(/^(\d{1,2})[./](\d{1,2})[./](\d{4})$/);
   if(!m)return;
   const date=m[3]+'-'+m[2].padStart(2,'0')+'-'+m[1].padStart(2,'0');
   requireValid(new Date(date).toISOString().slice(0,10)===date&&Date.parse(date)<=Date.now()+10800000&&/^\d{4,6}$/.test(cells[i+1]));
   dates.push(date+' / '+cells[i+1])
  })
 }
 requireValid(dates.length>0);
 const gazette=dates.sort().at(-1)!;
 const starts=new Map<(typeof tables)[number],{number:string,kind:string}>();
 const numbers:string[]=[];
 let foot=false,separator=false;
 for(const p of Array.from(body.querySelectorAll('p,h1,h2,h3,h4'))){
  const s=norm(p.textContent||'');
  if(numbers.length&&/^_{5,}$/.test(s))separator=true;
  const match=/^((?:GEÇİCİ |EK )?MADDE)\s*(\d+(?:\/[A-ZÇĞİÖŞÜ])?)\s*[-–—]/u.exec(s);
  if(match){
   const kind=match[1]==='GEÇİCİ MADDE'?'temporary_article':'article';
   if(match[1]==='MADDE')numbers.push(match[2]);
   starts.set(p,{number:match[1]+' '+match[2],kind});
  }else if(/^EK[- ]\d+/.test(s))starts.set(p,{number:s.slice(0,30),kind:'annex'});
  else if(numbers.length&&separator&&/^\(1\)\s+/.test(s)&&!foot&&!p.closest('table')){starts.set(p,{number:'Dipnotlar',kind:'footnote'});foot=true}
 }
 requireValid(numbers[0]==='1'&&new Set(numbers).size===numbers.length);
 if(num==='19819')requireValid(Array.from({length:16},(_,i)=>String(i+1)).every(n=>numbers.includes(n))&&foot&&dates.includes('2026-01-30 / 33153')&&text.length>13000);
 starts.set(table,{number:'Değişiklik tablosu',kind:'other'});
 const parts:{number:string,kind:string,html:string,anchor:string}[]=[];
 const rest=body.innerHTML;
 for(const [node,meta] of starts){
  const anchor='yon-'+(parts.length+1);node.setAttribute('id',anchor);
  parts.push({...meta,anchor,html:''})
 }
 const html=body.innerHTML;
 requireValid(!rest.includes('id="yon-'));
 const offsets=parts.map(p=>html.lastIndexOf('<',html.indexOf('id="'+p.anchor+'"')));
 parts.forEach((p,i)=>{requireValid(offsets[i]>=0&&(!i||offsets[i]>offsets[i-1]));p.html=html.slice(offsets[i],offsets[i+1])});
 return {html,text,parts,gazette}
}

Deno.serve(async req=>{
 if(req.method!=='POST')return reply({},405);
 if(!req.headers.get('content-type')?.includes('application/json'))return reply({},415);
 // Bound parsing; never log the nonce. Claim is one-time, verified atomically in Postgres.
 let task:string,nonce:string;
 try{
  const reader=req.body?.getReader();if(!reader)return reply({},400);
  let size=0;const chunks:Uint8Array[]=[];
  try{for(;;){const {value,done}=await reader.read();if(done)break;size+=value.length;if(size>512)return reply({},413);chunks.push(value)}}finally{await reader.cancel()}
  const bytes=new Uint8Array(size);let offset=0;for(const chunk of chunks){bytes.set(chunk,offset);offset+=chunk.length}
  const data=JSON.parse(new TextDecoder().decode(bytes));task=data.task;nonce=data.nonce;
  if(typeof task!=='string'||!/^[0-9a-f-]{36}$/i.test(task)||typeof nonce!=='string'||!/^[0-9a-f]{64}$/i.test(nonce))return reply({},400);
 }catch{return reply({},400)}
 const server=createClient(Deno.env.get('SUPABASE_URL')!,Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,{auth:{persistSession:false,autoRefreshToken:false}});
 const {data:l,error:claimError}=await server.rpc('oto_claim',{p_task:task,p_nonce:nonce});
 if(claimError)return reply({},403);
 if(!l)return reply({skipped:true});
 let step='Adres';
 try{
  requireValid(/^https:\/\/(www\.)?mevzuat\.gov\.tr\/MevzuatMetin\/(?:[A-Za-z0-9_-]+\/)*\d+\.\d+\.\d+\.htm$/.test(l.source_url)&&l.source_url.split('.').at(-2)===l.legislation_number);
  step='İndirme';
  const raw=await source(l.source_url);
  step='Belge';
  const v=parse(raw,l.title,l.legislation_number);
  if(l.legislation_number==='19819'){
   step='Simge';
   const png=await fetch('https://www.mevzuat.gov.tr/MevzuatMetin/yonetmelik/7.5.19819_dosyalar/image001.png',{redirect:'error',signal:AbortSignal.timeout(5000),credentials:'omit'});
   requireValid(png.ok&&Number(png.headers.get('content-length'))<=16384);
   const bytes=await png.arrayBuffer();
   requireValid(bytes.byteLength<=16384&&Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes)),n=>n.toString(16).padStart(2,'0')).join('')==='4f273d344addc3afd33e2410b63551e114f239ece683ab9e4e288d5244144640');
  }
  step='Karşılaştırma';
  if(l.current_version_id){
   const {data:old}=await server.from('legislation_versions').select('source_text,full_html,sha256_hex').eq('id',l.current_version_id).single();
   requireValid(old?.source_text&&await digest(old.full_html)===old.sha256_hex);
   const compact=(s:string)=>s.normalize('NFC').replace(/\s+/gu,'');
   let previous=compact(old.source_text);
   if(l.legislation_number==='19819'&&old.full_html.includes('data:image/png;base64,')&&previous.includes('‘TL’veya‘’simgesi'))previous=previous.replace('‘TL’veya‘’simgesi','‘TL’veya‘₺’simgesi');
   if(norm(old.source_text)===norm(v.text)||(l.legislation_number==='19819'&&previous.length===12847&&previous===compact(v.text)&&old.full_html.includes('data:image/png;base64,')))v.text=old.source_text;
  }

  step='Kayıt';
  const {data,error}=await server.rpc('oto_stage',{p_task:task,p_nonce:nonce,p_id:l.id,p_base:l.current_version_id,p_url:l.source_url,p_html:v.html,p_text:v.text,p_parts:v.parts,p_rg:v.gazette,p_sha:await digest(v.html)});
  if(error)throw Error('Stage');
  return reply(data);
 }catch(err){
  const name=err instanceof Error?err.name:'';
  const code=step==='Adres'?'address':step==='İndirme'?(name==='RateLimit'?'rate_limit':name==='TransientHTTP'||name==='HTTP'?'http':name==='TimeoutError'||name==='TypeError'?'download':'integrity'):step==='Belge'?'integrity':step==='Simge'?'symbol':step==='Karşılaştırma'?'comparison':'stage';
  const kind=step==='İndirme'&&['http','rate_limit','download'].includes(code)?'source_error':step==='Kayıt'?'incomplete':'integrity_error';
  const retry=step==='İndirme'&&['TransientHTTP','TimeoutError','TypeError'].includes(name);
  const {error}=await server.rpc('oto_fail',{p_task:task,p_nonce:nonce,p_kind:kind,p_code:code,p_retry:retry});
  if(error)console.warn('oto-check audit unavailable');
  return reply({error:'Kaynak doğrulanamadı'},422);
 }
});
