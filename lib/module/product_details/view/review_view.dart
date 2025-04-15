import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/Widgets/rating_view.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/module/product_details/view/required_login_view.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';

class ReviewView extends StatelessWidget {
  Product_detailsBloc? bloc;
  ReviewView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bloc ??= BlocProvider.of<Product_detailsBloc>(context);
    return BlocBuilder<Product_detailsBloc,Product_detailsState>(builder: (context,state){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text((state.product?.data?.rating ?? '0').toDouble.toStringAsFixed(1),style: appTheme(context).textTheme.headlineLarge!.copyWith(
                    color: AppColor.Primary,
                    fontSize: 20.spMin
                ),),
              ),
              Expanded(
                child: Align(
                    alignment: Alignment.centerRight,
                    child: RatingView(rating: (state.product?.data?.rating ?? '0').toDouble,iconSize: 20.r,)
                ),
              ),
            ],
          ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          state.product!.data!.reviews!.isNotEmpty ? ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.product!.data!.reviews!.length,
            itemBuilder: (context,index){
              return ListAnimation(
                  index: index,
                  child: reviewList(state.product!.data!.reviews![index])
              );
            },
          ) : Container(
            margin: EdgeInsets.symmetric(vertical: 16.r),
            width: 1.sw,
            child: Column(
              children: [
                SvgPicture.asset(Assets.review,height: 0.15.sh,),
                10.verticalSpace,
                Text(appLanguage(context).there_arent_any_reviews_for_this_product_yet,style: appTheme(context).textTheme.bodyLarge,)
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20.r,bottom: 12.r),
            child: state.auth!=null ? DefaultButton(
              backgroundColor: AppColor.Background,
              borderColor: AppColor.Primary,
              buttonType: ButtonType.BORDER,
              onTap: (){
                bloc!.review.clear();
                goToPage(Routes.PRODUCT_REVIEW);
              },
              child: Text(
                appLanguage().leave_a_review,
                style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.Primary,fontSize: 18.spMin),
              ),
            ) : RequiredLoginView(message: appLanguage(context).to_leave_a_review),
          ),
        ],
      );
    });
  }

  Widget reviewList(Reviews review) {
    return Container(
      margin: EdgeInsets.only(top: 10.r),
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.White,
                      border: Border.all(color: AppColor.Primary,width: 2)
                  ),
                  child: ClipOval(
                    child: CachedImage(
                      imageUrl: review.userImage,
                      width: 50.r,
                      height: 50.r,
                    ),
                  )
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(left: 10.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 5.r),
                        child: Text(review.name ?? '',style: appTheme().textTheme.headlineMedium,),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.r),
                        child: RatingView(rating: review.rating!.toDouble,),
                      ),
                      Text(review.review ?? '',style: appTheme().textTheme.bodyMedium,),
                    ],
                  ),
                ),
              )
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child:Text(Helper.getFormatDate('dd-MM-yyyy', review.reviewDate!),style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.Grey,fontSize: 10.spMin)),
          )
        ],
      ),
    );
  }
}
