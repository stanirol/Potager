import test from 'node:test';
import assert from 'node:assert/strict';
import {createRequire} from 'node:module';
const require=createRequire(import.meta.url);const D=require('./data.js');const fs=require('node:fs');const catalog=JSON.parse(fs.readFileSync(new URL('./communes.json',import.meta.url),'utf8'));D.setCommuneCatalog(catalog);
const g={zone:'Océanique',crops:[{id:'c1',plantId:'tomate'},{id:'c2',plantId:'radis'}]};
test('catalogue: au moins 30 plantes et communes réelles',()=>{assert.ok(D.plants.length>=30);assert.ok(D.communes.length>=30);assert.ok(D.plants.every(p=>p.months.sow&&p.months.plant&&p.months.care&&p.months.harvest))});
test('calendrier transforme le mois selon la zone, avec une fenêtre de tomate',()=>{assert.equal(D.monthFor(5,'Océanique'),5);assert.equal(D.monthFor(5,'Continental'),6);assert.equal(D.monthFor(5,'Méditerranéen'),4);assert.ok(D.tasksFor(g,5).some(t=>t.plant.id==='tomate'&&t.kind==='plant'))});
test('instantané météo déterministe et explicitement simulé',()=>{const d=new Date('2026-06-01T12:00:00Z');assert.deepEqual(D.demoWeather('44000',d),D.demoWeather('44000',d));assert.equal(D.demoWeather('44000',d).source,'Données de démonstration')});
test('alertes aux seuils de gel et de chaleur, maximum deux',()=>{const days=[{date:new Date('2026-01-01'),min:0,max:22},{date:new Date('2026-01-02'),min:1,max:32},{date:new Date('2026-01-03'),min:-1,max:35}];const a=D.alerts({days});assert.equal(a.length,2);assert.deepEqual(a.map(x=>x.type),['gel','chaleur'])});
test('export JSON lisible puis suppression ciblée',()=>{const sample={gardens:[{name:'Essai'}]};assert.deepEqual(JSON.parse(D.exportData(sample)),sample);const m=new Map([['potager-v1','data'],['other','kept']]);D.deleteData({removeItem:k=>m.delete(k)});assert.equal(m.has('potager-v1'),false);assert.equal(m.has('other'),true)});
test('les conseils restent sans recommandation de pesticides et signalent les cas prudents',()=>{const all=D.advices.map(a=>a.title+' '+a.body).join(' ').toLowerCase();assert.equal(/\bpesticide\b|\bherbicide\b/.test(all),false);assert.ok(D.advices.some(a=>a.expert))});

