import 'package:king_commerce/Widgets/show_message.dart';
import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/favourite/data/favourite_products.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/url.dart';

class FavouriteRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getProducts({required Function(FavouriteProducts) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.favouriteProducts,
      enableShowError: false,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(FavouriteProducts.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future addProduct({required String productID,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.addToFavourite,
      body: {
        AppConstant.product_id : productID
      },
      method: Method.POST,
      onSuccess: (Map<String,dynamic> data) {
        SuccessMessage(message: data[AppConstant.data][AppConstant.message]);
        onSuccess(data);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future removeProduct({required String productID,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.removeFavourite + productID,
      onSuccess: (Map<String,dynamic> data) {
        SuccessMessage(message: data[AppConstant.data][AppConstant.message]);
        onSuccess(data);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

}