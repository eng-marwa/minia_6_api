import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'products_response.g.dart';

part 'products_response.freezed.dart';

@JsonSerializable()
@freezed
class ProductsResponse with _$ProductsResponse {
  final List<Product> products;

  ProductsResponse(this.products);

  factory ProductsResponse.fromJson(Map<String,dynamic> json)=>_$ProductsResponseFromJson(json);
}

@JsonSerializable()
class Product {
  final int? id;
  final String? title;
  final String? description;
  final String? category;
  final double? price;
  @JsonKey(name: "discountPercentage")
  final double? discount;
  final double? rating;
  final int? stock;
  final List<String>? tags;
  final String? brand;
  final List<Reviews>? reviews;
  final String? returnPolicy;
  final List<String>? images;
  final String? thumbnail;

  Product(
    this.id,
    this.title,
    this.description,
    this.category,
    this.price,
    this.discount,
    this.rating,
    this.stock,
    this.tags,
    this.brand,
    this.reviews,
    this.returnPolicy,
    this.images,
    this.thumbnail,
  );

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
}

@JsonSerializable()
class Reviews {
  final int? rating;
  final String? comment;
  final String? date;
  final String? reviewerName;
  final String? reviewerEmail;

  Reviews(
    this.rating,
    this.comment,
    this.date,
    this.reviewerName,
    this.reviewerEmail,
  );
  factory Reviews.fromJson(Map<String, dynamic> json) => _$ReviewsFromJson(json);
}