test('recherche tolérante : code postal + commune, accents, séparateurs et casse',()=>{
 assert.equal(D.matchCommune('05300 le poet')?.name,'Le Poët');
 assert.equal(D.matchCommune('LE POET')?.postal,'05300');
 assert.equal(D.matchCommune('le-poët')?.postal,'05300');
 assert.equal(D.matchCommune('05300')?.name,'Le Poët');
 assert.equal(D.matchCommune('Saint Etienne')?.name,'Saint-Étienne');
 assert.equal(D.matchCommune("Chamonix Mont Blanc")?.postal,'74400');
});
test('suggestions tolérantes : saisies partielles et requête composée',()=>{
 assert.equal(D.findCommunes('05300 le poet')[0]?.name,'Le Poët');
 assert.equal(D.findCommunes('05300 le poe')[0]?.name,'Le Poët');
 assert.ok(D.findCommunes('Nant').some(c=>c.name==='Nantes')); 
 assert.equal(D.findCommunes('0530')[0]?.name,'Le Poët');
 assert.equal(D.findCommunes('paris')[0]?.postal,'75001');
 assert.equal(D.findCommunes('zzz').length,0);
 assert.equal(D.matchCommune('zzz'),null);
});
test('référentiel officiel complet chargé : communes métropolitaines et DROM',()=>{
 assert.ok(catalog.length>=34000);
 assert.ok(catalog.some(c=>c.nom==='Fort-de-France'&&c.codesPostaux.includes('97200')));
 assert.ok(catalog.every(c=>typeof c.nom==='string'&&Array.isArray(c.codesPostaux)&&'departement'in c&&'lat'in c&&'lon'in c));
});
test('localisation : code postal seul',()=>{assert.equal(D.locationRecord('44000').commune,'Nantes');assert.equal(D.locationRecord('44000').postal,'44000')});
test('localisation : nom seul, casse, accents, tirets et saint/st',()=>{assert.equal(D.locationRecord('SAINT ETIENNE').commune,'Saint-Étienne');assert.equal(D.matchCommune('st etienne')?.name,'Saint-Étienne')});
test('localisation : code postal + nom',()=>{assert.equal(D.locationRecord('44000 Nantes').commune,'Nantes');assert.equal(D.matchCommune('44000 nantes')?.postal,'44000')});
test('localisation : commune absente de l’ancien catalogue reconnue via référentiel complet',()=>{assert.equal(D.locationRecord('Fort-de-France').commune,'Fort-de-France');assert.equal(D.locationRecord('Fort-de-France').postal,'97200')});
test('localisation : commune inconnue et saisie libre toujours conservées',()=>{assert.equal(D.locationRecord('Ville-Imaginaire 12345').commune,'Ville Imaginaire');assert.equal(D.locationRecord('Ville-Imaginaire 12345').postal,'12345');assert.ok(D.locationRecord('Ville-Imaginaire 12345').zone)});
test('localisation : DROM et Corse',()=>{assert.equal(D.approximateZone('97200'),'Méditerranéen');assert.equal(D.approximateZone('97400'),'Méditerranéen');assert.equal(D.approximateZone('20000'),'Méditerranéen');assert.equal(D.approximateZone('2A'),'Méditerranéen');assert.equal(D.approximateZone('2B'),'Méditerranéen')});
test('code postal hors catalogue : estimation départementale indicative',()=>{assert.equal(D.matchCommune('99999'),null);assert.equal(D.approximateZone('05300'),'Montagnard');assert.equal(D.approximateZone('75000'),'')});
const Calendar=require('./calendar-core.js');
const Profile=require('./profile-store.js');
test('calendrier mensuel propose les quatre types d’activités du catalogue',()=>{const all=Array.from({length:12},(_,i)=>Calendar.monthTasks(D.plants,'Océanique',i+1));const kinds=new Set(all.flat().map(x=>x.kind));assert.ok(kinds.has('sow'));assert.ok(kinds.has('plant'));assert.ok(kinds.has('harvest'));assert.ok(all.flat().every(x=>x.indicative===true))});
test('semis explicitent sous abri ou pleine terre sans certitude',()=>{const tasks=Calendar.monthTasks(D.plants,'Océanique',3).filter(x=>x.kind==='sow');assert.ok(tasks.length>0);assert.ok(tasks.every(x=>['Sous abri','Pleine terre'].includes(x.method)&&x.indicative))});
test('regroupement calendrier sépare les cinq catégories, compte les éléments et masque les sections vides',()=>{
 const plant={name:'Plante',category:'Légume',description:'Description'};
 const tasks=[
  {kind:'harvest',plant},{kind:'sow',method:'Pleine terre',plant},{kind:'care',plant},
  {kind:'plant',plant},{kind:'sow',method:'Sous abri',plant},{kind:'harvest',plant}
 ];
 const groups=Calendar.groupTasks(tasks);
 assert.deepEqual(groups.map(g=>g.label),['Semis sous abri','Semis en pleine terre','Plantations en pleine terre','Entretien','Récoltes']);
 assert.deepEqual(groups.map(g=>g.tasks.length),[1,1,1,1,2]);
 assert.deepEqual(groups.flatMap(g=>g.tasks),[tasks[4],tasks[1],tasks[3],tasks[2],tasks[0],tasks[5]]);
 assert.deepEqual(Calendar.groupTasks([]),[]);
 assert.deepEqual(Calendar.groupTasks([{kind:'harvest',plant}]).map(g=>g.label),['Récoltes']);
});
test('calendrier hebdomadaire couvre les semaines ISO 1 à 53 et identifie la semaine courante',()=>{const d=Calendar.isoWeek(new Date('2026-12-06T12:00:00'));assert.equal(d.week,49);assert.equal(Calendar.isoWeek(Calendar.weekAnchor(2026,1)).week,1);assert.equal(Calendar.isoWeek(Calendar.weekAnchor(2026,53)).week,53);assert.ok(Array.isArray(Calendar.weekTasks(D.plants,'Océanique',2026,49)))});
test('décalage saisonnier des mois selon zone climatique',()=>{assert.equal(Calendar.monthTasks(D.plants,'Océanique',5).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true);assert.equal(Calendar.monthTasks(D.plants,'Continental',6).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true);assert.equal(Calendar.monthTasks(D.plants,'Méditerranéen',4).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true);assert.equal(Calendar.monthTasks(D.plants,'Montagnard',7).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true)});
test('profil jardin : création, modification et suppression parmi plusieurs profils',()=>{const s={gardens:[{id:'a',name:'Balcon',crops:[{id:'c1'}],journal:[{id:'j1'}],reminders:[{id:'r1'}] }],activeGarden:'a'};Profile.create(s,{id:'b',name:'Verger',zone:'Océanique',crops:[{id:'c2'}],journal:[{id:'j2'}],reminders:[{id:'r2'}]});assert.equal(s.activeGarden,'b');Profile.update(s,'b',{surface:'25',soil:'Limoneux',notes:'Compost'});assert.equal(s.gardens[1].surface,'25');Profile.remove(s,'a');assert.equal(s.gardens.length,1);assert.equal(s.gardens[0].id,'b');assert.equal(s.gardens[0].crops[0].id,'c2');assert.equal(s.gardens[0].journal[0].id,'j2');assert.equal(s.gardens[0].reminders[0].id,'r2');assert.equal(s.activeGarden,'b')});
test('profil jardin : supprimer le dernier profil réinitialise proprement vers la création',()=>{const s={firstName:'Camille',onboarded:true,tab:'journal',preferences:{frost:false},activeGarden:'a',gardens:[{id:'a',name:'Balcon',crops:[{id:'c1'}],journal:[{id:'j1'}],reminders:[{id:'r1'}]}]};Profile.remove(s,'a');assert.deepEqual(s,{gardens:[],onboarded:false})});
test('profil jardin : supprimer le profil actif réattribue le profil actif restant',()=>{const s={gardens:[{id:'a',name:'Balcon'},{id:'b',name:'Verger'},{id:'c',name:'Potager'}],activeGarden:'b'};Profile.remove(s,'b');assert.deepEqual(s.gardens.map(g=>g.id),['a','c']);assert.equal(s.activeGarden,'a')});
test('profil jardin : export/import JSON préserve les jardins et rejette un format invalide',()=>{const sample={firstName:'Camille',onboarded:true,activeGarden:'a',gardens:[{id:'a',name:'Jardin',commune:'Nantes',postal:'44000',zone:'Océanique',exposure:'Plein soleil',surface:'18',soil:'Limoneux',notes:'Paillage',crops:[],journal:[]}]};const result=Profile.importJSON(Profile.exportJSON(sample));assert.deepEqual(result,sample);assert.throws(()=>Profile.importJSON('{"gardens":[]}'),/invalide/)});

