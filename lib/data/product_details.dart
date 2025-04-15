import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:king_commerce/Widgets/app_expansiontile.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/products.dart';

class ProductDetails {
  ProductDetails({
      this.status, 
      this.data, 
      this.error,});

  ProductDetails.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? ProductDetailsData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  ProductDetailsData? data;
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

class ProductDetailsData extends Equatable{
  ProductDetailsData({
      this.id, 
      this.userId,
      this.title,
      this.type, 
      this.attributes, 
      this.thumbnail, 
      this.firstImage, 
      this.images, 
      this.rating, 
      this.currentPrice, 
      this.previousPrice, 
      this.stock, 
      this.stockCheck,
      this.condition,
      this.video, 
      this.estimatedShippingTime, 
      this.colors, 
      this.sizes, 
      this.sizeQuantity, 
      this.sizePrice, 
      this.details, 
      this.policy, 
      this.wholeSellQuantity, 
      this.wholeSellDiscount, 
      this.reviews, 
      this.comments, 
      this.relatedProducts, 
      this.shop, 
      this.createdAt, 
      this.updatedAt,
      this.sizeData,
      this.selectedSize,
      this.selectedColor,
      this.count,
  });

  ProductDetailsData.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id']?.toString();
    title = json['title']?.toString();
    type = json['type'];
    if(json['attributes']!=null) {
      attributes = Attributes.fromJson(json['attributes']);
    }
    thumbnail = json['thumbnail']?.toString();
    firstImage = json['first_image']?.toString();
    if (json['images'] != null) {
      images = [];
      json['images'].forEach((v) {
        images?.add(Images.fromJson(v));
      });
    }
    count = json['count'] ?? 1;
    rating = json['rating'];
    currentPrice = json['current_price']?.toString();
    previousPrice = json['previous_price']?.toString();
    stock = json['stock']?.toString();
    stockCheck = (json['stock_check'] ?? '0').toString().toInt;
    condition = json['condition']?.toString();
    video = json['video'];
    estimatedShippingTime = json['estimated_shipping_time']?.toString();
    colors = [];
    if(json['colors'].toString().isNotEmpty) {
      colors = json['colors'] != null ? json['colors'].cast<String>() : [];
    }
    if(colors!.isEmpty){
      if(json['colors_all'].toString().isNotEmpty) {
        colors = json['colors_all'] != null ? json['colors_all'].cast<String>() : [];
      }
    }
    sizes = [];
    if(json['sizes'].toString().isNotEmpty) {
      sizes = json['sizes'] != null ? json['sizes'].cast<String>() : [];
    }
    sizeQuantity = [];
    if(json['size_quantity'].toString().isNotEmpty) {
      sizeQuantity = json['size_quantity'] != null ? json['size_quantity'].cast<String>() : [];
    }
    sizePrice = [];
    if(json['size_price'].toString().isNotEmpty) {
      sizePrice = json['size_price'] != null ? json['size_price'].cast<String>() : [];
    }
    details = json['details']?.toString();
    policy = json['policy']?.toString();
    wholeSellQuantity = [];
    if(json['whole_sell_quantity'].toString().isNotEmpty){
      wholeSellQuantity = json['whole_sell_quantity'] != null ? json['whole_sell_quantity'].cast<String>() : [];
    }
    wholeSellDiscount = [];
    if(json['whole_sell_discount'].toString().isNotEmpty){
      wholeSellDiscount = json['whole_sell_discount'] != null ? json['whole_sell_discount'].cast<String>() : [];
    }
    reviews = [];
    if (json['reviews'] != null) {
      json['reviews'].forEach((v) {
        reviews?.add(Reviews.fromJson(v));
      });
    }
    comments = [];
    if (json['comments'] != null) {
      json['comments'].forEach((v) {
        comments?.add(Comments.fromJson(v));
      });
    }
    if (json['related_products'] != null) {
      relatedProducts = [];
      json['related_products'].forEach((v) {
        relatedProducts?.add(Product.fromJson(v));
      });
    }
    shop = json['shop'] != null ? Shop.fromJson(json['shop']) : null;
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
    sizeData = [];
    selectedSize = json['selectedSize'] ?? 0;
    selectedColor = json['selectedColor'] ?? 0;
    if(sizes!.isNotEmpty) {
      if (json['size_data'] != null) {
        json['size_data'].forEach((v) {
          sizeData?.add(SizeData.fromJson(v));
        });
      } else {
        for (int i = 0; i < sizes!.length; i++) {
          try {
            int index = sizeData!.indexOf(
                sizeData!.firstWhere((element) => element.name == sizes![i]));
            SizeData sd = sizeData![index];
            sd.quantities!.add(sizeQuantity![i]);
            sd.prices!.add(sizePrice![i]);
            sizeData![index] = sd;
          } catch (e) {
            sizeData!.add(makeSizeData(i));
          }
        }
      }
    }
  }
  num? id;
  String? userId;
  String? title;
  String? type;
  Attributes? attributes;
  String? thumbnail;
  String? firstImage;
  List<Images>? images;
  String? rating;
  String? currentPrice;
  String? previousPrice;
  String? stock;
  int? stockCheck;
  String? condition;
  dynamic video;
  String? estimatedShippingTime;
  List<String>? colors;
  List<String>? sizes;
  List<String>? sizeQuantity;
  List<String>? sizePrice;
  String? details;
  String? policy;
  List<String>? wholeSellQuantity;
  List<String>? wholeSellDiscount;
  List<Reviews>? reviews;
  List<Comments>? comments;
  List<Product>? relatedProducts;
  List<SizeData>? sizeData;
  int? count;
  int? selectedSize;
  int? selectedColor;
  Shop? shop;
  String? createdAt;
  String? updatedAt;

