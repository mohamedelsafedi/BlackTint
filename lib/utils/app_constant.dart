import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:phone_form_field/phone_form_field.dart';
class AppConstant{
  static String AppName='eCommerceKing';
  static String font_Poppins="Poppins";
  static String font_Gallient="Gallient";
  static String Share_Auth='auth';
  static String Share_Language='language';
  static String Share_Credential='credentials';
  static String Error='error';
  static String Unauthenticated='Unauthenticated.';
  static String Android='android';
  static String iOS='ios';
  static String Default_Language='fr';
  static String Default_Currency='\$';
  static Size defaultScreenSize = const Size(375, 720);
  static int AnimationDelay=375;
  static DateFormat defaultDateFormat=DateFormat("yyyy-MM-dd");
  static const PhoneNumber defaultPhoneNumber = PhoneNumber(isoCode: IsoCode.BD,nsn: '');
  static const String defaultCountry = 'Bangladesh';

  static const String status = 'status';
  static const String highlight = 'highlight';

  static const String page='page';
  static const String email='email';
  static const String password='password';

  static const fullname='fullname';
  static const phone='phone';
  static const address='address';

  static const id = 'id';
  static const New = 'New';

  static const user_id='user_id';
  static const product_id='product_id';
  static const rating='rating';
  static const comment='comment';
  static const category='category';
  static const subcategory='subcategory';
  static const childcategory='childcategory';

  static const total = 'total';
  static const item_discount = 'item_discount';
  static const name = 'name';
  static const fax = 'fax';
  static const zip = 'zip';
  static const city = 'city';
  static const country = 'country';
  static const current_password = 'current_password';
  static const new_password = 'new_password';
  static const confirm_password = 'confirm_password';
  static const renew_password = 'renew_password';
  static const reset_token = 'reset_token';
  static const message = 'message';
  static const subject = 'subject';

  static const error='error';

  static const data='data';
  static const search='search';

  static const url = 'url';
  static const redirect_url = 'redirect_url';

  static const comment_id='comment_id';
  static const reply='reply';

  static const Completed='Completed';
  static const currency_code='currency_code';
  static const amount='amount';
  static const type='type';
  static const sent_user='sent_user';
  static const conversation_id='conversation_id';
  static const order_number='order_number';
  static const Ticket = 'Ticket';
  static const Dispute = 'Dispute';

  static const Pending ='Pending';
  static const Success ='Success';
  static const methods ='methods';
  static const reward_point ='reward_point';

  static var price= 'price';

  static var state_id='state_id';

  static var city_id= 'city_id';
}