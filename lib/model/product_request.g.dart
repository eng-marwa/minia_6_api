// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductRequest _$ProductRequestFromJson(Map<String, dynamic> json) =>
    ProductRequest(
      json['title'] as String?,
      json['description'] as String?,
      json['category'] as String?,
      (json['price'] as num?)?.toDouble(),
      (json['discountPercentage'] as num?)?.toDouble(),
      (json['stock'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProductRequestToJson(ProductRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'price': instance.price,
      'discountPercentage': instance.discountPercentage,
      'stock': instance.stock,
    };
