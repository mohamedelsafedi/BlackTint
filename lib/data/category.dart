class Category {
  Category({
      this.status, 
      this.data, 
      this.error,});

  Category.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(CategoryData.fromJson(v));
      });
    }
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  List<CategoryData>? data;
  List<dynamic>? error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class CategoryData {
  CategoryData({
      this.id, 
      this.name, 
      this.icon, 
      this.image, 
      this.count, 
      this.subcategories, 
      this.attributes, 
      this.createdAt, 
      this.updatedAt,});

  CategoryData.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    icon = json['icon'];
    image = json['image'];
    count = json['count'];
    subcategories = json['subcategories'];
    attributes = json['attributes'];
    if(json['subcategory']!=null){
      subcategory = [];
      json['subcategory'].forEach((v) {
        subcategory?.add(Subcategory.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? name;
  String? icon;
  String? image;
  String? count;
  String? subcategories;
  String? attributes;
  List<Subcategory>? subcategory;
  dynamic createdAt;
  dynamic updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['icon'] = icon;
    map['image'] = image;
    map['count'] = count;
    map['subcategories'] = subcategories;
    map['attributes'] = attributes;
    if (subcategory != null) {
      map['subcategory'] = subcategory?.map((v) => v.toJson()).toList();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

class Subcategory {
  Subcategory({
    this.id,
    this.categoryId,
    this.name,
    this.childCategories,
    this.attributes,
    this.createdAt,
    this.updatedAt,});

  Subcategory.fromJson(dynamic json) {
    id = json['id'];
    categoryId = json['category_id'];
    name = json['name'];
    childCategories = json['child_categories'];
    attributes = json['attributes'];
    if(json['child_category']!=null){
      childCategory = [];
      json['child_category'].forEach((v) {
        childCategory?.add(ChildCategory.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? categoryId;
  String? name;
  String? childCategories;
  String? attributes;
  List<ChildCategory>? childCategory;
  dynamic createdAt;
  dynamic updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['category_id'] = categoryId;
    map['name'] = name;
    map['child_categories'] = childCategories;
    map['attributes'] = attributes;
    if (childCategory != null) {
      map['child_category'] = childCategory?.map((v) => v.toJson()).toList();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

class ChildCategory {
  ChildCategory({
    this.id,
    this.subcategoryId,
    this.name,
    this.attributes,
    this.createdAt,
    this.updatedAt,});

  ChildCategory.fromJson(dynamic json) {
    id = json['id'];
    subcategoryId = json['subcategory_id'];
    name = json['name'];
    attributes = json['attributes'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? subcategoryId;
  String? name;
  String? attributes;
  dynamic createdAt;
  dynamic updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['subcategory_id'] = subcategoryId;
    map['name'] = name;
    map['attributes'] = attributes;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}