/* Diesmos theme layer: restyles each port's existing start page in place.
 * Real controls (#play, option checkboxes, status nodes) are moved, never recreated,
 * so every runtime's ids and event handlers keep working. Loading overlays are CSS-only. */
(()=>{
 const T=window.DIESMOS_THEME;if(!T)return;
 document.documentElement.classList.add('dt');
 if(!T.start)return;
 const build=()=>{
  const start=document.querySelector(T.startSel);
  if(!start||start.dataset.dtThemed)return;
  start.dataset.dtThemed='1';start.classList.add('dt-start');
  const originals=[...start.children];
  const layout=document.createElement('div');layout.className='dt-layout';
  const brand=document.createElement('div');brand.className='dt-brand';
  const logo=document.createElement('img');logo.className='dt-logo';logo.src=T.base+'logo.png?v='+T.rev;logo.alt=T.name;brand.append(logo);
  const tag=document.createElement('p');tag.className='dt-tag';tag.textContent=T.tag;brand.append(tag);
  const panel=document.createElement('div');panel.className='dt-panel';
  const head=document.createElement('div');head.className='dt-head';head.textContent=T.name;panel.append(head);
  const play=start.querySelector('#play');if(play)panel.append(play);
  const options=document.createElement('div');options.className='dt-options';
  for(const label of start.querySelectorAll('label'))options.append(label);
  if(options.children.length)panel.append(options);
  const status=document.createElement('div');status.className='dt-status';
  for(const sel of ['.load-track','#status','#progress:not(progress)','.start-hint','.build'])
   for(const node of start.querySelectorAll(sel))if(!panel.contains(node))status.append(node);
  if(status.children.length)panel.append(status);
  const foot=document.createElement('div');foot.className='dt-foot';foot.textContent='Ported by Diesmos Games - Build 13 - 2026-12-23 16:59';panel.append(foot);
  layout.append(brand,panel);
  for(const node of originals)if(!panel.contains(node))node.classList.add('dt-hidden');
  start.append(layout);
 };
 if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',build);else build();
})();
