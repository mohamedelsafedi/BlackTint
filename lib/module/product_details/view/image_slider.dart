import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circle_button.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ImageSlider extends StatelessWidget {
  final ProductDetails? product;
  PageController pageController = PageController(initialPage: 0);
  List<String> images = [];
  ImageSlider(this.product, {super.key}){
    images.add(product?.data?.thumbnail ?? product!.data!.firstImage!);
    images.addAll((product?.data?.images ?? []).map((e) => e.image!).toList());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Product_detailsBloc, Product_detailsState>(
      builder: (context, state) {
        final bloc = BlocProvider.of<Product_detailsBloc>(context);
        return Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            SizedBox(
              height: 0.4.sh,
              child: PageView.builder(
                controller: pageController,
                itemCount: images.length,
                itemBuilder: (pageContext, index) {
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(15.r)),
                    clipBehavior: Clip.antiAlias,
                    child: CachedImage(
                      imageUrl: images[index],
                      height: 400.h,
                      fit: BoxFit.fill,
                    ),
                  );
                },
              ),
            ),
            if(images.length > 1)
              Positioned(
                bottom: 20.r,
                child: SmoothPageIndicator(
                  controller: pageController,
                  count: images.length ?? 0,
                  effect: WormEffect(dotHeight: 8.h, dotWidth: 8.h, type: WormType.thin, activeDotColor: AppColor.Primary, dotColor: AppColor.Text_Color.withOpacity(0.25), spacing: 3.w),
                ),
              ),
            Positioned(
              top: 16.r,
              left: 10.r,
              child: ValueListenableBuilder<List<int>>(
                  valueListenable: context.read<FavouriteBloc>().productIds,
                  builder: (context,value,child){
                    bool have = value.contains(product?.data?.id);
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.r),
                      decoration: BoxDecoration(
                          color: have ? AppColor.Primary : AppColor.White,
                          shape: BoxShape.circle
                      ),
                      child: CircleButton(
                          loading: state.addToCartLoading,
                          onTap: ()=> bloc.add(AddToFavouriteEvent(context)),
                          loadingColor: have ? AppColor.White : AppColor.Primary,
                          child: Padding(
                            padding: EdgeInsets.all(8.r),
                            child: Icon(have ? Icons.favorite : Icons.favorite_border_rounded,color: have ? AppColor.White : AppColor.Primary,size: 20.r,),
                          )
                      ),
                    );
                  }
              ),
            )
          ],
        );
      },
);
  }
}
