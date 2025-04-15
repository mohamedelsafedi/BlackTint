import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/theme/app_color.dart';

class CounterView extends StatelessWidget {
  const CounterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<Product_detailsBloc>(context);
    return BlocBuilder<Product_detailsBloc,Product_detailsState>(
      bloc: bloc,
      builder: (context,state){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
              margin: EdgeInsets.symmetric(horizontal: 16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: state.product!.data!.type!.toLowerCase() == "physical" ? Row(
                          children: [
                            InkWell(
                              onTap:()=>bloc.add(CountChangeEvent(-1)),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(6.r),
                                bottomLeft: Radius.circular(6.r),
                              ),
                              child: Container(
                                height: 40.h,
                                width: 40.r,
                                padding: EdgeInsets.all(5.r),
                                decoration: BoxDecoration(
                                    border: Border.all(color: AppColor.Grey, width: 1.r),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(6.r),
                                      bottomLeft: Radius.circular(6.r),
                                    )),
                                child: Icon(
                                  Icons.remove,
                                  color: AppColor.Text_Color,
                                  size: 18.r,
                                ),
                              ),
                            ),
                            Container(
                              height: 40.h,
                              constraints: BoxConstraints(
                                minWidth: 40.r,
                              ),
                              padding: EdgeInsets.all(5.r),
                              decoration: BoxDecoration(border: Border.symmetric(horizontal: BorderSide(color: AppColor.Grey, width: 1.r))),
                              child: Center(
                                  child: Text(
                                    state.product!.data!.count.toString(),
                                    style: appTheme(context).textTheme.headlineMedium,
                                  )),
                            ),
                            InkWell(
                              onTap:()=>bloc.add(CountChangeEvent(1)),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(6.r),
                                bottomRight: Radius.circular(6.r),
                              ),
                              child: Container(
                                height: 40.h,
                                width: 40.r,
                                padding: EdgeInsets.all(5.r),
                                decoration: BoxDecoration(
                                    border: Border.all(color: AppColor.Grey, width: 1.r),
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(6.r),
                                      bottomRight: Radius.circular(6.r),
                                    )),
                                child: Icon(
                                  Icons.add,
                                  color: AppColor.Text_Color,
                                  size: 18.r,
                                ),
                              ),
                            ),
                          ],
                        ) : Container(),
                      ),
                      DefaultButton(
                        onTap: () => bloc.add(AddToCartEvent(context: context)),
                        enable: state.inStock,
                        padding: EdgeInsets.symmetric(vertical: 14.r),
                        child: SizedBox(
                          width: 0.4.sw,
                          child: Text(
                            appLanguage(context).add_to_cart,textAlign: TextAlign.center,
                            style: appTheme(context).textTheme.headlineLarge!.copyWith(
                                color: AppColor.White,
                                fontSize: 18.spMin
                            ),
                          ),
                        ),
                        backgroundColor: AppColor.Primary,
                      )
                    ],
                  ),
                ],
              )
          )
        ],
      );
    });
  }
}
