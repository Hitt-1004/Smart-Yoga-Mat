class Product {
  final int id;
  final String title;
  final String description;
  final String imageUrl;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  // Convert Product to Map for database insertion
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  // Create a Product from a Map (useful for fetching from DB)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      imageUrl: map['imageUrl'],
    );
  }
}
