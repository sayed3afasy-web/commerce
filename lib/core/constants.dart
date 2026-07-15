enum CategoryType { cofee, hotDrinks, coldDrinks, softDrinks, snacks, other }

final List<CategoryType> categoriesTypes = [
  CategoryType.cofee,
  CategoryType.hotDrinks,
  CategoryType.coldDrinks,
  CategoryType.softDrinks,
  CategoryType.snacks,
  CategoryType.other,
];

final Map<CategoryType, String> categoryLabels = {
  CategoryType.cofee: 'قهوة',
  CategoryType.hotDrinks: 'مشروبات ساخنة',
  CategoryType.coldDrinks: 'مشروبات باردة',
  CategoryType.softDrinks: 'مشروبات غازية',
  CategoryType.snacks: 'سناكس',
  CategoryType.other: 'أخرى',
};
