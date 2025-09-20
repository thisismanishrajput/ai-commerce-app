// To parse this JSON data, do
//
//     final productResponse = productResponseFromJson(jsonString);

import 'dart:convert';

ProductResponse productResponseFromJson(String str) => ProductResponse.fromJson(json.decode(str));

String productResponseToJson(ProductResponse data) => json.encode(data.toJson());

class ProductResponse {
  final String? status;
  final String? message;
  final List<ProductEntity>? data;

  ProductResponse({
    this.status,
    this.message,
    this.data,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) => ProductResponse(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<ProductEntity>.from(json["data"]!.map((x) => ProductEntity.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class ProductEntity {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final dynamic category;
  final String? gender;
  final List<String>? tags;
  final String? imageUrl;
  final String? brand;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProductEntity({
    this.id,
    this.name,
    this.description,
    this.price,
    this.category,
    this.gender,
    this.tags,
    this.imageUrl,
    this.brand,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductEntity.fromJson(Map<String, dynamic> json) => ProductEntity(
    id: json["_id"],
    name: json["name"],
    description: json["description"],
    price: json["price"],
    category: json["category"],
    gender: json["gender"],
    tags: json["tags"] == null ? [] : List<String>.from(json["tags"]!.map((x) => x)),
    imageUrl: json["imageUrl"],
    brand: json["brand"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "description": description,
    "price": price,
    "category": category,
    "gender": gender,
    "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x)),
    "imageUrl": imageUrl,
    "brand": brand,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };
}

class CategoryClass {
  final String? id;
  final String? name;

  CategoryClass({
    this.id,
    this.name,
  });

  factory CategoryClass.fromJson(Map<String, dynamic> json) => CategoryClass(
    id: json["_id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
  };
}
