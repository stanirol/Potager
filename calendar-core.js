/* Calendrier saisonnier indicatif : fenêtres mensuelles décalées selon zone. */
(function(root){
  const offset=zone=>({'Océanique':0,'Océanique dégradé':0,'Continental':1,'Méditerranéen':-1,'Montagnard':2})[zone]??0;
  const monthFor=(month,zone)=>((month-1+offset(zone)+12)%12)+1;
  const scheduled=(plants,zone,month)=>plants.flatMap(plant=>Object.entries(plant.months||{}).flatMap(([kind,months])=>(months||[]).filter(m=>monthFor(m,zone)===month).map(m=>({plant,kind,month:m,displayMonth:month,method:kind==='sow'?((m<=3||((plant.id==='tomate'||plant.id==='poivron'||plant.id==='aubergine'||plant.id==='basilic')&&m===4))?'Sous abri':'Pleine terre'):null,indicative:true}))));
  const sectionOrder=[
    {id:'sow-shelter',label:'Semis sous abri',match:t=>t.kind==='sow'&&t.method==='Sous abri'},
    {id:'sow-ground',label:'Semis en pleine terre',match:t=>t.kind==='sow'&&t.method!=='Sous abri'},
    {id:'planting',label:'Plantations en pleine terre',match:t=>t.kind==='plant'},
    {id:'care',label:'Entretien',match:t=>t.kind==='care'},
    {id:'harvest',label:'Récoltes',match:t=>t.kind==='harvest'}
  ];
  function groupTasks(tasks){return sectionOrder.map(({id,label,match})=>({id,label,tasks:tasks.filter(match)})).filter(group=>group.tasks.length>0)}
  function monthTasks(plants,zone,month){return scheduled(plants,zone,month)}
  function isoWeek(date){const d=new Date(Date.UTC(date.getFullYear(),date.getMonth(),date.getDate()));d.setUTCDate(d.getUTCDate()+4-(d.getUTCDay()||7));const y=d.getUTCFullYear(),yearStart=new Date(Date.UTC(y,0,1));return {year:y,week:Math.ceil((((d-yearStart)/86400000)+1)/7)}}
  function weekAnchor(year,week){const d=new Date(Date.UTC(year,0,4));const day=d.getUTCDay()||7;d.setUTCDate(d.getUTCDate()-(day-1)+(week-1)*7+3);return d}
  function weekTasks(plants,zone,year,week){const d=weekAnchor(year,week),month=d.getUTCMonth()+1;return monthTasks(plants,zone,month).map(t=>({...t,week,year}));}
  const api={monthTasks,weekTasks,groupTasks,isoWeek,weekAnchor,zoneOffset:offset};if(typeof module!=='undefined'&&module.exports)module.exports=api;return root.PotagerCalendar=api;
})(typeof globalThis!=='undefined'?globalThis:this);
