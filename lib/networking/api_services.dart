import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:minia_6_api/model/product_request.dart';
import 'package:minia_6_api/model/products_response.dart';
import 'package:minia_6_api/networking/api_constants.dart';
import 'package:minia_6_api/networking/api_exception.dart';
import 'package:minia_6_api/networking/api_result.dart';
import 'package:minia_6_api/networking/dio_config.dart';

class ApiServices {
  ApiServices._();

  static final ApiServices instance = ApiServices._();

  Future<ApiResult<ProductsResponse>> fetchProducts() async {
    try {
      Response response = await DioConfig.getDio().get(ApiConstants.products);
      if (response.statusCode == 200) {
        return ApiResult.success(ProductsResponse.fromJson(response.data));
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage ?? 'Unknown error',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      debugPrint('Error: ${e.message}');
      return ApiResult.failure(handleDioError(e));
    }
  }

  Future<ApiResult<Product>> addProduct(ProductRequest product) async {
    try {
      Response response = await DioConfig.getDio().post(
        ApiConstants.addProduct,
        data: product.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResult.success(Product.fromJson(response.data));
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage,
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      debugPrint('Error: ${e.message}');
      return ApiResult.failure(handleDioError(e));
    }
  }
}
