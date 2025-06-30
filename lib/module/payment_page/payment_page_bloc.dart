import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../Widgets/default_dialog.dart';
import '../../app_helper/enums.dart';
import '../../theme/app_color.dart';
import '../cart/bloc/cart_bloc.dart';
import '../cart/bloc/cart_event.dart' as CartEvent;
import 'payment_page_event.dart';
import 'payment_page_state.dart';

class PaymentPageBloc extends Bloc<PaymentPageEvent, PaymentPageState> {
  dynamic arguments;

  late WebViewController controller;

  PaymentPageBloc() : super(PaymentPageState().init()) {
    on<InitEvent>(_init);
    on<PageLoadEvent>(_loadPage);
  }

  void _init(InitEvent event, Emitter<PaymentPageState> emit) async {
    arguments = settings(event.context).arguments;

    final String? url = arguments?[AppConstant.url];
    final String token = state.auth?.data?.token ?? '';

    if (url == null || url.isEmpty) {
      debugPrint("❌ PaymentPageBloc: redirect_url is null or empty.");
      return;
    }

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel('Print',
          onMessageReceived: (JavaScriptMessage message) {
        Map<String, dynamic> data = jsonDecode(message.message);
        showSuccessDialog(data);
      })
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            add(PageLoadEvent(PageState.Loading));
          },
          onPageFinished: (String url) {
            add(PageLoadEvent(PageState.Success));
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $token'},
      );

    emit(state.clone(webUrl: url));
  }

  FutureOr<void> _loadPage(
      PageLoadEvent event, Emitter<PaymentPageState> emit) {
    emit(state.clone(pageState: event.pageState));
  }

  void showSuccessDialog(Map<String, dynamic> data) async {
    if (data['status'])
      appContext.read<CartBloc>().add(CartEvent.ClearAllEvent());
    await showDialog(
        context: appContext,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return DefaultDialog(
            barrierDismissible: false,
            title:
                data['status'] ? appLanguage().success : appLanguage().failed,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  data['data'],
                  style: appTheme().textTheme.bodyLarge,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      child: Text(
                        appLanguage().ok,
                        style: appTheme()
                            .textTheme
                            .headlineSmall!
                            .copyWith(color: AppColor.Green),
                      ),
                      onPressed: () {
                        backPage();
                        if (data['status']) {
                          backPage(true);
                        }
                      },
                    ),
                  ],
                )
              ],
            ),
          );
        });
  }
}
