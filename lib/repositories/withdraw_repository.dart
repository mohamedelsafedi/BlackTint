import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/withdraw/add_withdraw/data/gateways.dart';
import 'package:king_commerce/utils/url.dart';

import '../module/withdraw/withdraw_list/data/withdraw.dart';

class WithdrawRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getWithdraws({required Function(Withdraw) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.withdraws,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Withdraw.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getPaymentGateways({required Function(Gateways) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.paymentGateways,
      onSuccess: (data){
        onSuccess(Gateways.fromJson(data));
      },
      onError: onError
    );
  }

  Future submitWithdraw({required Map<String, String> body, required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.submitWithdraw,
      method: Method.POST,
      body: body,
      onSuccess: onSuccess,
      onError: onError
    );
  }
}