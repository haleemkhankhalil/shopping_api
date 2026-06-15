import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_api/models/productmodel.dart';
import 'package:shopping_api/widget/product_card.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<ProductModel> productlist = [];
  Future<List<ProductModel>> getproductapi() async{
    final response = await http.get(Uri.parse("https://fakestoreapi.com/products"),);
    if(response.statusCode == 200) {
      final data = jsonDecode(response.body);
      for (Map<String, dynamic>i in data) {
      productlist.add(ProductModel.fromJson(i));
      }
    }

  return productlist;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

          title: Text("SHOPPING STORE"),
      centerTitle: true,),
      body:
  FutureBuilder(future:getproductapi() , builder: (context, snapshot) {
    if(snapshot.connectionState == ConnectionState.waiting){
      return Center(child: CircularProgressIndicator(),);
    } 
    return ListView.builder(

      itemCount: snapshot.data!.length,
        itemBuilder: (context , index){
          final Product = snapshot.data![index];
        return ProductCard(product: productlist[index]);
        }
    );

  }

  )


    );}
}
