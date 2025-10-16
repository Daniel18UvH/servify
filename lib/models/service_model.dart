class ServiceModel {
  String id;
  String title;
  String category;
  String description;
  String providerId;

  ServiceModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.providerId,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'description': description,
      'providerId': providerId,
    };
  }

  factory ServiceModel.fromMap(String id, Map<String, dynamic> map) {
    return ServiceModel(
      id: id,
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      providerId: map['providerId'] ?? '',
    );
  }
}
