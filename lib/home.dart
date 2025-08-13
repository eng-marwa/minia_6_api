import 'package:flutter/material.dart';
import 'package:minia_6_api/model/product_request.dart';
import 'package:minia_6_api/model/products_response.dart';
import 'package:minia_6_api/networking/api_result.dart';
import 'package:minia_6_api/networking/api_services.dart';
import 'package:minia_6_api/widgets/products_list.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  ProductsResponse? productsResponse;
  String? errorMessage;
  bool isLoading = false;

  @override
  void initState() {
    handleProductsResult();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () => _addNewProduct(),
                child: Text('Add New product'),
              ),
              SizedBox(height: 20),
              isLoading
                  ? Center(child: CircularProgressIndicator())
                  : (productsResponse == null
                        ? Center(
                            child: Text(errorMessage ?? "Something went wrong"),
                          )
                        : ProductsList(productsList: productsResponse!.products)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> handleProductsResult() async {
    setState(() {
      isLoading = true;
    });
    ApiResult<ProductsResponse> result = await ApiServices.instance
        .fetchProducts();
    result.when(
      success: (data) {
        setState(() {
          productsResponse = data;
          isLoading = false;
          errorMessage = null;
        });
      },
      failure: (exception) {
        setState(() {
          errorMessage = exception.message ?? "Something went wrong";
          productsResponse = null;
          isLoading = false;
        });
      },
    );
  }

  Future<void> _addNewProduct() async {
    ApiResult<Product> result = await ApiServices.instance.addProduct(
      ProductRequest('Marwa Galaxy', 'My mobile', 'smartphones', 500000, 10, 1),
    );
    result.when(
      success: (data) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Product added successfully: ${data.title}')),
        );

        print('Product added successfully: ${data.title}');
      },
      failure: (exception) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(exception.message ?? "Failed to add product")),
        );
      },
    );
  }
}
