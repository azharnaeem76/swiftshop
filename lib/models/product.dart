class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviewCount,
  });

  /// Formatted price with dollar sign, e.g. "$1,299.99"
  String get formattedPrice {
    final wholePart = price.toInt();
    final cents = ((price - wholePart) * 100).round();
    final withCommas = wholePart.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    return cents > 0 ? '\$$withCommas.${cents.toString().padLeft(2, '0')}' : '\$$withCommas';
  }
}
