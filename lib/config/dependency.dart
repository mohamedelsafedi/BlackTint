import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:king_commerce/config/dependency.config.dart';

//flutter pub run build_runner build --delete-conflicting-outputs
final instance = GetIt.instance;

@injectableInit
void configureInjection({required String env}) {
  GetIt.I.allowReassignment = true;
  // $initGetIt(instance, environment: env);
}