test('fenêtres de semis : les cultures frileuses ne sont jamais proposées en pleine terre avant avril en zones océanique et continentale',()=>{
 const tender=['tomate','courgette','courge','potiron','concombre','aubergine','poivron','basilic','Haricot','maïs'];
 for(const zone of ['Océanique','Continental']) for(let month=1;month<=3;month++){
  const rows=Calendar.monthTasks(D.plants,zone,month).filter(t=>t.kind==='sow'&&t.method==='Pleine terre'&&tender.includes(t.plant.id));
  assert.deepEqual(rows,[],`${zone}, mois ${month}: ${rows.map(t=>t.plant.name).join(', ')}`);
 }
});
test('courgette : aucun semis direct en mars, semis direct à partir de mai au calendrier océanique',()=>{
 assert.equal(Calendar.monthTasks(D.plants,'Méditerranéen',3).some(t=>t.plant.id==='courgette'&&t.kind==='sow'&&t.method==='Pleine terre'),false);
 assert.equal(Calendar.monthTasks(D.plants,'Océanique',3).some(t=>t.plant.id==='courgette'&&t.kind==='sow'&&t.method==='Pleine terre'),false);
 assert.equal(Calendar.monthTasks(D.plants,'Océanique',5).some(t=>t.plant.id==='courgette'&&t.kind==='sow'&&t.method==='Pleine terre'),true);
});
test('semis des cultures estivales : méthodes explicites et calendrier indicatif dans chaque zone',()=>{
 for(const zone of ['Océanique','Continental','Méditerranéen','Montagnard']){
  for(const id of ['tomate','aubergine','poivron']){
   const sow=Array.from({length:12},(_,i)=>Calendar.monthTasks(D.plants,zone,i+1)).flat().filter(t=>t.plant.id===id&&t.kind==='sow');
   assert.ok(sow.length>0);assert.ok(sow.every(t=>t.method==='Sous abri'&&t.indicative));
  }
  const courgette=Array.from({length:12},(_,i)=>Calendar.monthTasks(D.plants,zone,i+1)).flat().filter(t=>t.plant.id==='courgette'&&t.kind==='sow');
  assert.ok(courgette.some(t=>t.method==='Sous abri'));assert.ok(courgette.some(t=>t.method==='Pleine terre'));
 }
});
test('carotte : semis pleine terre de mars à juillet en zone océanique',()=>{
 for(let month=1;month<=12;month++)assert.equal(Calendar.monthTasks(D.plants,'Océanique',month).some(t=>t.plant.id==='carotte'&&t.kind==='sow'&&t.method==='Pleine terre'),month>=3&&month<=7);
});

