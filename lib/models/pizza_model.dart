class Pizza {
  final String name;
  final Map<String, String> prices; // S, M, L prices
  final Map<String, String> descriptions; // S, M, L descriptions
  final String image;

  Pizza({
    required this.name,
    required this.prices,
    required this.descriptions,
    required this.image,
  });

  // Get price for a specific size
  String getPrice(int sizeIndex) {
    final sizes = ['S', 'M', 'L'];
    return prices[sizes[sizeIndex]] ?? prices['M'] ?? '';
  }

  // Get description for a specific size
  String getDescription(int sizeIndex) {
    final sizes = ['S', 'M', 'L'];
    return descriptions[sizes[sizeIndex]] ?? descriptions['M'] ?? '';
  }

  factory Pizza.fromJson(Map<String, dynamic> json) {
    return Pizza(
      name: json['name'] as String,
      prices: Map<String, String>.from(json['prices'] as Map),
      descriptions: Map<String, String>.from(json['descriptions'] as Map),
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['prices'] = prices;
    data['descriptions'] = descriptions;
    data['image'] = image;
    return data;
  }
}

