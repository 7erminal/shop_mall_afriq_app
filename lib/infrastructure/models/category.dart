class Category {
  final String id;
  final String name;
  final String icon;
  final String image;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['CategoryId'] ?? '',
      name: json['CategoryName'] ?? '',
      icon: json['Icon'] ?? '',
      image: json['ImagePath'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'image': image,
    };
  }
}
