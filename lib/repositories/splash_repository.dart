import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/app_settings.dart';
import 'package:king_commerce/data/currencies.dart';
import 'package:king_commerce/data/page_settings.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/url.dart';

import '../data/countries.dart';

class SplashRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getAppSettings({required Function(AppSettings) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.settings,
      withAuth: false,
      enableShowError: false,
      onSuccess: (Map<String,dynamic> data) {
        AppSettings settings = AppSettings.fromJson(data);
        instance.registerSingleton<AppSettings>(settings);
        AppColor.Primary = settings.data!.colors!.toColor;
        onSuccess(settings);
      },
      onError: onError
    );
  }

  Future getPageSettings({required Function(PageSettings) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.pageSettings,
      withAuth: false,
      enableShowError: false,
      onSuccess: (Map<String,dynamic> data) {
        PageSettings settings = PageSettings.fromJson(data);
        instance.registerSingleton<PageSettings>(settings);
        onSuccess(settings);
      },
      onError: onError
    );
  }

  Future getAppCurrencies({required Function(Currencies) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.currencies,
      withAuth: false,
      enableShowError: false,
      onSuccess: (Map<String,dynamic> data) {
        Currencies currencies = Currencies.fromJson(data);
        instance.registerSingleton<Currencies>(currencies);
        for(int i=0; i<currencies.data!.length; i++){
          if(currencies.data![i].isDefault=='1'){
            instance.registerSingleton<CurrencyData>(currencies.data![i]);
            break;
          }
        }
        onSuccess(currencies);
      },
      onError: onError
    );
  }

  Future getCountries({required Function(Countries) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.countries,
        withAuth: false,
        onSuccess: (Map<String,dynamic> data) {
          Countries countries = Countries.fromJson(data);
          instance.registerSingleton<Countries>(countries);
          onSuccess(countries);
        },
        onError: onError
    );
  }
}