const $=s=>document.querySelector(s);
const menu=$('#menu'),nav=$('#nav');
const setMenu=o=>{nav.classList.toggle('open',o);menu.setAttribute('aria-expanded',o);menu.textContent=o?'Close':'Menu'};
menu.onclick=()=>setMenu(!nav.classList.contains('open'));
nav.onclick=e=>{if(e.target.closest('a'))setMenu(false)};
addEventListener('keydown',e=>{if(e.key==='Escape')setMenu(false)});
const dialog=$('dialog');
document.querySelectorAll('.gallery button').forEach(b=>b.onclick=()=>{const i=b.querySelector('img'),big=dialog.querySelector('img');big.src=i.src;big.alt=i.alt;dialog.showModal()});
const form=$('#book');
if(form){
  const n=new Date();
  form.elements.date.min=new Date(n-n.getTimezoneOffset()*6e4).toISOString().slice(0,10);
  form.onsubmit=e=>{
    e.preventDefault();
    const bad=[...form.querySelectorAll('[required]')].filter(f=>{const x=!f.value.trim()||!f.checkValidity();f.setAttribute('aria-invalid',x);return x});
    const s=form.querySelector('[role=status]');
    if(bad.length){s.textContent='Fill in the highlighted fields with valid details.';bad[0].focus();return}
    form.reset();s.textContent='Demo inquiry received. No table has been reserved and nothing was sent.';
  };
}
