class CategoryModel {
  final String id;
  final String name;
  final List<String> image;
  final String description;
  final bool isFeatured;
  final bool isActive;
  final String? parentId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CategoryModel({
    required this.id,
    required this.name,
    this.image = const [],
    this.description = '',
    this.isFeatured = false,
    this.isActive = true,
    this.parentId,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image:
          (json['image'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
      description: json['description']?.toString() ?? '',
      isFeatured: json['isFeatured'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
      parentId: json['parentId'] == null
          ? null
          : json['parentId'] is Map
          ? json['parentId']['_id']?.toString()
          : json['parentId'].toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'image': image,
      'description': description,
      'isFeatured': isFeatured,
      'isActive': isActive,
      'parentId': parentId,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    List<String>? image,
    String? description,
    bool? isFeatured,
    bool? isActive,
    String? parentId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      description: description ?? this.description,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      parentId: parentId ?? this.parentId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
