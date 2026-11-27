import 'package:flutter/material.dart';

class PurposeModel {
  final String id;
  final String name;
  final String icon;
  final String image;
  final String description;
  final bool visible;

  const PurposeModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
    required this.description,
    required this.visible,
  });

  factory PurposeModel.fromJson(Map<String, dynamic> json) {
    return PurposeModel(
      id: json['PurposeId'] ?? '',
      name: json['Purpose'] ?? '',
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
