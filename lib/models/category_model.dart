class CategoryModel {
  final String title;
  final String imagePath;

  const CategoryModel({required this.title, required this.imagePath});
}

List<CategoryModel> _categories = [
  CategoryModel(
    title: "Baby wears",
    imagePath: 'assets/images/baby wears.jpg.jpeg',
  ),
  CategoryModel(
    title: "Female wears",
    imagePath: 'assets/images/female wears.jpeg',
  ),
  CategoryModel(
    title: "Male wears",
    imagePath: 'assets/images/male wears.jpeg',
  ),
  CategoryModel(title: "Jewelry", imagePath: 'assets/images/jewelry.jpg.jpeg'),
  CategoryModel(title: "Scents", imagePath: 'assets/images/scents.jpeg'),
  CategoryModel(title: "Shoes", imagePath: 'assets/images/shoes.jpg.jpeg'),
];

List<CategoryModel> get categories => _categories;
