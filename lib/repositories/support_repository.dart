import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/blogs.dart';
import 'package:king_commerce/module/faq/data/faq.dart';
import 'package:king_commerce/module/support_pages/data/support_pages.dart';
import 'package:king_commerce/utils/url.dart';

class SupportRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getFaqs({required Function(Faq) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.faq,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Faq faq = Faq.fromJson(data);
        onSuccess(faq);
      },
      onError: onError
    );
  }

  Future getBlogs({required Function(Blogs) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.blogs,
        withAuth: false,
        onSuccess: (Map<String,dynamic> data) {
          Blogs blogs = Blogs.fromJson(data);
          onSuccess(blogs);
        },
        onError: onError
    );
  }

  Future getPages({required Function(SupportPages) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.supportPages,
        withAuth: false,
        onSuccess: (Map<String,dynamic> data) {
          SupportPages pages = SupportPages.fromJson(data);
          instance.registerSingleton<SupportPages>(pages);
          onSuccess(pages);
        },
        onError: onError
    );
  }

  Future contactUs({required Map<String,String> body,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.contactUs,
        withAuth: false,
        method: Method.POST,
        body: body,
        onSuccess: onSuccess,
        onError: onError
    );
  }

}