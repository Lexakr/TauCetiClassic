export const SPECIES_LABELS = {
  Human: 'Человек',
  Pluvian: 'Плувианец',
  'Pluvian Spirit': 'Дух плувианца',
  Unathi: 'Унатх',
  Tajaran: 'Таяран',
  Skrell: 'Скрелл',
  Diona: 'Диона',
  Podman: 'Подмен',
  Machine: 'КПБ',
  Vox: 'Вокс',
  'Vox Armalis': 'Вокс Армалис',
  Abductor: 'Абдуктор',
  Shadowling: 'Шедоулинг',
  'Adamantine Golem': 'Адамантиновый голем',
  Homunculus: 'Гомункул',
  'Disgusting abomination': 'Отвратительная мерзость',
  Serpentid: 'Серпентид',
  Moth: 'Моль',
  Monkey: 'Обезьяна',
};

export const translateSpeciesList = (speciesText) => {
  if (!speciesText || typeof speciesText !== 'string') {
    return speciesText;
  }
  return speciesText
    .split(', ')
    .map((species) => SPECIES_LABELS[species] || species)
    .join(', ');
};