  SizeData makeSizeData(int index){
    return SizeData(
      name: sizes![index],
      prices: [sizePrice![index]],
      quantities: [sizeQuantity![index]],
      selectedIndex: 0
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['title'] = title;
    map['type'] = type;
    map['attributes'] = attributes?.toJson();
    map['thumbnail'] = thumbnail;
    map['first_image'] = firstImage;
    if (images != null) {
      map['images'] = images?.map((v) => v.toJson()).toList();
    }
    map['count'] = count ?? 1;
    map['rating'] = rating;
    map['current_price'] = currentPrice;
    map['previous_price'] = previousPrice;
    map['stock'] = stock;
    map['stock_check'] = stockCheck;
    map['condition'] = condition;
    map['video'] = video;
    map['estimated_shipping_time'] = estimatedShippingTime;
    map['colors'] = colors;
    map['sizes'] = sizes;
    map['size_quantity'] = sizeQuantity;
    map['size_price'] = sizePrice;
    map['details'] = details;
    map['policy'] = policy;
    map['whole_sell_quantity'] = wholeSellQuantity;
    map['whole_sell_discount'] = wholeSellDiscount;
    map['selectedSize'] = selectedSize;
    map['selectedColor'] = selectedColor;
    if (reviews != null) {
      map['reviews'] = reviews?.map((v) => v.toJson()).toList();
    }
    if (comments != null) {
      map['comments'] = comments?.map((v) => v.toJson()).toList();
    }
    if (relatedProducts != null) {
      map['related_products'] = relatedProducts?.map((v) => v.toJson()).toList();
    }
    if (sizeData != null) {
      map['size_data'] = sizeData?.map((v) => v.toJson()).toList();
    }
    if (shop != null) {
      map['shop'] = shop?.toJson();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id];
  
  
  String getProductPrice({bool withQuantity=false}){
    double price=0;
    /*if(attributes!=null){
      for(int i=0;i<attributes!.attribute!.length;i++){
        price+=double.parse(attributes!.attribute![i].prices![attributes!.attribute![i].selected!.indexOf(true)]);
      }
    }
    if(sizeData!.isNotEmpty){
      price+=sizeData![selectedSize!].prices![sizeData![selectedSize!].selectedIndex!].toDouble;
    }*/
    return ((currentPrice!.toDouble + price) * (withQuantity ? count! : 1)).toString();
  }

  bool haveAvailableStock({int? change}){
    bool haveStock = true;
    if((type ?? '') == 'Physical'){
      if(stockCheck == 0){
        haveStock = (stock ?? '0').toInt >= (count ?? 0);
      } else {
        if(sizeData!.isNotEmpty && sizeData![selectedSize!].quantities![sizeData![selectedSize!].selectedIndex!].toInt >= ((count ?? 0) + (change ?? 0))){
          haveStock = true;
        } else {
          haveStock = false;
        }
      }
    }
    return haveStock;
  }

}

class Shop {
  Shop({
      this.name, 
      this.items,});

  Shop.fromJson(dynamic json) {
    name = json['name']?.toString();
    items = json['items']?.toString();
  }
  String? name;
  String? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['items'] = items;
    return map;
  }

}

class Images {
  Images({
      this.id, 
      this.image,});

  Images.fromJson(dynamic json) {
    id = json['id'];
    image = json['image']?.toString();
  }
  num? id;
  String? image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['image'] = image;
    return map;
  }

}

class Attributes{
  List<String>? name;
  List<SingleAttribute>? attribute;

  Attributes({this.name, this.attribute});

