import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/Widgets/circle_button.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/Widgets/rating_view.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/controllers/storage_helper.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/design_component.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../main.dart';
import 'product_view_cubit.dart';
import 'product_view_state.dart';

class SingleProduct extends StatefulWidget {
  final Product product;
  final int index;
  final EdgeInsetsGeometry? margin;
  final double? imageHeight;
  const SingleProduct({required this.product,required this.index,this.margin,this.imageHeight,Key? key}) : super(key: key);

  @override
  State<SingleProduct> createState() => _SingleProductState();
}

class _SingleProductState extends State<SingleProduct> with AutomaticKeepAliveClientMixin{
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      key: GlobalKey(debugLabel:'${DateTime.now().microsecondsSinceEpoch}/${widget.product!.id}'),
      create: (BuildContext context) => ProductViewCubit(),
      child: BlocBuilder<ProductViewCubit,ProductViewState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, ProductViewState state) {
    final bloc = BlocProvider.of<ProductViewCubit>(context);

    return Card(
        margin: widget.margin ?? EdgeInsets.only(left: widget.index%2 == 0 ? 16.r : 0, right: widget.index%2 == 0 ? 0 : 16.r),
        elevation: Dimension.cardElevation,
        shape: DesignComponent.cardShape(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: (){
            goToPage(Routes.PRODUCT_DETAILS,arguments: {
              AppConstant.id : widget.product.id.toString()
            });
          },
          borderRadius: BorderRadius.circular(10.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  CachedImage(
                    imageUrl: widget.product.thumbnail ?? '',
                    width: 0.5.sw,
                    height: widget.imageHeight,
                  ),
                  Positioned(
                    top: 10.r,
                    right: 0,
                    child: ValueListenableBuilder<List<int>>(
                        valueListenable: context.read<FavouriteBloc>().productIds,
                        builder: (context,value,child){
                          bool have = value.contains(widget.product.id);
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.r),
                            decoration: BoxDecoration(
                                color: have ? AppColor.Primary : AppColor.White,
                                shape: BoxShape.circle
                            ),
                            child: CircleButton(
                                loading: state.addToCartLoading,
                                onTap: ()=> bloc.addToFavorite(widget.product,context),
                                loadingColor: have ? AppColor.White : AppColor.Primary,
                                child: Padding(
                                  padding: EdgeInsets.all(8.r),
                                  child: Icon(have ? Icons.favorite : Icons.favorite_border_rounded,color: have ? AppColor.White : AppColor.Primary,size: 20.r,),
                                )
                            ),
                          );
                        }
                    ),
                  ),
                  Positioned(
                    top: 10.r,
                    left: 10.r,
                    child: ValueListenableBuilder<List<int>>(
                        valueListenable: StorageHelper.ids,
                        builder: (context,value,child){
                          bool have = value.contains(widget.product.id);
                          return Visibility(
                            visible: have,
                            child: Container(
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                  color: AppColor.Primary,
                                  shape: BoxShape.circle
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(Assets.addedCart,color: AppColor.White,height: 20.r,width: 20.r,),
                                ],
                              )
                            ),
                          );
                        }
                    ),
                  )
                ],
              ),
              Container(
                padding: EdgeInsets.all(8.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.product.title ?? '',
                      style: appTheme(context).textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium,),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    5.verticalSpace,
                    RatingView(
                      rating: (widget.product.rating ?? '0').toDouble,
                    ),
                    5.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if(widget.product.previousPrice!=null)
                          Row(
                            children: [
                              Text(
                                (widget.product.previousPrice ?? '0').price,
                                style: appTheme(context).textTheme.headlineSmall!.copyWith(
                                    fontWeight: Dimension.textMedium,
                                    decoration: TextDecoration.lineThrough
                                ),
                              ),
                              5.horizontalSpace,
                            ],
                          ),
                        Text(
                          (widget.product.currentPrice ?? '0').price,
                          style: appTheme(context).textTheme.headlineMedium,
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        )
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}


