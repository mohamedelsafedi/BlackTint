import 'package:king_commerce/data/meta_links.dart';

class Products {
  Products({
      this.status, 
      this.data, 
      this.error,});

  Products.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? ProductData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  ProductData? data;
  List<dynamic>? error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ProductData {
  ProductData({
      this.data, 
      this.links, 
      this.meta,});

  ProductData.fromJson(dynamic json) {
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Product.fromJson(v));
      });
    }
    links = json['links'] != null ? Links.fromJson(json['links']) : null;
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<Product>? data;
  Links? links;
  Meta? meta;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (links != null) {
      map['links'] = links?.toJson();
    }
    if (meta != null) {
      map['meta'] = meta?.toJson();
    }
    return map;
  }

}

class Product {
  Product({
      this.id, 
      this.title, 
      this.thumbnail, 
      this.rating, 
      this.currentPrice, 
      this.previousPrice, 
      this.createdAt, 
      this.updatedAt,});

  Product.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    thumbnail = json['thumbnail'];
    rating = json['rating'];
    currentPrice = json['current_price'];
    previousPrice = json['previous_price'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? title;
  String? thumbnail;
  String? rating;
  String? currentPrice;
  String? previousPrice;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['thumbnail'] = thumbnail;
    map['rating'] = rating;
    map['current_price'] = currentPrice;
    map['previous_price'] = previousPrice;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}