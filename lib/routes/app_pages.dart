import 'package:flutter/material.dart';
import 'package:king_commerce/module/all_products/all_products_view.dart';
import 'package:king_commerce/module/blog_details/blog_details_view.dart';
import 'package:king_commerce/module/blogs/view/blogs_view.dart';
import 'package:king_commerce/module/change_password/change_password_view.dart';
import 'package:king_commerce/module/checkout/view/checkout_view.dart';
import 'package:king_commerce/module/contact_us/contact_us_view.dart';
import 'package:king_commerce/module/deposits/view/deposits_view.dart';
import 'package:king_commerce/module/disputes/view/disputes_view.dart';
import 'package:king_commerce/module/faq/view/faq_view.dart';
import 'package:king_commerce/module/favourite/view/favourite_view.dart';
import 'package:king_commerce/module/main_page/main_page_view.dart';
import 'package:king_commerce/module/message_details/view/message_details_view.dart';
import 'package:king_commerce/module/messages/view/messages_view.dart';
import 'package:king_commerce/module/my_profile/my_profile_view.dart';
import 'package:king_commerce/module/order_details/view/order_details_view.dart';
import 'package:king_commerce/module/order_tracking/view/order_tracking_view.dart';
import 'package:king_commerce/module/orders/view/orders_view.dart';
import 'package:king_commerce/module/payment_page/payment_page_view.dart';
import 'package:king_commerce/module/product_details/others_screen/write_review.dart';
import 'package:king_commerce/module/product_details/view/product_details_view.dart';
import 'package:king_commerce/module/reset_password/view/reset_password_view.dart';
import 'package:king_commerce/module/reward/convert_point/view/change_point_view.dart';
import 'package:king_commerce/module/reward/reward_list/view/reward_view.dart';
import 'package:king_commerce/module/search_products/search_products_view.dart';
import 'package:king_commerce/module/settings/settings_view.dart';
import 'package:king_commerce/module/sign_in/view/sign_in_view.dart';
import 'package:king_commerce/module/sign_up/view/sign_up_view.dart';
import 'package:king_commerce/module/splash/splash_view.dart';
import 'package:king_commerce/module/support_pages/view/support_view.dart';
import 'package:king_commerce/module/ticket_details/view/ticket_details_view.dart';
import 'package:king_commerce/module/transactions/view/transactions_view.dart';
import 'package:king_commerce/module/withdraw/add_withdraw/view/add_withdraw_view.dart';
import 'package:king_commerce/module/withdraw/withdraw_list/view/withdraw_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static Map<String, WidgetBuilder> routes = {
    INITIAL : (context) => SplashPage(),
    Routes.MAIN_PAGE : (context) => MainPage(),
    Routes.BLOG_DETAILS : (context) => BlogDetailsPage(),
    Routes.ALL_PRODUCTS : (context) => AllProductsPage(),
    Routes.SEARCH_PRODUCTS : (context) => SearchProductsPage(),
    Routes.SIGN_IN : (context) => SignInPage(),
    Routes.SIGN_UP : (context) => SignUpPage(),
    Routes.PRODUCT_DETAILS : (context) => Product_detailsPage(),
    Routes.PRODUCT_REVIEW : (context) => WriteProductReview(),
    Routes.EDIT_PROFILE : (context) => MyProfilePage(),
    Routes.CHANGE_PASSWORD : (context) => ChangePasswordPage(),
    Routes.RESET_PASSWORD : (context) => ResetPasswordPage(),
    Routes.FAVOURITE_PRODUCT : (context) => FavouritePage(),
    Routes.ORDERS : (context) => OrdersPage(),
    Routes.ORDER_DETAILS : (context) => OrderDetailsPage(),
    Routes.DEPOSITS : (context) => DepositsPage(),
    Routes.TRANSACTIONS : (context) => TransactionsPage(),
    Routes.REWARD : (context) => RewardPage(),
    Routes.DISPUTES : (context) => DisputesPage(),
    Routes.MESSAGE : (context) => MessagesPage(),
    Routes.ORDER_TRACKING : (context) => OrderTrackingPage(),
    Routes.ADD_WITHDRAW : (context) => AddWithdrawPage(),
    Routes.WITHDRAW : (context) => WithdrawPage(),
    Routes.PAYMENT_PAGE : (context) => PaymentPagePage(),
    Routes.MESSAGE_DETAILS : (context) => MessageDetailsPage(),
    Routes.TICKET_DETAILS : (context) => TicketDetailsPage(),
    Routes.SETTINGS : (context) => SettingsPage(),
    Routes.FAQ : (context) => FaqPage(),
    Routes.BLOGS : (context) => BlogsPage(),
    Routes.SUPPORT_PAGES : (context) => SupportPage(),
    Routes.CONTACT_US : (context) => ContactUsPage(),
    Routes.CHECKOUT : (context) => CheckoutPage(),
    Routes.CONVERT_POINT : (context) => ChangePointPage(),
  };
}
