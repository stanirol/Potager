/* Logique pure du plan du jardin, en mètres. Espacements indicatifs (cm). */
(function(root){'use strict';
const spacing={tomate:50,courgette:100,carotte:5,laitue:30,Haricot:15,'pomme-de-terre':40,poireau:15,radis:5,ail:12,oignon:10,potiron:150,betterave:10,'épinard':10,fraisier:35,framboisier:80,basilic:25,persil:20,ciboulette:20,thym:30,menthe:40,romarin:60,capucine:30,souci:30,bourrache:60,concombre:80,poivron:45,aubergine:50,chou:50,pois:8,'maïs':25,pommier:300,courge:150};
function snap(v,step=.1){return Math.round(Number(v)/step)*step}
function fillGrid(width,length,plantId){const s=(spacing[plantId]||30)/100,points=[];if(!(width>0&&length>0))return points;const margin=s/2;for(let y=margin;y<=length-margin+1e-9&&points.length<2000;y+=s)for(let x=margin;x<=width-margin+1e-9&&points.length<2000;x+=s)points.push({x:+x.toFixed(3),y:+y.toFixed(3),plantId});return points}
function overlaps(plants, plantId, x,y){const r=(spacing[plantId]||30)/200;return plants.some(p=>Math.hypot(p.x-x,p.y-y)<r+(spacing[p.plantId]||30)/200-1e-9)}
function serialize(data){return JSON.stringify(data)}
function deserialize(text){const x=JSON.parse(text);if(!x||typeof x!=='object'||Array.isArray(x))throw Error('Plan invalide');return x}
const elementTypes={'bac':'bac','parcelle':'parcelle','allee':'allée','zone de culture':'zone de culture','zone_culture':'zone de culture','zone-culture':'zone de culture'};
function normalizeElementType(value){const key=String(value??'bac').trim().toLocaleLowerCase('fr').normalize('NFD').replace(/[\u0300-\u036f]/g,'');return elementTypes[key]||null}
function readElementForm(form){
 const field=name=>form?.elements?.namedItem(name)?.value;
 const type=normalizeElementType(field('type')??'bac');
 if(!type)return {ok:false,error:'Type inconnu. Choisissez bac, parcelle, allée ou zone de culture.'};
 const name=String(field('name')??'').trim()||'Espace';
 const width=Number(field('width')),length=Number(field('length'));
 if(!Number.isFinite(width)||!Number.isFinite(length)||width<=0||length<=0)return {ok:false,error:'Dimensions invalides. Indiquez deux nombres supérieurs à zéro.'};
 const color=String(field('color')??'#82a879').trim()||'#82a879';
 if(!/^#[0-9a-f]{3}(?:[0-9a-f]{3})?$/i.test(color))return {ok:false,error:'Couleur invalide : utilisez une valeur hexadécimale, par exemple #82a879.'};
 return {ok:true,value:{type,name,width,length,color}};
}
function createElementFromForm(form,{id,width:planWidth,length:planLength}){
 const result=readElementForm(form);if(!result.ok)return result;
 const v=result.value,width=Math.min(v.width,planWidth),length=Math.min(v.length,planLength);
 return {ok:true,value:{id,type:v.type,name:v.name,width,length,x:Math.min(.2,Math.max(0,planWidth-width)),y:Math.min(.2,Math.max(0,planLength-length)),color:v.color,plants:[]}};
}
const api={spacing,snap,fillGrid,overlaps,serialize,deserialize,normalizeElementType,readElementForm,createElementFromForm};if(typeof module!=='undefined'&&module.exports)module.exports=api;root.GardenPlanCore=api;
})(typeof globalThis!=='undefined'?globalThis:this);