// Plan du jardin : logique géométrique, sérialisation et intégration import/export.
const GardenPlanCore = require('./garden-plan-core.js');
const GardenPlans = require('./garden-plans.js');
test('plan : création des quatre types via les valeurs de formulaire DOM avec valeur par défaut et validation lisible', () => {
  const types=[['bac','bac'],['parcelle','parcelle'],['allée','allée'],['zone de culture','zone de culture']];
  for(const [domValue,expected] of types){
    const values={type:domValue,name:`Espace ${expected}`,width:'1.5',length:'2',color:'#82a879'};
    const form={elements:{namedItem(name){return {value:values[name]}}}};
    const result=GardenPlanCore.createElementFromForm(form,{id:`id-${expected}`,width:6,length:8});
    assert.equal(result.ok,true,`type DOM ${domValue}`);
    assert.equal(result.value.type,expected);
    assert.equal(result.value.name,`Espace ${expected}`);
    assert.equal(result.value.id,`id-${expected}`);assert.deepEqual(result.value.plants,[]);
  }
  for(const value of ['Allée','allee','zone_culture','zone-culture'])assert.ok(GardenPlanCore.readElementForm({elements:{namedItem(n){return {value:{type:value,name:'Essai',width:'1',length:'2',color:'#82a879'}[n]}}}}).ok);
  const defaultType=GardenPlanCore.readElementForm({elements:{namedItem(n){return {value:{name:'Sans type',width:'1',length:'2',color:'#82a879'}[n]}}}});
  assert.equal(defaultType.value.type,'bac');
  const unknown=GardenPlanCore.readElementForm({elements:{namedItem(n){return {value:{type:'inconnu',width:'1',length:'2',color:'#82a879'}[n]}}}});
  assert.equal(unknown.ok,false);assert.match(unknown.error,/Type inconnu.*bac, parcelle, allée ou zone de culture/);
  const invalid=GardenPlanCore.readElementForm({elements:{namedItem(n){return {value:{type:'bac',width:'0',length:'2',color:'#82a879'}[n]}}}});
  assert.equal(invalid.ok,false);assert.match(invalid.error,/Dimensions invalides/);
});
test('plan : remplissage en grille respecte l’espacement recommandé', () => {
  const plants = GardenPlanCore.fillGrid(1, 1, 'laitue');
  assert.ok(plants.length > 1);
  assert.ok(Math.abs(plants[1].x - plants[0].x - .3) < .001);
  assert.ok(plants.every(p => p.x >= 0 && p.x <= 1 && p.y >= 0 && p.y <= 1));
});
test('plan : détection de chevauchement des cercles d’espacement', () => {
  assert.equal(GardenPlanCore.overlaps([{x:0,y:0,plantId:'tomate'}], 'tomate', .2, 0), true);
  assert.equal(GardenPlanCore.overlaps([{x:0,y:0,plantId:'tomate'}], 'tomate', .6, 0), false);
});
test('plan : aimantation par incréments de 10 cm', () => {
  assert.equal(GardenPlanCore.snap(1.26), 1.3);
  assert.equal(GardenPlanCore.snap(.04), 0);
});
test('plan : sérialisation vérifiée', () => {
  const plan = {id:'p1',name:'Potager',width:6,length:8,elements:[]};
  assert.deepEqual(GardenPlanCore.deserialize(GardenPlanCore.serialize(plan)), plan);
  assert.throws(() => GardenPlanCore.deserialize('[]'));
});
test('plan : export/import embarque le bloc de plans, ancien format préservé', () => {
  const memory = {value:null,getItem(){return this.value},setItem(k,v){this.value=v},removeItem(){this.value=null}};
  const state = {onboarded:true,activeGarden:'g1',gardens:[{id:'g1',name:'Mon jardin',crops:[],journal:[]}]};
  const plans = {g1:[{id:'p1',name:'Plan',width:4,length:5,elements:[]}]};
  GardenPlans.save(plans,memory);
  const json = GardenPlans.exported(state,memory), roundtrip = GardenPlans.imported(json);
  assert.deepEqual(roundtrip.plans,plans);
  assert.equal(roundtrip.state.gardens[0].name,'Mon jardin');
  const old = JSON.stringify(state);
  assert.deepEqual(GardenPlans.imported(old).plans,{});
});
