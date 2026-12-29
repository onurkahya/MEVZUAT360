// Supabase Edge Function: yon-check / index.ts. No credentials in this file.
import { createClient } from "npm:@supabase/supabase-js@2.49.8";
import { parseHTML } from "npm:linkedom@0.18.12";
const origin="https://onurkahya.github.io";
const headers={"Access-Control-Allow-Origin":origin,"Access-Control-Allow-Headers":"authorization,apikey,content-type","Access-Control-Allow-Methods":"POST,OPTIONS","Cache-Control":"no-store"};
const reply=(body:unknown,status=200)=>Response.json(body,{headers,status});
const norm=(s:string)=>s.normalize('NFC').replace(/\s+/gu,' ').trim();
const digest=async(s:string)=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(s))),n=>n.toString(16).padStart(2,'0')).join('');
function requireValid(ok:unknown){if(!ok)throw Error('Incomplete source')}
async function source(url:string){
 const r=await fetch(url,{redirect:'error',signal:AbortSignal.timeout(12000),credentials:'omit'});
 requireValid(r.ok&&r.headers.get('content-type')?.toLowerCase().includes('text/html')&&r.body);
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
 let foot=false;
 for(const p of Array.from(body.querySelectorAll('p,h1,h2,h3,h4'))){
  const s=norm(p.textContent||'');
  const match=/^((?:GEÇİCİ |EK )?MADDE)\s*(\d+(?:\/[A-ZÇĞİÖŞÜ])?)\s*[-–—]/u.exec(s);
  if(match){
   const kind=match[1]==='GEÇİCİ MADDE'?'temporary_article':'article';
   if(match[1]==='MADDE')numbers.push(match[2]);
   starts.set(p,{number:match[1]+' '+match[2],kind});
  }else if(/^EK[- ]\d+/.test(s))starts.set(p,{number:s.slice(0,30),kind:'annex'});
  else if(numbers.length&&/^(?:\(1\)|1[.)])\s*\d{1,2}[./]/.test(s)&&!foot&&!p.closest('table')){starts.set(p,{number:'Dipnotlar',kind:'footnote'});foot=true}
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
 if(req.headers.get('origin')!==origin)return reply({},403);
 if(req.method==='OPTIONS')return new Response(null,{headers});
 if(req.method!=='POST')return reply({},405);
 const auth=req.headers.get('Authorization')||'';
 if(!auth.startsWith('Bearer '))return reply({},401);
 const base=Deno.env.get('SUPABASE_URL')!;
 const user=createClient(base,Deno.env.get('SUPABASE_ANON_KEY')!,{global:{headers:{Authorization:auth}},auth:{persistSession:false,autoRefreshToken:false}});
 const {data:{user:actor}}=await user.auth.getUser(auth.slice(7));
 if(!actor||(await user.rpc('is_mevzuat_admin')).data!==true)return reply({},403);
 const {id}=await req.json();
 const {data:l}=await user.from('legislation').select('id,title,legislation_number,current_version_id,source_url').eq('id',id).single();
 if(!l)return reply({},404);
 const server=createClient(base,Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,{auth:{persistSession:false,autoRefreshToken:false}});
 try{
  requireValid(/^https:\/\/(www\.)?mevzuat\.gov\.tr\/MevzuatMetin\/(?:[A-Za-z0-9_-]+\/)*\d+\.\d+\.\d+\.htm$/.test(l.source_url)&&l.source_url.split('.').at(-2)===l.legislation_number);
  const v=parse(await source(l.source_url),l.title,l.legislation_number);
  if(l.current_version_id){
   const {data:old}=await user.from('legislation_versions').select('source_text,full_html,sha256_hex').eq('id',l.current_version_id).single();
   requireValid(old?.source_text&&await digest(old.full_html)===old.sha256_hex);
   if(norm(old.source_text)===norm(v.text)){v.html=old.full_html;v.text=old.source_text}
  }
  const {data,error}=await server.rpc('yon_stage',{p_id:id,p_base:l.current_version_id,p_actor:actor.id,p_url:l.source_url,p_html:v.html,p_text:v.text,p_parts:v.parts,p_rg:v.gazette,p_sha:await digest(v.html)});
  if(error)throw Error('Stage');
  return reply(data)
 }catch{
  await server.from('legislation_update_history').insert({legislation_id:l.id,old_version_id:l.current_version_id,change_status:'failed',initiated_by:actor.id,initiation_source:'admin',update_method:'Kaynak kontrolü',approval_status:'rejected',error_details:'Kaynak alınamadı veya doğrulanamadı.'});
  return reply({error:'Kaynak doğrulanamadı'},422)
 }
});
