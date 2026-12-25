import fs from 'node:fs';import {createHash} from 'node:crypto';
export function load(file){
 const b=fs.readFileSync(file);let p=8;
 const u=()=>{let r=0,s=0,x;do{x=b[p++];r+=(x&127)*2**s;s+=7}while(x&128);return r};
 const sl=()=>{let r=0n,s=0n,x;do{x=b[p++];r|=BigInt(x&127)<<s;s+=7n}while(x&128);if(x&64)r-=1n<<s;return r};
 const str=()=>{const n=u();const s=b.toString('utf8',p,p+n);p+=n;return s};
 const lim=()=>{const f=b[p++];u();if(f&1)u()};
 const M={types:[],imports:[],ft:[],exports:[],table:[],segs:[],names:[],bodies:[]};
 const cexpr=()=>{let v=null;for(;;){const o=b[p++];if(o===0x0b)return v;if(o===0x41||o===0x42)v=Number(sl());else if(o===0x23||o===0xd2)v={g:u()};else if(o===0x43)p+=4;else if(o===0x44)p+=8;else if(o===0xd0)sl();}};
 while(p<b.length){const id=b[p++],n=u(),end=p+n;
  if(id===1){const c=u();const vt=()=>{const x=b[p++];if(x===0x63||x===0x64)sl();return x};for(let i=0;i<c;i++){let f=b[p++];if(f!==0x60)throw Error('type '+f);const a=[...Array(u())].map(vt);const r=[...Array(u())].map(vt);M.types.push(a.join('.')+'>'+r.join('.'))}}
  else if(id===2){const c=u();for(let i=0;i<c;i++){const m=str(),f=str(),k=b[p++];if(k===0)M.imports.push({m,f,t:u()});else if(k===1){sl();lim()}else if(k===2)lim();else if(k===3)p+=2;else{p++;u()}}}
  else if(id===3){const c=u();for(let i=0;i<c;i++)M.ft.push(u())}
  else if(id===7){const c=u();for(let i=0;i<c;i++){const s=str(),k=b[p++],x=u();if(k===0)M.exports.push([s,x])}}
  else if(id===9){const c=u();for(let i=0;i<c;i++){const f=u();if(f===0){const o=cexpr();const k=u();for(let j=0;j<k;j++)M.table[o+j]=u()}else p=end,i=c}}
  else if(id===10){const c=u();for(let i=0;i<c;i++){const s=u();M.bodies.push([p,p+s]);p+=s}}
  else if(id===11){const c=u();for(let i=0;i<c;i++){const f=u();let a=null;if(f===2)u();if(f!==1)a=cexpr();const l=u();M.segs.push([a,p,l]);p+=l}}
  else if(id===0){if(str()==='name'){while(p<end){const k=b[p++],l=u(),e=p+l;if(k===1){const c=u();for(let i=0;i<c;i++){const x=u();M.names[x]=str()}}p=e}}}
  p=end}
 const ni=M.imports.length;const segs=M.segs.filter(s=>typeof s[0]==='number').sort((a,b)=>a[0]-b[0]);
 const lo=segs[0]?.[0]??1024,hi=segs.length?segs.at(-1)[0]+segs.at(-1)[2]:0;
 const mem=Buffer.alloc(hi+16);for(const [a,o,l] of segs)b.copy(mem,a,o,o+l);
 const strAt=a=>{if(a<0||a>=hi)return null;let e=a;while(e<hi&&mem[e]>=9&&mem[e]<127&&e-a<400)e++;return mem[e]===0&&e-a>=5?mem.toString('latin1',a,e):null};
 M.i32=a=>a>=0&&a+4<=hi?mem.readInt32LE(a):0;M.lo=lo;M.hi=hi;M.ni=ni;M.strAt=strAt;M.segsNum=segs;
 M.f=[];
 for(let i=0;i<M.bodies.length;i++){const [s,e]=M.bodies[i];p=s;let c=u();for(let j=0;j<c;j++){u();const x=b[p++];if(x===0x63||x===0x64)sl()}
  const ops=[],calls=[],strs=[],tail=[],addrs=[];
  while(p<e){const o=b[p++];
   if(o===0x02||o===0x03||o===0x04||o===0x06){sl();ops.push(o)}
   else if(o===0x0c||o===0x0d)ops.push(o+':'+u());
   else if(o===0x0e){const k=u();for(let j=0;j<=k;j++)u();ops.push('bt'+k)}
   else if(o===0x10||o===0x12){calls.push(u());ops.push(o)}
   else if(o===0x11||o===0x13){const t=u();u();ops.push('ci'+M.types[t])}
   else if(o>=0x20&&o<=0x24){u();ops.push(o<0x23?'':o)}
   else if(o>=0x28&&o<=0x3e){u();ops.push(o+'+'+u())}
   else if(o===0x3f||o===0x40){p++;ops.push(o)}
   else if(o===0x41){const v=Number(sl());const t=v>=lo&&v<hi?strAt(v):null;if(t){strs.push(t);ops.push('s'+t)}else if(v>=lo&&v<hi+3e6&&v>4096){addrs.push(v);ops.push('A')}else ops.push('c'+v)}
   else if(o===0x42)ops.push('l'+sl());
   else if(o===0x43){ops.push('f'+b.readUInt32LE(p));p+=4}
   else if(o===0x44){ops.push('d'+b.readBigUInt64LE(p));p+=8}
   else if(o===0x1c){const k=u();p+=k;ops.push(0x1b)}
   else if(o===0xd0){sl();ops.push(o)}else if(o===0xd2){u();ops.push(o)}
   else if(o===0xfc){const k=u();if(k===8){u();u()}else if(k===9)u();else if(k===10){u();u()}else if(k===11)u();else if(k>=12)u(),k===12||k===14?u():0;ops.push('fc'+k)}
   else if(o===0xfd){const k=u();if(k<=11||(k>=92&&k<=93)){u();ops.push('v'+k+'+'+u())}else if(k===12||k===13){ops.push('v'+k+b.toString('hex',p,p+16));p+=16}else if(k>=21&&k<=34){ops.push('v'+k+'.'+b[p++])}else if(k>=84&&k<=91){u();const f=u();ops.push('v'+k+'+'+f+'.'+b[p++])}else ops.push('v'+k)}
   else if(o===0xfe){const k=u();if(k===3)p++;else{u();u()}ops.push('fe'+k)}
   else if(o===0x08||o===0x09||o===0x07||o===0x18){u();ops.push(o)}
   else ops.push(o)}
  const n=ops.filter(x=>x!=='');
  M.f.push({id:ni+i,type:M.types[M.ft[i]],ops:n,n:n.length,calls,strs,addrs,h:createHash('md5').update(M.types[M.ft[i]]+n.join()).digest('hex')});}
 return M}
