/* Persistance isolée des plans pour préserver le modèle de profil historique. */
(function(root){'use strict';const KEY='potager-garden-plans-v1';
function load(storage=localStorage){try{const x=JSON.parse(storage.getItem(KEY)||'{}');return x&&typeof x==='object'&&!Array.isArray(x)?x:{}}catch{return {}}}
function save(data,storage=localStorage){storage.setItem(KEY,JSON.stringify(data));return true}
function exported(state,storage=localStorage){const envelope=JSON.parse(root.PotagerProfile.exportJSON(state));envelope.gardenPlans=load(storage);return JSON.stringify(envelope,null,2)}
function imported(text){const x=JSON.parse(text);const state=root.PotagerProfile.importJSON(text);return {state,plans:x?.gardenPlans&&typeof x.gardenPlans==='object'?x.gardenPlans:{}}}
const api={KEY,load,save,exported,imported};if(typeof module!=='undefined'&&module.exports)module.exports=api;root.GardenPlans=api;
})(typeof globalThis!=='undefined'?globalThis:this);
