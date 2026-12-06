
class Product {
  final String title;
  final String author;
  final String image;
  final int price;
  final int? originalPrice;
  final int? discount;

  const Product({
    required this.title,
    required this.author,
    required this.image,
    required this.price,
    this.originalPrice,
    this.discount,
  });
}
