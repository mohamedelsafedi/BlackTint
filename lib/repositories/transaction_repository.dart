import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/transactions/data/transactions.dart';
import 'package:king_commerce/utils/url.dart';

class TransactionRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getTransactions({required Function(Transactions) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.transactions,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Transactions.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }
}