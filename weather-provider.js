/* Interface fournisseur remplaçable. La météo intégrée reste une simulation déterministe. */
(function(root){root.WeatherProvider={getSnapshot:(postal,now)=>root.PotagerData.demoWeather(postal,now),label:'Données de démonstration'};})(globalThis);
