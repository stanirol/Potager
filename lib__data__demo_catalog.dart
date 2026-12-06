import '../domain/models.dart';

const demoPlants = <Plant>[
  Plant(
    id: 'tomate',
    name: 'Tomate',
    category: PlantCategory.vegetable,
    description: 'Chaleur, soleil et sol riche.',
    periods: {
      PlantPeriod.sow: [2, 3, 4],
      PlantPeriod.plant: [5, 6],
      PlantPeriod.maintain: [6, 7, 8],
      PlantPeriod.harvest: [7, 8, 9, 10],
    },
    frostSensitive: true,
    frostThreshold: 2,
    heatThreshold: 35,
  ),
  Plant(
    id: 'courgette',
    name: 'Courgette',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [4, 5],
      PlantPeriod.plant: [5, 6],
      PlantPeriod.maintain: [6, 7, 8],
      PlantPeriod.harvest: [7, 8, 9],
    },
    frostSensitive: true,
    frostThreshold: 3,
    heatThreshold: 35,
  ),
  Plant(
    id: 'carotte',
    name: 'Carotte',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 4, 5, 6, 7],
      PlantPeriod.maintain: [4, 5, 6, 7],
      PlantPeriod.harvest: [6, 7, 8, 9, 10],
    },
  ),
  Plant(
    id: 'laitue',
    name: 'Laitue',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 4, 5, 6, 8, 9],
      PlantPeriod.plant: [3, 4, 5, 6, 9, 10],
      PlantPeriod.harvest: [5, 6, 7, 8, 9, 10],
    },
    frostThreshold: -3,
    heatThreshold: 28,
  ),
  Plant(
    id: 'haricot',
    name: 'Haricot',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [5, 6, 7],
      PlantPeriod.maintain: [6, 7, 8],
      PlantPeriod.harvest: [7, 8, 9],
    },
    frostSensitive: true,
    frostThreshold: 3,
  ),
  Plant(
    id: 'pomme-de-terre',
    name: 'Pomme de terre',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.plant: [3, 4, 5],
      PlantPeriod.maintain: [5, 6],
      PlantPeriod.harvest: [6, 7, 8, 9],
    },
  ),
  Plant(
    id: 'poireau',
    name: 'Poireau',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 4],
      PlantPeriod.plant: [5, 6, 7],
      PlantPeriod.harvest: [9, 10, 11, 12, 1, 2],
    },
  ),
  Plant(
    id: 'radis',
    name: 'Radis',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 4, 5, 6, 7, 8, 9],
      PlantPeriod.harvest: [3, 4, 5, 6, 7, 8, 9, 10],
    },
  ),
  Plant(
    id: 'ail',
    name: 'Ail',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.plant: [10, 11, 2, 3],
      PlantPeriod.harvest: [6, 7],
    },
  ),
  Plant(
    id: 'oignon',
    name: 'Oignon',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3],
      PlantPeriod.plant: [3, 4],
      PlantPeriod.harvest: [7, 8],
    },
  ),
  Plant(
    id: 'potiron',
    name: 'Potiron',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [4, 5],
      PlantPeriod.plant: [5, 6],
      PlantPeriod.harvest: [9, 10],
    },
    frostSensitive: true,
    frostThreshold: 3,
  ),
  Plant(
    id: 'betterave',
    name: 'Betterave',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [3, 4, 5, 6, 7],
      PlantPeriod.harvest: [6, 7, 8, 9, 10],
    },
  ),
  Plant(
    id: 'epinard',
    name: 'Épinard',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 8, 9, 10],
      PlantPeriod.harvest: [4, 5, 10, 11, 12],
    },
  ),
  Plant(
    id: 'fraisier',
    name: 'Fraisier',
    category: PlantCategory.fruit,
    periods: {
      PlantPeriod.plant: [3, 4, 8, 9],
      PlantPeriod.maintain: [4, 5],
      PlantPeriod.harvest: [5, 6, 7],
    },
  ),
  Plant(
    id: 'framboisier',
    name: 'Framboisier',
    category: PlantCategory.fruit,
    periods: {
      PlantPeriod.plant: [10, 11, 3],
      PlantPeriod.maintain: [2, 3],
      PlantPeriod.harvest: [6, 7, 8],
    },
  ),
  Plant(
    id: 'basilic',
    name: 'Basilic',
    category: PlantCategory.herb,
    periods: {
      PlantPeriod.sow: [3, 4],
      PlantPeriod.plant: [5, 6],
      PlantPeriod.harvest: [6, 7, 8, 9],
    },
    frostSensitive: true,
    frostThreshold: 8,
  ),
  Plant(
    id: 'persil',
    name: 'Persil',
    category: PlantCategory.herb,
    periods: {
      PlantPeriod.sow: [3, 4, 5, 6, 7, 8],
      PlantPeriod.harvest: [5, 6, 7, 8, 9, 10],
    },
  ),
  Plant(
    id: 'ciboulette',
    name: 'Ciboulette',
    category: PlantCategory.herb,
    periods: {
      PlantPeriod.plant: [3, 4, 9],
      PlantPeriod.harvest: [4, 5, 6, 7, 8, 9],
    },
  ),
  Plant(
    id: 'thym',
    name: 'Thym',
    category: PlantCategory.herb,
    periods: {
      PlantPeriod.plant: [3, 4, 9],
      PlantPeriod.maintain: [3, 4],
      PlantPeriod.harvest: [5, 6, 7, 8],
    },
  ),
  Plant(
    id: 'menthe',
    name: 'Menthe',
    category: PlantCategory.herb,
    periods: {
      PlantPeriod.plant: [3, 4, 9],
      PlantPeriod.harvest: [5, 6, 7, 8, 9],
    },
  ),
  Plant(
    id: 'capucine',
    name: 'Capucine',
    category: PlantCategory.flower,
    periods: {
      PlantPeriod.sow: [4, 5],
      PlantPeriod.harvest: [6, 7, 8, 9],
    },
  ),
  Plant(
    id: 'souci',
    name: 'Souci',
    category: PlantCategory.flower,
    periods: {
      PlantPeriod.sow: [3, 4, 5],
      PlantPeriod.harvest: [6, 7, 8, 9, 10],
    },
  ),
  Plant(
    id: 'bourrache',
    name: 'Bourrache',
    category: PlantCategory.flower,
    periods: {
      PlantPeriod.sow: [3, 4, 5],
      PlantPeriod.harvest: [6, 7, 8],
    },
  ),
  Plant(
    id: 'tagete',
    name: 'Tagète',
    category: PlantCategory.flower,
    periods: {
      PlantPeriod.sow: [3, 4],
      PlantPeriod.plant: [5, 6],
      PlantPeriod.harvest: [7, 8, 9],
    },
  ),
  Plant(
    id: 'chou',
    name: 'Chou',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 4, 5, 6],
      PlantPeriod.plant: [4, 5, 6, 7],
      PlantPeriod.harvest: [7, 8, 9, 10, 11],
    },
  ),
  Plant(
    id: 'concombre',
    name: 'Concombre',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [4, 5],
      PlantPeriod.plant: [5, 6],
      PlantPeriod.harvest: [7, 8, 9],
    },
    frostSensitive: true,
    frostThreshold: 4,
  ),
  Plant(
    id: 'pois',
    name: 'Petit pois',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [2, 3, 4, 10, 11],
      PlantPeriod.harvest: [5, 6, 7],
    },
  ),
  Plant(
    id: 'navet',
    name: 'Navet',
    category: PlantCategory.vegetable,
    periods: {
      PlantPeriod.sow: [3, 4, 5, 7, 8],
      PlantPeriod.harvest: [5, 6, 7, 9, 10, 11],
    },
  ),
];
