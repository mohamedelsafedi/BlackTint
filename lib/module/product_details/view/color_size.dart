import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class ColorSize extends StatelessWidget {
  const ColorSize({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<Product_detailsBloc>(context);
    return BlocBuilder<Product_detailsBloc,Product_detailsState>(builder: (context,state){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(state.product!.data!.sizeData!.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                  child: Text(appLanguage(context).sizes,style: appTheme(context).textTheme.headlineLarge,),
                ),
                10.verticalSpace,
                SizedBox(
                  height: 50.r,
                  width: 1.sw,
                  child: ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      scrollDirection: Axis.horizontal,
                      itemCount: state.product!.data!.sizeData!.length,
                      itemBuilder: (listContext,index){
                        return Padding(
                          padding: EdgeInsets.only(left: index == 0 ? 16.r : 0, right: 16.r),
                          child: InkWell(
                            onTap: ()=> bloc.add(ChangeSizeEvent(index)),
                            borderRadius: BorderRadius.circular(5.r),
                            child: Container(
                              height: 50.r,
                              width: 50.r,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.r),
                                  border: Border.all(color: index == state.product!.data!.selectedSize ? AppColor.Primary : AppColor.Grey,width: 2)
                              ),
                              child: Text(state.product!.data!.sizeData![index].name!,style: appTheme(context).textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
                            ),
                          ),
                        );
                      }
                  ),
                )
              ],
            ),
          if(state.product!.data!.colors!.isNotEmpty && state.product!.data!.colors![state.product!.data!.selectedColor!].isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                  child: Text(appLanguage(context).colors,style: appTheme(context).textTheme.headlineLarge,),
                ),
                10.verticalSpace,
                SizedBox(
                  height: 50.r,
                  width: 1.sw,
                  child: ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      scrollDirection: Axis.horizontal,
                      itemCount: state.product!.data!.colors!.length,
                      itemBuilder: (listContext,index){
                        return Padding(
                          padding: EdgeInsets.only(left: index == 0 ? 16.r : 0, right: 16.r),
                          child: InkWell(
                            onTap: ()=> bloc.add(ChangeColorEvent(index)),
                            borderRadius: BorderRadius.circular(25.r),
                            child: Container(
                              height: 50.r,
                              width: 50.r,
                              padding: index != state.product!.data!.selectedColor! ? EdgeInsets.zero : EdgeInsets.all(4.r),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.transparent,
                                  border: Border.all(color:state.product!.data!.colors![index].toColor,width: 2)
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: state.product!.data!.colors![index].toColor
                                ),
                                child: Opacity(
                                  opacity: index == state.product!.data!.selectedColor! ? 1 : 0,
                                  child: Icon(Icons.check,color: AppColor.White,),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                  ),
                )
              ],
            ),
        ],
      );
    });
  }
}
