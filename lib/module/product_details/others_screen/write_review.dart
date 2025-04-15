import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/rating_view.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/product_details_bloc.dart';
import '../bloc/product_details_state.dart';

class WriteProductReview extends StatelessWidget {
  Product_detailsBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Product_detailsBloc, Product_detailsState>(
      listener: (context, state) {},
      builder: (context, state) => _buildPage(context, state),
    );
  }

  Widget _buildPage(BuildContext context, Product_detailsState state) {
    bloc ??= BlocProvider.of<Product_detailsBloc>(context);
    return Scaffold(
      appBar: DefaultAppbar(
        title: appLanguage(context).leave_a_review,
      ),
      body: Form(
        key: bloc!.reviewFormKey,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.r),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.verticalSpace,
                Text(appLanguage(context).your_rating,style: appTheme(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: Dimension.textMedium,
                  fontSize: 18.spMin
                ),),
                20.verticalSpace,
                Align(
                  alignment: Alignment.center,
                  child: RatingView(
                    rating: 5,
                    ignoreGestures: false,
                    iconSize: 50,
                    onChange: (rating){
                      bloc!.myRating = rating;
                    }
                  ),
                ),
                30.verticalSpace,
                Text(appLanguage(context).your_review,style: appTheme(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: Dimension.textMedium,
                    fontSize: 18.spMin
                ),),
                16.verticalSpace,
                DefaultTextField(
                  controller: bloc!.review,
                  maxLine: 5,
                  hint: appLanguage(context).write_you_review_here,
                ),
                16.verticalSpace,
                Padding(
                  padding: EdgeInsets.only(top: 20.r,bottom: 12.r),
                  child: DefaultButton(
                    isLoading: state.reviewSubmitLoading,
                    backgroundColor: AppColor.Primary,
                    borderColor: AppColor.Primary,
                    onTap: () => bloc!.add(SubmitReviewEvent()),
                    child: Text(
                      appLanguage().submit,
                      style: appTheme().textTheme.labelLarge!.copyWith(color: AppColor.White),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    );
  }

}
