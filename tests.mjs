import test from 'node:test';
import assert from 'node:assert/strict';
import {createRequire} from 'node:module';
const require=createRequire(import.meta.url);const D=require('./data.js');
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
 assert.equal(D.findCommunes('Nant')[0]?.name,'Nantes');
 assert.equal(D.findCommunes('0530')[0]?.name,'Le Poët');
 assert.equal(D.findCommunes('paris')[0]?.postal,'75001');
 assert.ok(D.findCommunes('zzz')[0]);
 assert.equal(D.matchCommune('zzz'),null);
});
test('code postal hors catalogue : estimation indicative de département',()=>{
 assert.equal(D.matchCommune('99999'),null);
 assert.equal(D.approximateZone('05300'),'Montagnard');
 assert.equal(D.approximateZone('75000'),'');
});