  Attributes.fromJson(Map<String, dynamic> json) {
    name = [];
    attribute = [];
    json.forEach((key, value) {
      name?.add(key);
      attribute?.add(SingleAttribute.fromJson(value));
    });
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    for(int i=0;i<name!.length;i++){
      data[name![i]]=attribute![i].toJson();
    }
    return data;
  }
}


class SingleAttribute {
  List<String>? values;
  List<String>? prices;
  List<bool>? selected;
  int? detailsStatus;

  SingleAttribute({this.values, this.prices,this.selected, this.detailsStatus});

  SingleAttribute.fromJson(Map<String, dynamic> json) {
    selected=[];
    values = json['values'].cast<String>();
    prices=[];
    if(json['prices']!=null){
      json['prices'].forEach((v) {
        prices?.add(v.toString());
      });
    }
    if(!json.containsKey('selected')) {
      for (var element in prices!) {
        selected?.add(false);
      }
      selected![0] = true;
    }else{
      selected = json['selected'].cast<bool>();
    }
    detailsStatus = json['details_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['values'] = values;
    data['prices'] = prices;
    data['details_status'] = detailsStatus;
    data['selected'] = selected;
    return data;
  }
}

class Reviews {
  int? id;
  String? userImage;
  String? userId;
  String? name;
  String? review;
  String? rating;
  String? reviewDate;

  Reviews(
      {this.id,
        this.userImage,
        this.userId,
        this.name,
        this.review,
        this.rating,
        this.reviewDate});

  Reviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userImage = json['user_image']?.toString();
    userId = json['user_id']?.toString();
    name = json['name']?.toString();
    review = json['review']?.toString();
    rating = json['rating']?.toString();
    reviewDate = json['review_date']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['user_image'] = userImage;
    data['user_id'] = userId;
    data['name'] = name;
    data['review'] = review;
    data['rating'] = rating;
    data['review_date'] = reviewDate;
    return data;
  }
}

class Comments {
  int? id;
  String? userImage;
  String? userId;
  String? name;
  String? comment;
  List<Replies>? replies;
  bool? replyEnable;
  bool? editEnable;
  bool? loading;
  String? createdAt;
  String? updatedAt;
  TextEditingController? textEditingController;
  TextEditingController? replyTextEditingController;
  GlobalKey<AppExpansionTileState> expansionController = GlobalKey();

  Comments(
      {this.id,
        this.userImage,
        this.userId,
        this.name,
        this.comment,
        this.replyEnable,
        this.editEnable,
        this.loading,
        this.replies,
        this.createdAt,
        this.updatedAt,
        this.textEditingController
      });

  Comments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userImage = json['user_image']?.toString();
    userId = json['user_id'].toString();
    name = json['name']?.toString();
    comment = json['comment']?.toString();
    replyEnable = false;
    editEnable = false;
    loading = false;
    textEditingController = TextEditingController(text: comment);
    replyTextEditingController = TextEditingController();
    replies = [];
    if (json['replies'] != null) {
      json['replies'].forEach((v) {
        replies?.add(Replies.fromJson(v));
      });
    }
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['user_image'] = userImage;
    data['user_id'] = userId;
    data['name'] = name;
    data['comment'] = comment;
    if (replies != null) {
      data['replies'] = replies?.map((v) => v.toJson()).toList();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Replies {
  int? id;
  String? userImage;
  String? userId;
  String? name;
  String? comment;
  bool? editEnable;
  bool? loading;
  TextEditingController? textEditingController;
  String? createdAt;
  String? updatedAt;

  Replies(
      {this.id,
        this.userImage,
        this.userId,
        this.name,
        this.editEnable,
        this.loading,
        this.comment,
        this.createdAt,
        this.updatedAt,
        this.textEditingController
      });

  Replies.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userImage = json['user_image']?.toString();
    userId = json['user_id'].toString();
    editEnable = false;
    loading = false;
    name = json['name']?.toString();
    comment = json['comment']?.toString();
    textEditingController = TextEditingController(text: comment);
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['user_image'] = userImage;
    data['user_id'] = userId;
    data['name'] = name;
    data['comment'] = comment;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class SizeData extends Equatable {
  SizeData({
    this.name,
    this.quantities,
    this.selectedIndex,
    this.prices,});

  SizeData.fromJson(dynamic json) {
    name = json['name'];
    quantities = json['quantities'] != null ? json['quantities'].cast<String>() : [];
    prices = json['prices'] != null ? json['prices'].cast<String>() : [];
    selectedIndex = json['selectedIndex'] ?? 0;
  }
  String? name;
  int? selectedIndex;
  List<String>? quantities;
  List<String>? prices;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['quantities'] = quantities;
    map['prices'] = prices;
    map['selectedIndex'] = selectedIndex ?? 0;
    return map;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [name,selectedIndex];

  @override
  bool get stringify => true;

}
