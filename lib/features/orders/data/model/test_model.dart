// class ProductEntity {
//   final String? id;
//   final String? name;
//   final String? description;
//   final num? price;
//   final String? categoryId;
//   final String? gender;
//   final List<String>? tags;
//   final String? imageUrl;
//   final String? brand;
//   final bool? inStock;
//   final int? stockQuantity;
//   final String? sku;
//   final num? weight;
//   final ProductDimensions? dimensions;
//   final ProductRating? rating;
//   final ProductDiscount? discount;
//   final bool? isActive;
//   final int? featuredOrder;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//
//   // Virtual fields (calculated)
//   final num? discountedPrice;
//   final String? formattedPrice;
//   final String? categoryName;
//
//   const ProductEntity({
//     this.id,
//     this.name,
//     this.description,
//     this.price,
//     this.categoryId,
//     this.gender,
//     this.tags,
//     this.imageUrl,
//     this.brand,
//     this.inStock,
//     this.stockQuantity,
//     this.sku,
//     this.weight,
//     this.dimensions,
//     this.rating,
//     this.discount,
//     this.isActive,
//     this.featuredOrder,
//     this.createdAt,
//     this.updatedAt,
//     this.discountedPrice,
//     this.formattedPrice,
//     this.categoryName,
//   });
//
//   factory ProductEntity.fromJson(Map<String, dynamic> json) {
//     return ProductEntity(
//       id: json['_id']?.toString() ?? json['id']?.toString(),
//       name: json['name']?.toString(),
//       description: json['description']?.toString(),
//       price: _parseNumber(json['price']),
//       categoryId: json['categoryId']?.toString() ?? json['category']?.toString(),
//       gender: json['gender']?.toString(),
//       tags: _parseStringList(json['tags']),
//       imageUrl: json['imageUrl']?.toString(),
//       brand: json['brand']?.toString(),
//       inStock: json['inStock'] as bool? ?? true,
//       stockQuantity: _parseNumber(json['stockQuantity'])?.toInt() ?? 0,
//       sku: json['sku']?.toString(),
//       weight: _parseNumber(json['weight']),
//       dimensions: json['dimensions'] != null
//           ? ProductDimensions.fromJson(json['dimensions'])
//           : null,
//       rating: json['rating'] != null
//           ? ProductRating.fromJson(json['rating'])
//           : null,
//       discount: json['discount'] != null
//           ? ProductDiscount.fromJson(json['discount'])
//           : null,
//       isActive: json['isActive'] as bool? ?? true,
//       featuredOrder: _parseNumber(json['featuredOrder'])?.toInt() ?? 0,
//       createdAt: _parseDateTime(json['createdAt']),
//       updatedAt: _parseDateTime(json['updatedAt']),
//       discountedPrice: _parseNumber(json['discountedPrice']),
//       formattedPrice: json['formattedPrice']?.toString(),
//       categoryName: json['categoryName']?.toString(),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'description': description,
//       'price': price,
//       'categoryId': categoryId,
//       'gender': gender,
//       'tags': tags,
//       'imageUrl': imageUrl,
//       'brand': brand,
//       'inStock': inStock,
//       'stockQuantity': stockQuantity,
//       'sku': sku,
//       'weight': weight,
//       'dimensions': dimensions?.toJson(),
//       'rating': rating?.toJson(),
//       'discount': discount?.toJson(),
//       'isActive': isActive,
//       'featuredOrder': featuredOrder,
//       'createdAt': createdAt?.toIso8601String(),
//       'updatedAt': updatedAt?.toIso8601String(),
//       'discountedPrice': discountedPrice,
//       'formattedPrice': formattedPrice,
//       'categoryName': categoryName,
//     };
//   }
//
//   ProductEntity copyWith({
//     String? id,
//     String? name,
//     String? description,
//     num? price,
//     String? categoryId,
//     String? gender,
//     List<String>? tags,
//     String? imageUrl,
//     String? brand,
//     bool? inStock,
//     int? stockQuantity,
//     String? sku,
//     num? weight,
//     ProductDimensions? dimensions,
//     ProductRating? rating,
//     ProductDiscount? discount,
//     bool? isActive,
//     int? featuredOrder,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     num? discountedPrice,
//     String? formattedPrice,
//     String? categoryName,
//   }) {
//     return ProductEntity(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       description: description ?? this.description,
//       price: price ?? this.price,
//       categoryId: categoryId ?? this.categoryId,
//       gender: gender ?? this.gender,
//       tags: tags ?? this.tags,
//       imageUrl: imageUrl ?? this.imageUrl,
//       brand: brand ?? this.brand,
//       inStock: inStock ?? this.inStock,
//       stockQuantity: stockQuantity ?? this.stockQuantity,
//       sku: sku ?? this.sku,
//       weight: weight ?? this.weight,
//       dimensions: dimensions ?? this.dimensions,
//       rating: rating ?? this.rating,
//       discount: discount ?? this.discount,
//       isActive: isActive ?? this.isActive,
//       featuredOrder: featuredOrder ?? this.featuredOrder,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       discountedPrice: discountedPrice ?? this.discountedPrice,
//       formattedPrice: formattedPrice ?? this.formattedPrice,
//       categoryName: categoryName ?? this.categoryName,
//     );
//   }
//
//   // Helper method to get the display price (discounted if available)
//   num get displayPrice => discountedPrice ?? price ?? 0;
//
//   // Helper method to check if product has discount
//   bool get hasDiscount => discount != null &&
//       discount!.isValid &&
//       (discountedPrice ?? 0) < (price ?? 0);
//
//   // Helper method to get discount amount
//   num get discountAmount => hasDiscount ? (price ?? 0) - (discountedPrice ?? 0) : 0;
//
//   // Helper method to get availability status
//   String get availabilityStatus {
//     if (!(isActive ?? true)) return 'Discontinued';
//     if (!(inStock ?? true)) return 'Out of Stock';
//     if ((stockQuantity ?? 0) <= 5) return 'Low Stock';
//     return 'In Stock';
//   }
//
//   // Helper method for search/filtering
//   bool matchesSearchQuery(String query) {
//     if (query.isEmpty) return true;
//
//     final searchQuery = query.toLowerCase();
//     return (name?.toLowerCase().contains(searchQuery) ?? false) ||
//         (description?.toLowerCase().contains(searchQuery) ?? false) ||
//         (brand?.toLowerCase().contains(searchQuery) ?? false) ||
//         (tags?.any((tag) => tag.toLowerCase().contains(searchQuery)) ?? false);
//   }
//
//   static num? _parseNumber(dynamic value) {
//     if (value == null) return null;
//     if (value is num) return value;
//     if (value is String) return num.tryParse(value);
//     return null;
//   }
//
//   static List<String>? _parseStringList(dynamic value) {
//     if (value == null) return null;
//     if (value is List) {
//       return value.map((e) => e.toString()).toList();
//     }
//     return null;
//   }
//
//   static DateTime? _parseDateTime(dynamic value) {
//     if (value == null) return null;
//     if (value is String) return DateTime.tryParse(value);
//     if (value is Map && value['\$date'] != null) {
//       return DateTime.tryParse(value['\$date']);
//     }
//     return null;
//   }
//
//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//           other is ProductEntity &&
//               runtimeType == other.runtimeType &&
//               id == other.id;
//
//   @override
//   int get hashCode => id.hashCode;
//
//   @override
//   String toString() {
//     return 'ProductEntity{id: $id, name: $name, brand: $brand, price: $price}';
//   }
// }
//
// // Supporting classes
// class ProductDimensions {
//   final num? length;
//   final num? width;
//   final num? height;
//
//   const ProductDimensions({
//     this.length,
//     this.width,
//     this.height,
//   });
//
//   factory ProductDimensions.fromJson(Map<String, dynamic> json) {
//     return ProductDimensions(
//       length: ProductEntity._parseNumber(json['length']),
//       width: ProductEntity._parseNumber(json['width']),
//       height: ProductEntity._parseNumber(json['height']),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'length': length,
//       'width': width,
//       'height': height,
//     };
//   }
// }
//
// class ProductRating {
//   final num? average;
//   final int? count;
//
//   const ProductRating({
//     this.average,
//     this.count,
//   });
//
//   factory ProductRating.fromJson(Map<String, dynamic> json) {
//     return ProductRating(
//       average: ProductEntity._parseNumber(json['average']),
//       count: ProductEntity._parseNumber(json['count'])?.toInt(),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'average': average,
//       'count': count,
//     };
//   }
//
//   // Helper to get star rating display
//   String get starsDisplay {
//     final rating = average ?? 0;
//     final fullStars = rating.floor();
//     final hasHalfStar = (rating - fullStars) >= 0.5;
//
//     String stars = '★' * fullStars;
//     if (hasHalfStar) stars += '☆';
//     stars += '☆' * (5 - fullStars - (hasHalfStar ? 1 : 0));
//
//     return '$stars (${count ?? 0})';
//   }
// }
//
// class ProductDiscount {
//   final num? percentage;
//   final DateTime? startDate;
//   final DateTime? endDate;
//
//   const ProductDiscount({
//     this.percentage,
//     this.startDate,
//     this.endDate,
//   });
//
//   factory ProductDiscount.fromJson(Map<String, dynamic> json) {
//     return ProductDiscount(
//       percentage: ProductEntity._parseNumber(json['percentage']),
//       startDate: ProductEntity._parseDateTime(json['startDate']),
//       endDate: ProductEntity._parseDateTime(json['endDate']),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'percentage': percentage,
//       'startDate': startDate?.toIso8601String(),
//       'endDate': endDate?.toIso8601String(),
//     };
//   }
//
//   // Helper to check if discount is currently valid
//   bool get isValid {
//     if (percentage == null || percentage! <= 0) return false;
//
//     final now = DateTime.now();
//     if (startDate != null && now.isBefore(startDate!)) return false;
//     if (endDate != null && now.isAfter(endDate!)) return false;
//
//     return true;
//   }
//
//   // Helper to get discount label
//   String get label => '${percentage?.toInt()}% OFF';
// }
//
// // Category Entity
// class CategoryEntity {
//   final String? id;
//   final String? name;
//   final String? description;
//   final String? slug;
//   final String? icon;
//   final String? imageUrl;
//   final String? parentCategory;
//   final int? level;
//   final bool? isActive;
//   final int? sortOrder;
//   final CategorySettings? settings;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final int? productCount;
//
//   const CategoryEntity({
//     this.id,
//     this.name,
//     this.description,
//     this.slug,
//     this.icon,
//     this.imageUrl,
//     this.parentCategory,
//     this.level,
//     this.isActive,
//     this.sortOrder,
//     this.settings,
//     this.createdAt,
//     this.updatedAt,
//     this.productCount,
//   });
//
//   factory CategoryEntity.fromJson(Map<String, dynamic> json) {
//     return CategoryEntity(
//       id: json['_id']?.toString() ?? json['id']?.toString(),
//       name: json['name']?.toString(),
//       description: json['description']?.toString(),
//       slug: json['slug']?.toString(),
//       icon: json['icon']?.toString(),
//       imageUrl: json['imageUrl']?.toString(),
//       parentCategory: json['parentCategory']?.toString(),
//       level: ProductEntity._parseNumber(json['level'])?.toInt() ?? 0,
//       isActive: json['isActive'] as bool? ?? true,
//       sortOrder: ProductEntity._parseNumber(json['sortOrder'])?.toInt() ?? 0,
//       settings: json['settings'] != null
//           ? CategorySettings.fromJson(json['settings'])
//           : null,
//       createdAt: ProductEntity._parseDateTime(json['createdAt']),
//       updatedAt: ProductEntity._parseDateTime(json['updatedAt']),
//       productCount: ProductEntity._parseNumber(json['productCount'])?.toInt(),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'description': description,
//       'slug': slug,
//       'icon': icon,
//       'imageUrl': imageUrl,
//       'parentCategory': parentCategory,
//       'level': level,
//       'isActive': isActive,
//       'sortOrder': sortOrder,
//       'settings': settings?.toJson(),
//       'createdAt': createdAt?.toIso8601String(),
//       'updatedAt': updatedAt?.toIso8601String(),
//       'productCount': productCount,
//     };
//   }
// }
//
// class CategorySettings {
//   final bool? showInNavigation;
//   final bool? featuredOnHomepage;
//   final bool? requiresAgeVerification;
//
//   const CategorySettings({
//     this.showInNavigation,
//     this.featuredOnHomepage,
//     this.requiresAgeVerification,
//   });
//
//   factory CategorySettings.fromJson(Map<String, dynamic> json) {
//     return CategorySettings(
//       showInNavigation: json['showInNavigation'] as bool?,
//       featuredOnHomepage: json['featuredOnHomepage'] as bool?,
//       requiresAgeVerification: json['requiresAgeVerification'] as bool?,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'showInNavigation': showInNavigation,
//       'featuredOnHomepage': featuredOnHomepage,
//       'requiresAgeVerification': requiresAgeVerification,
//     };
//   }
// }