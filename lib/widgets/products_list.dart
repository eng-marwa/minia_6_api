import 'package:flutter/material.dart';
import 'package:minia_6_api/model/products_response.dart';

class ProductsList extends StatelessWidget {
  const ProductsList({super.key, required this.productsList});

  final List<Product> productsList;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => ListTile(
        leading: Image.network(
          productsList[index].thumbnail ??
              'https://static.vecteezy.com/system/resources/thumbnails/007/104/553/small_2x/search-no-result-not-found-concept-illustration-flat-design-eps10-modern-graphic-element-for-landing-page-empty-state-ui-infographic-icon-vector.jpg',
          width: 100,
        ),
        title: Text(
          productsList[index].title ?? 'No Title',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        subtitle: Text(
          productsList[index].description ?? 'No Description',maxLines: 2,overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.blueGrey[500], fontSize: 12),
        ),
      ),
      separatorBuilder: (context, index) => Divider(color: Colors.blueGrey[50],endIndent: 30,indent: 30,),
      itemCount: productsList.length,
    );
  }

  void fetchData(){
    Future.wait([
      //Request to fetch data 1
      //Request to fetch data 2
    ]);
  }
}
