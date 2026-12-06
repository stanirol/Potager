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
test('calendrier hebdomadaire couvre les semaines ISO 1 à 53 et identifie la semaine courante',()=>{const d=Calendar.isoWeek(new Date('2026-12-06T12:00:00'));assert.equal(d.week,49);assert.equal(Calendar.isoWeek(Calendar.weekAnchor(2026,1)).week,1);assert.equal(Calendar.isoWeek(Calendar.weekAnchor(2026,53)).week,53);assert.ok(Array.isArray(Calendar.weekTasks(D.plants,'Océanique',2026,49)))});
test('décalage saisonnier des mois selon zone climatique',()=>{assert.equal(Calendar.monthTasks(D.plants,'Océanique',5).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true);assert.equal(Calendar.monthTasks(D.plants,'Continental',6).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true);assert.equal(Calendar.monthTasks(D.plants,'Méditerranéen',4).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true);assert.equal(Calendar.monthTasks(D.plants,'Montagnard',7).some(x=>x.plant.id==='tomate'&&x.kind==='plant'),true)});
test('profil jardin : création, modification, activation, suppression avec garde du dernier jardin',()=>{const s={gardens:[{id:'a',name:'Balcon',crops:[]}],activeGarden:'a'};Profile.create(s,{id:'b',name:'Verger',zone:'Océanique'});assert.equal(s.activeGarden,'b');Profile.update(s,'b',{surface:'25',soil:'Limoneux',notes:'Compost'});assert.equal(s.gardens[1].surface,'25');Profile.remove(s,'b');assert.equal(s.gardens.length,1);assert.equal(s.activeGarden,'a');assert.throws(()=>Profile.remove(s,'a'),/au moins un jardin/)});
test('profil jardin : export/import JSON préserve les jardins et rejette un format invalide',()=>{const sample={firstName:'Camille',onboarded:true,activeGarden:'a',gardens:[{id:'a',name:'Jardin',commune:'Nantes',postal:'44000',zone:'Océanique',exposure:'Plein soleil',surface:'18',soil:'Limoneux',notes:'Paillage',crops:[],journal:[]}]};const result=Profile.importJSON(Profile.exportJSON(sample));assert.deepEqual(result,sample);assert.throws(()=>Profile.importJSON('{"gardens":[]}'),/invalide/)});
