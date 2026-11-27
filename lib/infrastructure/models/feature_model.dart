class FeatureModel {
  final String id;
  final String name;
  final String icon;
  final String image;
  final String description;
  final bool visible;

  const FeatureModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
    required this.description,
    required this.visible,
  });

  factory FeatureModel.fromJson(Map<String, dynamic> json) {
    return FeatureModel(
      id: json['FeatureId'] ?? '',
      name: json['FeatureName'] ?? '',
      icon: json['Icon'] ?? '',
      image: json['ImagePath'] ?? '',
      description: json['Description'] ?? '',
      visible: json['Visible'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'image': image,
      'description': description,
      'visible': visible,
    };
  }
}
