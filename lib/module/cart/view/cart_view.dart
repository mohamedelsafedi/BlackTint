import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_dropdown.dart';
import 'package:king_commerce/Widgets/divider_list.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/Widgets/rating_view.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/cart/data/shipping_methods.dart';
import 'package:king_commerce/module/product_details/view/required_login_view.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';

class CartPage extends StatefulWidget {
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage>{
  CartBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc,CartState>(builder: (context,state) => _buildPage(context,state));
  }

  Widget _buildPage(BuildContext context, CartState state) {
    bloc ??= BlocProvider.of<CartBloc>(context)..add(RefreshEvent());
    return Scaffold(
      body: Form(
        key: bloc!.formKey,
        child: state.groupWiseProduct!= null && state.groupWiseProduct!.isNotEmpty ?
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: state.groupWiseProduct!.length,
                  itemBuilder: (BuildContext context, int index) {
                    bool isAnyPhysicalProduct = state.groupWiseProduct![index].where((element) => element.type!.toLowerCase() == 'physical').toList().isNotEmpty;
                    return Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColor.Divider_Color),
                          borderRadius: BorderRadius.circular(2.r)
                      ),
                      margin: REdgeInsets.all(16).copyWith(
                        top: index == 0 ? 16 : 0
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            itemCount: state.groupWiseProduct![index].length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context, int idx) {
                              return ListAnimation(
                                index: idx,
                                child: singleCart(state.groupWiseProduct![index][idx],index, idx)
                              );
                            },
                          ),
                          if((state.settings?.data?.multipleShipping ?? '0') == '1' && state.methods != null && isAnyPhysicalProduct)
                            showShippingDetails(
                              state.methods!.data!.shipping![state.groupWiseProduct![index][0].userId!],
                              state.methods!.data!.packaging![state.groupWiseProduct![index][0].userId!],
                              state.groupWiseProduct![index][0].shop,
                              index
                            )
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                    color: AppColor.White,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 5.0,
                        offset: const Offset(2.0, 0),
                        color: AppColor.Shadow_Color,
                      ),
                    ]
                ),
                child: state.auth == null ? RequiredLoginView(message: appLanguage(context).to_checkout,) :
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if((state.settings?.data?.multipleShipping ?? '0') == '0' && state.allMethods != null && state.allProducts!.where((element) => element.type!.toLowerCase() == 'physical').toList().isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: DefaultDropDown<ShipData>(
                                    selectedItem: bloc!.state.selectedShipping![0],
                                    items: state.allMethods!.data!.shipping ?? [],
                                    itemAsString: (data)=> data.title ?? '',
                                    compareFn: (a,b)=> a.id == b.id,
                                    label: appLanguage(context).shipping,
                                    hint: appLanguage(context).shipping,
                                    onChanged: (data){
                                      bloc!.state.selectedShipping![0] = data;
                                      bloc!.emit(bloc!.state.clone());
                                    },
                                  ),
                                ),
                                8.horizontalSpace,
                                Expanded(
                                  child: DefaultDropDown<ShipData>(
                                    selectedItem: bloc!.state.selectedPackaging![0],
                                    items: state.allMethods!.data!.packaging ?? [],
                                    itemAsString: (data)=> data.title ?? '',
                                    compareFn: (a,b)=> a.id == b.id,
                                    label: appLanguage(context).packaging,
                                    hint: appLanguage(context).packaging,
                                    onChanged: (data){
                                      bloc!.state.selectedPackaging![0] = data;
                                      bloc!.emit(bloc!.state.clone());
                                    },
                                  ),
                                )
                              ],
                            ),
                            8.verticalSpace,
                          ],
                        ),
                      DefaultButton(
                        onTap: ()=> goToCheckOutPage(state),
                        child: Text(appLanguage(context).checkout,style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.White,fontSize: 18.spMin),)
                      ),
                    ],
                  )
              )
            ],
          ) : EmptyPage(
          message: appLanguage().cart_is_empty,
          image: Assets.emptyCart,
        ),
      ),
    );
  }

  Widget singleCart(ProductDetailsData product, int index, int idx) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: (){
          goToPage(Routes.PRODUCT_DETAILS,arguments: {
            AppConstant.id : product.id.toString()
          });
        },
        child: DividerList(
          child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 10.r),
              color: AppColor.Background,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Theme(
                      data: appTheme(context).copyWith(
                        iconTheme: IconThemeData(
                          opacity: product.attributes==null ? 0 : 1
                        )
                      ),
                      child: ExpansionTile(
                        childrenPadding: EdgeInsets.zero,
                        tilePadding: EdgeInsets.only(right: 10.r),
                        expandedAlignment: Alignment.centerLeft,
                        title: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CachedImage(
                              imageUrl: product.thumbnail ?? '',
                              height: 0.08.sh,
                            ),
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 5.r),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(product.title!,style: appTheme().textTheme.bodyLarge,maxLines: 1,overflow: TextOverflow.ellipsis,),
                                    5.verticalSpace,
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(bloc!.getProductCalculatedPrice(index,idx).price,style: appTheme().textTheme.headlineLarge,),
                                        10.verticalSpace,
                                        Row(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 5.r,vertical: 2.r),
                                              decoration: BoxDecoration(
                                                  color: AppColor.White,
                                                  border: Border.all(color: AppColor.Primary,width: 1)
                                              ),
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(bloc!.getSubtotalPrice(index, idx)[AppConstant.total].toString().price,style: appTheme().textTheme.bodyLarge,),
                                                  Visibility(
                                                      visible: bloc!.getSubtotalPrice(index,idx)[AppConstant.item_discount]!="0.0",
                                                      child: Text(' - ${bloc!.getSubtotalPrice(index,idx)[AppConstant.item_discount]}%',style: appTheme().textTheme.bodyLarge,)
                                                  )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    10.verticalSpace,
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Padding(
                                            padding: EdgeInsets.only(bottom: 3.r),
                                            child: RatingView(
                                              rating: product.rating!.toDouble,
                                              iconSize: 12.r,
                                              unratedColor: index.isOdd ? AppColor.White : null,
                                            ),
                                          ),
                                        ),
                                        if(product.sizeData!.isNotEmpty)
                                          Container(
                                            height: 20,
                                            width: 20,
                                            margin: EdgeInsets.symmetric(horizontal: 5.r),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                                color: AppColor.White,
                                                border: Border.all(color: AppColor.Primary ,width: 1)
                                            ),
                                            child: Text(product.sizeData![product.selectedSize!].name!,style: appTheme().textTheme.bodyMedium!.copyWith(fontWeight: Dimension.textMedium),),
                                          ),
                                        if(product.colors!.isNotEmpty)
                                          Container(
                                            height: 20,
                                            width: 20,
                                            margin: EdgeInsets.symmetric(horizontal: 5.r),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                                color: product.colors![product.selectedColor!].toColor,
                                                shape: BoxShape.circle
                                            ),
                                          )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        maintainState: true,
                        initiallyExpanded: true,
                        children: [
                          if(product.attributes!=null)
                            Container(
                              padding: EdgeInsets.all(5.r),
                              child: Wrap(
                                children: product.attributes!.attribute!.asMap().map((index,e) => MapEntry(
                                    index,
                                    RichText(
                                      text: TextSpan(
                                          style: appTheme().textTheme.bodyLarge,
                                          text: '${product.attributes!.name![index].replaceAll('_', ' ').toUpperCase()} : ',
                                          children: [
                                            TextSpan(
                                              style: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Primary,fontWeight: Dimension.textBold),
                                              text: product.attributes!.attribute![index].prices![product.attributes!.attribute![index].selected!.indexOf(true)].price,
                                            ),
                                            TextSpan(
                                                text: index!=(product.attributes!.attribute!.length-1) ? ' ,': ''
                                            )
                                          ]
                                      ),
                                    )
                                )).values.toList(),
                              ),
                            )
                        ],
                      ),
                    ),
                  ),
                  if(product.type!.toLowerCase() == 'physical')
                    Container(
                      width: 40.r,
                      height: 120.r,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: AppColor.Grey)
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: ()=>bloc!.add(UpdateCartEvent(index, idx, 1)),
                                child: SizedBox(
                                    width: 40.r,
                                    child: Icon(Icons.add,color: AppColor.Grey)
                                ),
                              ),
                            ),
                          ),
                          Divider(color: AppColor.Grey,height: 1,),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.r),
                            child: Text(product.count.toString(),style: appTheme().textTheme.bodyLarge,),
                          ),
                          Divider(color: AppColor.Grey,height: 1,),
                          Expanded(
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: ()=>bloc!.add(UpdateCartEvent(index, idx, -1)),
                                child: SizedBox(
                                  width: 40.r,
                                  child: Icon(Icons.remove,color: AppColor.Grey)
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    InkWell(
                      onTap: ()=> bloc!.add(UpdateCartEvent(index, idx, -1)),
                      child: Icon(Icons.delete_outline_rounded,color: AppColor.Red,)
                    )
                ],
              )
          ),
        ),
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

  Widget showShippingDetails(List<ShipData>? shipping, List<ShipData>? packing, Shop? shop, int index) {
    return Container(
      padding: REdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${appLanguage(context).shop_name}: ',
                style: appTheme(context).textTheme.headlineLarge
              ),
              Text(
                shop!.name ?? '',
                style: appTheme(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 16.spMin
                )
              ),
            ],
          ),
          8.verticalSpace,
          Row(
            children: [
              Expanded(
                child: DefaultDropDown<ShipData>(
                  selectedItem: bloc!.state.selectedShipping![index],
                  items: shipping ?? [],
                  itemAsString: (data)=> data.title ?? '',
                  compareFn: (a,b)=> a.id == b.id,
                  label: appLanguage(context).shipping,
                  hint: appLanguage(context).shipping,
                  onChanged: (data){
                    bloc!.state.selectedShipping![index] = data;
                    bloc!.emit(bloc!.state.clone());
                  },
                ),
              ),
              8.horizontalSpace,
              Expanded(
                child: DefaultDropDown<ShipData>(
                  selectedItem: bloc!.state.selectedPackaging![index],
                  items: packing ?? [],
                  itemAsString: (data)=> data.title ?? '',
                  compareFn: (a,b)=> a.id == b.id,
                  label: appLanguage(context).packaging,
                  hint: appLanguage(context).packaging,
                  onChanged: (data){
                    bloc!.state.selectedPackaging![index] = data;
                    bloc!.emit(bloc!.state.clone());
                  },
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  void goToCheckOutPage(CartState state) {
    // log();
    if(!bloc!.formKey.currentState!.validate()) return;
    try{
      if((state.settings!.data!.multipleShipping ?? '0') == '0'){
        bool isHavePhysicalProduct = state.allProducts!.where((element) => element.type!.toLowerCase() == 'physical').toList().isNotEmpty;
        goToPage(Routes.CHECKOUT,arguments: {
          AppConstant.data: <String, String>{
            "shipping_id": isHavePhysicalProduct ? state.selectedShipping![0]!.id!.toString() : '0',
            "packaging_id": isHavePhysicalProduct ? state.selectedPackaging![0]!.id!.toString() : '0',
          },
          AppConstant.price: isHavePhysicalProduct ? [state.selectedShipping![0]!.price!,state.selectedPackaging![0]!.price!] : '0'
        });
        return;
      }
      Map<String, String> packeging = {};
      List<String> packegingPrices = [];
      Map<String, String> shipping = {};
      List<String> shippingPrices = [];
      for(int i=0; i<state.groupWiseProduct!.length; i++){
        bool isHavePhysicalProduct = state.groupWiseProduct![i].where((element) => element.type!.toLowerCase() == 'physical').toList().isNotEmpty;
        if(isHavePhysicalProduct) {
          packeging[state.groupWiseProduct![i][0].userId!] = state.selectedPackaging![i]!.id!.toString();
          shipping[state.groupWiseProduct![i][0].userId!] = state.selectedShipping![i]!.id!.toString();
          packegingPrices.add(state.selectedPackaging![i]!.price!);
          shippingPrices.add(state.selectedShipping![i]!.price!);
        }
      }
      Map<String, String> arg = {
        "packeging": jsonEncode(packeging),
        "shipping": jsonEncode(shipping),
      };
      Map<String, dynamic> prices = {
        "packeging": packegingPrices,
        "shipping": shippingPrices,
      };
      goToPage(Routes.CHECKOUT, arguments: {
        AppConstant.data: arg,
        AppConstant.price: prices
      });
    } catch(e){}
  }
}

