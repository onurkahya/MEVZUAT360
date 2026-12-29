const fs=require('node:fs'),assert=require('node:assert/strict'),vm=require('node:vm')
const mock=()=>({value:'',children:[],dataset:{},elements:Object.assign([],{legislation_number:{},source_url:{},is_active:{options:[{},{}]}}),reset(){},replaceChildren(){this.children=[]},append(x){this.children.push(x)},setAttribute(){},scrollIntoView(){}})
const nodes={},get=id=>nodes[id]??=mock()
let mode='wrong',expires
const ctx=vm.createContext({document:{getElementById:get,createElement:mock},window:{addEventListener(){}},crypto,AbortSignal,TextEncoder,setTimeout:f=>{expires=f},clearTimeout(){},fetch:async path=>{
 let status=200,body=[]
 if(path.includes('/token?')){status=mode==='wrong'?400:200;body={access_token:'dummy',expires_in:3600}}
 if(path.includes('is_mevzuat_admin'))body=mode==='admin'
 if(path.includes('legislation?'))body=[{id:'x',title:'<img onerror=alert(1)>'}]
 if(path.includes('legislation_versions?select=source_text'))body=[{source_text:'abc',full_html:'abc',sha256_hex:mode==='bad'?'0':'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad'}]
 return {ok:status===200,status,text:async()=>JSON.stringify(body)}
}})
const evaluate=s=>vm.runInContext(s,ctx)
evaluate(fs.readFileSync('YON04.html','utf8').split('<script>')[1].split('</script>')[0])
async function login(m){
 mode=m;get('desk').hidden=true;get('pass').value='dummy';get('login').onsubmit({preventDefault(){}})
 await new Promise(resolve=>setImmediate(resolve))
 assert.equal(get('desk').hidden,m!=='admin');assert.equal(get('pass').value,'')
 console.log(m,get('msg').textContent)
}
;(async()=>{
 await login('wrong');await login('normal');await login('admin')
 assert(get('list').children[0].textContent.includes('<img'))
 await evaluate("version('x')");mode='bad';await assert.rejects(evaluate("version('x')"),/SHA-256/)
 for(const url of ['http://mevzuat.gov.tr/x','https://mevzuat.gov.tr.other.com/x','javascript:alert(1)'])assert(!ctx.official(url))
 assert(ctx.official('https://www.mevzuat.gov.tr/a.htm'))
 await expires();assert(get('desk').hidden);assert.equal(evaluate('token'),'')
 await login('admin');await get('out').onclick();assert.equal(evaluate('token'),'')
 console.log('PASS')
})()
