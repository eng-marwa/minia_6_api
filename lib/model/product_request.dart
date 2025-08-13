import 'package:json_annotation/json_annotation.dart';

part 'product_request.g.dart';

@JsonSerializable()
class ProductRequest {
  final String? title;
  final String? description;
  final String? category;
  final double? price;
  final double? discountPercentage;
  final int? stock;

  ProductRequest(
    this.title,
    this.description,
    this.category,
    this.price,
    this.discountPercentage,
    this.stock,
  );

  Map<String, dynamic> toJson() => _$ProductRequestToJson(this);


}
