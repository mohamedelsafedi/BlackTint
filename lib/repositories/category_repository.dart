import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/data/category.dart';
import 'package:king_commerce/utils/url.dart';

class CategoryRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getCategory({required Function(Category) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: "${URL.category}?type=featured",
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Category category = Category.fromJson(data);
        onSuccess(category);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getSubCategory({required String url,required Function(List<Subcategory>) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: url,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        List<Subcategory> subCat = [];
        if(data.containsKey('data')){
          data['data'].forEach((v) {
            subCat.add(Subcategory.fromJson(v));
          });
        }
        onSuccess(subCat);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getChildCategory({required String url,required Function(List<ChildCategory>) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: url,
        withAuth: false,
        onSuccess: (Map<String,dynamic> data) {
          List<ChildCategory> subCat = [];
          if(data.containsKey('data')){
            data['data'].forEach((v) {
              subCat.add(ChildCategory.fromJson(v));
            });
          }
          onSuccess(subCat);
        },
        onError: (Map<String,dynamic> data) {
          onError(data);
        }
    );
  }
}