class VeggieModel {
  final int id;
  final String name;
  final String description;
  final String image;
  final String colorCategory;
  final List<String> benefits;
  final VeggieProperties properties;

  VeggieModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.colorCategory,
    required this.benefits,
    required this.properties,
  });

  factory VeggieModel.fromJson(Map<String, dynamic> json) {
    return VeggieModel(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      colorCategory: json['color_category'] as String,
      benefits: List<String>.from(json['benefits']),
      properties: VeggieProperties.fromJson(json['properties']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'color_category': colorCategory,
      'benefits': benefits,
      'properties': properties.toJson(),
    };
  }
}

class VeggieProperties {
  final String family;
  final List<String> bestEaten;

  VeggieProperties({required this.family, required this.bestEaten});

  factory VeggieProperties.fromJson(Map<String, dynamic> json) {
    return VeggieProperties(
      family: json['family'] as String,
      bestEaten: List<String>.from(json['best_eaten']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'family': family, 'best_eaten': bestEaten};
  }
}
