/* Opérations de profil/jardins sans dépendance DOM ; stock local et import/export JSON. */
(function(root){
 const FORMAT='potager-jardins',VERSION=1;
 const clone=x=>JSON.parse(JSON.stringify(x));
 function validGarden(g){return !!g&&typeof g==='object'&&typeof g.name==='string'&&g.name.trim().length>0&&typeof g.id==='string'}
 function validate(data){if(!data||typeof data!=='object'||Array.isArray(data)||!Array.isArray(data.gardens)||!data.gardens.length||!data.gardens.every(validGarden))throw Error('Fichier de jardins invalide.');return clone(data)}
 function create(state,garden){if(!validGarden(garden))throw Error('Nom de jardin requis.');state.gardens.push(clone(garden));state.activeGarden=garden.id;return state}
 function update(state,id,fields){const g=state.gardens.find(x=>x.id===id);if(!g)throw Error('Jardin introuvable.');Object.assign(g,clone(fields));return g}
 function remove(state,id){const remaining=state.gardens.filter(g=>g.id!==id);if(remaining.length===state.gardens.length)return state;state.gardens=remaining;if(!remaining.length){for(const key of Object.keys(state))delete state[key];state.gardens=[];state.onboarded=false;return state}if(state.activeGarden===id||!remaining.some(g=>g.id===state.activeGarden))state.activeGarden=remaining[0].id;return state}
 function exportJSON(state){return JSON.stringify({format:FORMAT,version:VERSION,exportedAt:new Date().toISOString(),data:validate(state)},null,2)}
 function importJSON(text){const x=JSON.parse(text);if(x?.format===FORMAT&&x.version===VERSION)return validate(x.data);return validate(x)}
 const api={create,update,remove,validate,exportJSON,importJSON,FORMAT,VERSION};if(typeof module!=='undefined'&&module.exports)module.exports=api;return root.PotagerProfile=api;
})(typeof globalThis!=='undefined'?globalThis:this);
