import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/product_details.dart';

class StorageHelper{
  final GetStorage box = GetStorage();

  static ValueNotifier<List<int>> ids = ValueNotifier([]);

  Future<List<ProductDetailsData>> storeCartList(ProductDetailsData product,{int? quantity}) async {
    List<dynamic> products = box.read('cart') ?? [];
    List<ProductDetailsData> allProducts = [];
    int? have;
    for(int i=0; i<products.length; i++){
      ProductDetailsData pd = ProductDetailsData.fromJson(products[i]);
      if(product == pd){
        have = i;
      } else {
        allProducts.add(pd);
      }
    }
    if(have!=null){
      if(product.type!.toLowerCase() != 'physical') {
        product.count = 1;
      }
      products[have] = product.toJson();
      await box.write('cart',products);
    } else {
      await box.write('cart',products..add(product.toJson()));
      allProducts = [product, ...allProducts];
    }
    ids.value = allProducts.map((e) => e.id!.toInt()).toList();
    return allProducts;
  }



  Future<List<ProductDetailsData>> removeCartList(ProductDetailsData product) async {
    List<dynamic> products = box.read('cart') ?? [];
    List<ProductDetailsData> allProducts = [];
    for(int i=0; i<products.length; i++){
      allProducts.add(ProductDetailsData.fromJson(products[i]));
    }
    int index = allProducts.indexOf(product);
    allProducts.removeAt(index);
    products.removeAt(index);
    await box.write('cart',products);
    ids.value = allProducts.map((e) => e.id!.toInt()).toList();
    return allProducts;
  }

  List<ProductDetailsData> getCartList() {
    List<dynamic> products = box.read('cart') ?? [];
    List<ProductDetailsData> allProducts = [];
    for(int i=0; i<products.length; i++){
      allProducts.add(ProductDetailsData.fromJson(products[i]));
    }
    ids.value = allProducts.map((e) => e.id!.toInt()).toList();
    return allProducts;
  }

  Future clearAll() async {
    ids.value = [];
    await box.write('cart',[]);
  }

}
