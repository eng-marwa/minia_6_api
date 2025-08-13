// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductsResponse _$ProductsResponseFromJson(Map<String, dynamic> json) =>
    ProductsResponse(
      (json['products'] as List<dynamic>)
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductsResponseToJson(ProductsResponse instance) =>
    <String, dynamic>{'products': instance.products};

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
  (json['id'] as num?)?.toInt(),
  json['title'] as String?,
  json['description'] as String?,
  json['category'] as String?,
  (json['price'] as num?)?.toDouble(),
  (json['discountPercentage'] as num?)?.toDouble(),
  (json['rating'] as num?)?.toDouble(),
  (json['stock'] as num?)?.toInt(),
  (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  json['brand'] as String?,
  (json['reviews'] as List<dynamic>?)
      ?.map((e) => Reviews.fromJson(e as Map<String, dynamic>))
      .toList(),
  json['returnPolicy'] as String?,
  (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
  json['thumbnail'] as String?,
);

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
  'price': instance.price,
  'discountPercentage': instance.discount,
  'rating': instance.rating,
  'stock': instance.stock,
  'tags': instance.tags,
  'brand': instance.brand,
  'reviews': instance.reviews,
  'returnPolicy': instance.returnPolicy,
  'images': instance.images,
  'thumbnail': instance.thumbnail,
};

Reviews _$ReviewsFromJson(Map<String, dynamic> json) => Reviews(
  (json['rating'] as num?)?.toInt(),
  json['comment'] as String?,
  json['date'] as String?,
  json['reviewerName'] as String?,
  json['reviewerEmail'] as String?,
);

Map<String, dynamic> _$ReviewsToJson(Reviews instance) => <String, dynamic>{
  'rating': instance.rating,
  'comment': instance.comment,
  'date': instance.date,
  'reviewerName': instance.reviewerName,
  'reviewerEmail': instance.reviewerEmail,
};
