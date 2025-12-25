class ProductModel {
  final String title;
  final String image;
  final double price;
  final double oldPrice;
  final String description;
  final String ingredients;
  final String expiryDate;
  final String brandName;

  ProductModel({
    required this.title,
    required this.image,
    required this.price,
    this.oldPrice = 0.0,
    this.description = "",
    this.ingredients = "",
    this.expiryDate = "",
    this.brandName = "",
  });
}
