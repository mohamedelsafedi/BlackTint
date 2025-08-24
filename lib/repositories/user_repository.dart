import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/user_dashboard.dart';
import 'package:king_commerce/utils/url.dart';

class UserRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getUser({required Function(Auth) onSuccess,required Function(Map<String,dynamic>) onError,bool enableShowError = true}) async {
    await apiClient.Request(
        url: URL.user,
        enableShowError: enableShowError,
        onSuccess: (Map<String,dynamic> data) {
          User user = User.fromJson(data['data']);
          Auth? auth = Auth.getAuth();
          auth!.data!.user = user;
          instance.registerSingleton<Auth>(auth);
          onSuccess(auth);
        },
        onError: (Map<String,dynamic> data) {
          onError(data);
        }
    );
  }

  Future getUserDashboard({required Function(UserDashboard) onSuccess,required Function(Map<String,dynamic>) onError,bool enableShowError = true}) async {
    await apiClient.Request(
        url: URL.userDashboard,
        enableShowError: enableShowError,
        onSuccess: (Map<String,dynamic> data) {
          UserDashboard user = UserDashboard.fromJson(data);
          onSuccess(user);
        },
        onError: (Map<String,dynamic> data) {
          onError(data);
        }
    );
  }



  Future changePassword({required Map<String,String> body, required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.changePassword,
      method: Method.POST,
      body: body,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(data);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }



  Future updateProfile({required Map<String,String> body, required Function(Auth) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.updateProfile,
        method: Method.POST,
        body: body,
        onSuccess: (Map<String,dynamic> data) {
          User user = User.fromJson(data['data']);
          Auth? auth = Auth.getAuth();
          auth!.data!.user = user;
          instance.registerSingleton<Auth>(auth);
          onSuccess(auth);
        },
        onError: (Map<String,dynamic> data) {
          onError(data);
        }
    );
  }

  Future deleteAccount({
  required Function(dynamic) onSuccess,
  required Function(Map<String,dynamic>) onError,
}) async {
  await apiClient.Request(
    url: URL.deleteAccount,   // 👈 لازم تضيفه في ملف URL.dart
    method: Method.DELETE,    // أو POST لو الـ API بتاعك بيستخدم POST
    onSuccess: (Map<String,dynamic> data) {
      onSuccess(data);
    },
    onError: (Map<String,dynamic> data) {
      onError(data);
    },
  );
}
}