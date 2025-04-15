import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/module/product_details/data/submit_review.dart';
import 'package:king_commerce/module/search_products/data/search_products.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/url.dart';

class ProductRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getAllProducts({String? url,required Function(Products) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: url ?? URL.allProducts(),
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Products products = Products.fromJson(data);
        onSuccess(products);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getSearchProducts({String? url,required Function(SearchProducts) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: url ?? URL.searchProducts,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        SearchProducts products = SearchProducts.fromJson(data);
        onSuccess(products);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getProductDetails({required String id,required Function(ProductDetails) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productDetails(id),
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        ProductDetails product = ProductDetails.fromJson(data);
        onSuccess(product);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future submitProductReview({required Map<String,String> body,required Function(SubmitReview) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productReviewStore,
      body: body,
      method: Method.POST,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(SubmitReview.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future submitNewComment({required Map<String,String> body,required Function(Comments) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productCommentStore,
      body: body,
      method: Method.POST,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Comments.fromJson(data[AppConstant.data]));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future updateComment({required Map<String,String> body,required Function(Comments) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productCommentUpdate,
      body: body,
      method: Method.POST,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Comments.fromJson(data[AppConstant.data]));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future deleteComment({required int commentId,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productCommentDelete(commentId),
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(data);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future submitCommentReply({required Map<String,String> body,required Function(Replies) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productCommentReplyStore,
      body: body,
      method: Method.POST,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Replies.fromJson(data[AppConstant.data]));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future updateCommentReply({required Map<String,String> body,required Function(Replies) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.productCommentReplyUpdate,
      body: body,
      method: Method.POST,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Replies.fromJson(data[AppConstant.data]));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future deleteCommentReply({required int replyId,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.productCommentReplyDelete(replyId),
        onSuccess: (Map<String,dynamic> data) {
          onSuccess(data);
        },
        onError: (Map<String,dynamic> data) {
          onError(data);
        }
    );
  }
}