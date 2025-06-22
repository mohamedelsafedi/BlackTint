import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:king_commerce/Widgets/list_scroll_behavior.dart';
import 'package:king_commerce/app_helper/app_bloc_observer.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/controllers/app_controller/bloc/app_controller_bloc.dart';
import 'package:king_commerce/controllers/app_controller/bloc/app_controller_state.dart';
import 'package:king_commerce/controllers/share_helper.dart';
import 'package:king_commerce/module/cart/bloc/cart_bloc.dart';
import 'package:king_commerce/module/cart/bloc/cart_event.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_theme.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey();

BuildContext get appContext => navigatorKey.currentContext!;

AppLocalizations appLanguage([BuildContext? context]) =>
    AppLocalizations.of(context ?? appContext)!;

ThemeData appTheme([BuildContext? context]) => Theme.of(context ?? appContext);

Size appSize([BuildContext? context]) =>
    MediaQuery.of(context ?? appContext).size;

Future goToPage(String routeName, {dynamic arguments}) async =>
    await navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);

Future goAndReplacePage(String routeName, {dynamic arguments}) async =>
    await navigatorKey.currentState!
        .pushReplacementNamed(routeName, arguments: arguments);

Future goAndRemoveAllPages(String routeName, {dynamic arguments}) async =>
    await navigatorKey.currentState!.pushNamedAndRemoveUntil(
        routeName, (Route<dynamic> route) => false,
        arguments: arguments);

void backPage([dynamic result]) => navigatorKey.currentState!.pop(result);

RouteSettings settings(BuildContext context) =>
    ModalRoute.of(context)!.settings;

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      // ..maxConnectionsPerHost = 2
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

Future<void> requestNotificationPermission() async {
  // final messaging = FirebaseMessaging.instance;

  // // iOS فقط
  // await messaging.requestPermission(
  //   alert: true,
  //   badge: true,
  //   sound: true,
  // );

  // Android 13+ فقط
  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }

  // // طباعة التوكن (اختياري)
  // final token = await messaging.getToken();
  // print('FCM Token: $token');
}
// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

Future<void> setupFirebaseNotifications() async {
  // await Firebase.initializeApp();

  // FirebaseMessaging messaging = FirebaseMessaging.instance;

  // // طلب الإذن من المستخدم
  // NotificationSettings settings = await messaging.requestPermission(
  //   alert: true,
  //   announcement: false,
  //   badge: true,
  //   carPlay: false,
  //   criticalAlert: false,
  //   provisional: false,
  //   sound: true,
  // );

  // print('User granted permission: ${settings.authorizationStatus}');

  // إعداد قناة التنبيهات
  // const AndroidNotificationChannel channel = AndroidNotificationChannel(
  //   'high_importance_channel',
  //   'High Importance Notifications',
  //   description: 'This channel is used for important notifications.',
  //   importance: Importance.high,
  // );

  // await flutterLocalNotificationsPlugin
  //     .resolvePlatformSpecificImplementation<
  //         AndroidFlutterLocalNotificationsPlugin>()
  //     ?.createNotificationChannel(channel);

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

void main() async {
  runZonedGuarded<Future<void>>(() async {
    HttpOverrides.global = MyHttpOverrides();
    WidgetsFlutterBinding.ensureInitialized();
    await ShareHelper.init();
    await ScreenUtil.ensureScreenSize();
    await GetStorage.init();
    configureInjection(env: Environment.dev);

    // Request notification permission
    await requestNotificationPermission();
    Bloc.observer = AppBlocObserver();

    runApp(const MyApp());
  }, (error, stack) {
    log(error.runtimeType.toString());
    log(error.toString(), stackTrace: stack);
  });
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AppControllerBloc()),
          BlocProvider(create: (_) => MyAccountBloc()),
          BlocProvider(create: (_) => Product_detailsBloc()),
          BlocProvider(create: (_) => CartBloc()..add(InitEvent())),
          BlocProvider(create: (_) => FavouriteBloc()),
        ],
        child: BlocBuilder<AppControllerBloc, AppControllerState>(
          builder: (context, state) {
            return ScreenUtilInit(
              designSize: AppConstant.defaultScreenSize,
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (context, child) {
                return MaterialApp(
                  navigatorKey: navigatorKey,
                  builder: (context, child) {
                    return ScrollConfiguration(
                      behavior: ListScrollBehavior(),
                      child: child!,
                    );
                  },
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme(),
                  routes: AppPages.routes,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: state.supportedLocales,
                  localeListResolutionCallback: state.localeResolutionCallBack,
                  locale: Locale('ar'),
                  title: AppConstant.AppName,
                  initialRoute: AppPages.INITIAL,
                );
              },
            );
          },
        ));
  }
}

bool isBangla([BuildContext? context]) =>
    (context ?? appContext)
        .read<AppControllerBloc>()
        .state
        .locale
        .languageCode
        .toLowerCase() ==
    'bn';
void dPrint(var data) {
  if (kDebugMode) {
    print(data);
  }
}
