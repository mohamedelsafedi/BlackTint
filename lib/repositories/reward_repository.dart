import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/reward/reward_list/data/rewards.dart';
import 'package:king_commerce/utils/url.dart';

class RewardRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getRewards({required Function(Rewards) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.rewards,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Rewards.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future convertPoint({required Map<String,String> body,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.convertPoint,
      method: Method.POST,
      body: body,
      onSuccess: onSuccess,
      onError: onError
    );
  }

}