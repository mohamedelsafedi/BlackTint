import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';

class OrderDetails {
  OrderDetails({
      this.status, 
      this.data, 
      this.error,});

  OrderDetails.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? OrderData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  OrderData? data;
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

class OrderData {
  OrderData({
      this.id, 
      this.number, 
      this.total, 
      this.status, 
      this.paymentStatus,
      this.method,
      this.paymentUrl,
      this.shippingName,
      this.shippingEmail, 
      this.shippingPhone, 
      this.shippingAddress, 
      this.shippingZip, 
      this.shippingCity, 
      this.shippingCountry, 
      this.customerName, 
      this.customerEmail, 
      this.customerPhone, 
      this.customerAddress, 
      this.customerZip, 
      this.customerCity, 
      this.customerCountry, 
      this.shipping, 
      this.paidAmount, 
      this.paymentMethod, 
      this.shippingCost, 
      this.packingCost, 
      this.chargeId, 
      this.transactionId, 
      this.orderedProducts, 
      this.createdAt, 
      this.updatedAt,});

  OrderData.fromJson(dynamic json) {
    id = json['id'];
    number = json['number'];
    total = json['total'];
    status = json['status'];
    paymentStatus = json['payment_status'];
    method = json['method'];
    paymentUrl = json['payment_url'];
    shippingName = json['shipping_name'];
    shippingEmail = json['shipping_email'];
    shippingPhone = json['shipping_phone'];
    shippingAddress = json['shipping_address'];
    shippingZip = json['shipping_zip'];
    shippingCity = json['shipping_city'];
    shippingCountry = json['shipping_country'];
    customerName = json['customer_name'];
    customerEmail = json['customer_email'];
    customerPhone = json['customer_phone'];
    customerAddress = json['customer_address'];
    customerZip = json['customer_zip'];
    customerCity = json['customer_city'];
    customerCountry = json['customer_country'];
    shipping = json['shipping'];
    paidAmount = json['paid_amount'];
    paymentMethod = json['payment_method'];
    shippingCost = json['shipping_cost'];
    packingCost = json['packing_cost'];
    chargeId = json['charge_id'];
    transactionId = json['transaction_id'];
    orderedProducts = [];
    if(json['ordered_products']!=null){
      try {
        Map<String,dynamic> products = json['ordered_products'] as Map<String,dynamic>;
        products.forEach((key, value) {
          orderedProducts!.add(OrderedProducts.fromJson(value['item']));
        });
      } catch(e) {
        (json['ordered_products'] as Map<String, dynamic>).forEach((k,v) {
          orderedProducts!.add(OrderedProducts.fromJson(v['item']));
        });
      }
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? number;
  String? total;
  String? status;
  String? paymentStatus;
  String? method;
  String? paymentUrl;
  String? shippingName;
  String? shippingEmail;
  String? shippingPhone;
  String? shippingAddress;
  String? shippingZip;
  String? shippingCity;
  String? shippingCountry;
  String? customerName;
  String? customerEmail;
  String? customerPhone;
  String? customerAddress;
  String? customerZip;
  String? customerCity;
  String? customerCountry;
  String? shipping;
  String? paidAmount;
  String? paymentMethod;
  String? shippingCost;
  String? packingCost;
  dynamic chargeId;
  dynamic transactionId;
  List<OrderedProducts>? orderedProducts;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['number'] = number;
    map['total'] = total;
    map['status'] = status;
    map['payment_status'] = paymentStatus;
    map['method'] = method;
    map['payment_url'] = paymentUrl;
    map['shipping_name'] = shippingName;
    map['shipping_email'] = shippingEmail;
    map['shipping_phone'] = shippingPhone;
    map['shipping_address'] = shippingAddress;
    map['shipping_zip'] = shippingZip;
    map['shipping_city'] = shippingCity;
    map['shipping_country'] = shippingCountry;
    map['customer_name'] = customerName;
    map['customer_email'] = customerEmail;
    map['customer_phone'] = customerPhone;
    map['customer_address'] = customerAddress;
    map['customer_zip'] = customerZip;
    map['customer_city'] = customerCity;
    map['customer_country'] = customerCountry;
    map['shipping'] = shipping;
    map['paid_amount'] = paidAmount;
    map['payment_method'] = paymentMethod;
    map['shipping_cost'] = shippingCost;
    map['packing_cost'] = packingCost;
    map['charge_id'] = chargeId;
    map['transaction_id'] = transactionId;

    if (orderedProducts != null) {
      map['ordered_products'] = orderedProducts?.map((e) => e.toJson()).toList();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

class OrderedProducts {
  OrderedProducts({
      this.qty, 
      this.sizeKey, 
      this.sizeQty, 
      this.sizePrice, 
      this.size, 
      this.color, 
      this.stock, 
      this.price, 
      this.item, 
      this.license, 
      this.dp, 
      this.keys, 
      this.values, 
      this.itemPrice, 
      this.discount, 
      this.affilateUser,});

  OrderedProducts.fromJson(Map json) {
    qty = json['qty'];
    sizeKey = json['size_key'].toString();
    sizeQty = json['size_qty'].toString();
    sizePrice = json['size_price'].toString();
    size = json['size'];
    color = json['color'];
    stock = json['stock'];
    price = json['price'];
    item = json['item'] != null ? Item.fromJson(json['item']) : null;
    license = json['license'];
    dp = json['dp'].toString();
    keys = json['keys'];
    values = json['values'];
    itemPrice = json['item_price'];
    discount = (json['discount'] ?? "0").toString().toInt;
    affilateUser = json['affilate_user'];
  }
  dynamic qty;
  dynamic sizeKey;
  String? sizeQty;
  String? sizePrice;
  String? size;
  String? color;
  num? stock;
  num? price;
  Item? item;
  String? license;
  String? dp;
  String? keys;
  String? values;
  num? itemPrice;
  num? discount;
  dynamic affilateUser;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['qty'] = qty;
    map['size_key'] = sizeKey;
    map['size_qty'] = sizeQty;
    map['size_price'] = sizePrice;
    map['size'] = size;
    map['color'] = color;
    map['stock'] = stock;
    map['price'] = price;
    if (item != null) {
      map['item'] = item?.toJson();
    }
    map['license'] = license;
    map['dp'] = dp;
    map['keys'] = keys;
    map['values'] = values;
    map['item_price'] = itemPrice;
    map['discount'] = discount;
    map['affilate_user'] = affilateUser;
    return map;
  }

}

class Item {
  Item({
      this.id, 
      this.userId, 
      this.slug, 
      this.name, 
      this.photo, 
      this.size, 
      this.sizeQty, 
      this.sizePrice, 
      this.color, 
      this.price, 
      this.stock, 
      this.type, 
      this.file, 
      this.link, 
      this.license, 
      this.licenseQty, 
      this.measure, 
      this.wholeSellQty, 
      this.wholeSellDiscount, 
      this.attributes, 
      this.sizeAll, 
      this.colorAll,});

  Item.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'].toString();
    slug = json['slug'];
    name = json['name'];
    photo = json['photo'];
    size = json['size'];
    sizeQty = json['size_qty'];
    sizePrice = json['size_price'];
    color = json['color'];
    price = json['price'];
    stock = json['stock'].toString();
    type = json['type'];
    file = json['file'];
    link = json['link'];
    license = json['license'];
    licenseQty = json['license_qty'];
    measure = json['measure'];
    wholeSellQty = json['whole_sell_qty'];
    wholeSellDiscount = json['whole_sell_discount'];
    attributes = json['attributes'];
    sizeAll = json['size_all'];
    colorAll = json['color_all'];
  }
  num? id;
  String? userId;
  String? slug;
  String? name;
  String? photo;
  dynamic size;
  dynamic sizeQty;
  dynamic sizePrice;
  dynamic color;
  num? price;
  String? stock;
  String? type;
  dynamic file;
  dynamic link;
  dynamic license;
  dynamic licenseQty;
  dynamic measure;
  dynamic wholeSellQty;
  dynamic wholeSellDiscount;
  String? attributes;
  dynamic sizeAll;
  String? colorAll;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['slug'] = slug;
    map['name'] = name;
    map['photo'] = photo;
    map['size'] = size;
    map['size_qty'] = sizeQty;
    map['size_price'] = sizePrice;
    map['color'] = color;
    map['price'] = price;
    map['stock'] = stock;
    map['type'] = type;
    map['file'] = file;
    map['link'] = link;
    map['license'] = license;
    map['license_qty'] = licenseQty;
    map['measure'] = measure;
    map['whole_sell_qty'] = wholeSellQty;
    map['whole_sell_discount'] = wholeSellDiscount;
    map['attributes'] = attributes;
    map['size_all'] = sizeAll;
    map['color_all'] = colorAll;
    return map;
  }

}