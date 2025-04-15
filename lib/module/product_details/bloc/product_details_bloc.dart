import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/Widgets/show_message.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/controllers/storage_helper.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/cart/bloc/cart_bloc.dart';
import 'package:king_commerce/module/cart/bloc/cart_event.dart' as CartEvent;
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';
import 'package:king_commerce/repositories/product_repository.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'product_details_event.dart';
import 'product_details_state.dart';

class Product_detailsBloc
    extends Bloc<Product_detailsEvent, Product_detailsState> {
  ProductRepository repository = ProductRepository();
  StorageHelper storageHelper = StorageHelper();

  GlobalKey<FormState> formKey = GlobalKey();
  GlobalKey<FormState> reviewFormKey = GlobalKey();
  TextEditingController review = TextEditingController();
  TextEditingController comment = TextEditingController();
  double myRating = 5;

  Map<String, dynamic> arg = {};

  Product_detailsBloc() : super(Product_detailsState().init()) {
    on<InitEvent>(_init);
    on<LoginEvent>(_requestLogin);
    on<CountChangeEvent>(_changeCount);
    on<ChangeColorEvent>(_setColor);
    on<ChangeSizeEvent>(_setSize);
    on<ChangeAttributesEvent>(_changeAttributes);
    on<SubmitReviewEvent>(_submitReview);
    on<AddToCartEvent>(_addToCart);
    on<AddToFavouriteEvent>(_addToFavourite);
    on<ActiveComment>(_changeCommentState);
    on<StoreCommentEvent>(_storeCommentState);
    on<UpdateCommentEvent>(_updateCommentState);
    on<DeleteCommentEvent>(_deleteCommentState);
    on<StoreCommentReplyEvent>(_storeCommentReplyState);
    on<UpdateCommentReplyEvent>(_updateCommentReplyState);
    on<DeleteCommentReplyEvent>(_deleteCommentReplyState);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<Product_detailsState> emit) async {
    arg = ModalRoute.of(event.context)?.settings.arguments as Map<String, dynamic>;
    storageHelper.getCartList();
    emit(state.init());
    await _getProductDetails(arg[AppConstant.id], emit);
  }

  Future _getProductDetails(String id, Emitter<Product_detailsState> emit) async {
    await repository.getProductDetails(
        id: id,
        onSuccess: (ProductDetails data) {
          /*if(StorageHelper.ids.value.contains(data.data!.id!.toInt())){
            ProductDetailsData details = storageHelper.getCartList() [StorageHelper.ids.value.indexOf(data.data!.id!.toInt())];
            data.data!.count = details.count;
            data.data!.selectedSize = details.selectedSize;
            data.data!.attributes = details.attributes;
            if(data.data!.sizeData!.isNotEmpty) {
              data.data!.sizeData![details.selectedSize!].selectedIndex = details.sizeData![details.selectedSize!].selectedIndex;
            }
          }*/
          emit(state.clone(
            product: data,
            inStock: data.data!.haveAvailableStock()
          ));
        },
        onError: (data) {}
    );
  }

  FutureOr<void> _changeCount(CountChangeEvent event, Emitter<Product_detailsState> emit) {
    if(state.product?.data?.haveAvailableStock(change: event.change) ?? false){
      state.product!.data!.count = state.product!.data!.count! + event.change;
      emit(state.clone(product: state.product));
    } else {
      showNotEnoughProductDialog();
    }
  }

  Future _setColor(ChangeColorEvent event, Emitter<Product_detailsState> emit) async {
    if (state.product!.data!.selectedColor == event.index) return;
    state.product!.data!.selectedColor = event.index;
    emit(state.clone(product: state.product));
  }

  Future _setSize(ChangeSizeEvent event, Emitter<Product_detailsState> emit) async {
    if (state.product!.data!.selectedSize == event.index) return;
    if(state.product!.data!.stockCheck == 1) {
      int count = state.product!.data!.sizeData![event.index].quantities![0]
          .toInt < state.product!.data!.count! ? state.product!.data!
          .sizeData![event.index].quantities![0].toInt : state.product!.data!
          .count!;
      state.product!.data!.selectedSize = event.index;
      state.product!.data!.count = count;
      state.product!.data!.sizeData![event.index].selectedIndex = 0;
      emit(state.clone(product: state.product,
          inStock: state.product!.data!.sizeData![event.index].quantities![0]
              .toInt > 0));
    }
  }

  FutureOr<void> _changeAttributes(ChangeAttributesEvent event, Emitter<Product_detailsState> emit) {
    state.product!.data!.attributes!.attribute![event.index].selected=List.filled(state.product!.data!.attributes!.attribute![event.index].selected!.length, false);
    state.product!.data!.attributes!.attribute![event.index].selected![event.position]=true;
    emit(state.clone(product: state.product));
  }

  FutureOr<void> _requestLogin(LoginEvent event, Emitter<Product_detailsState> emit) {
    emit(state.clone(auth: event.auth));
  }

  FutureOr<void> _submitReview(SubmitReviewEvent event, Emitter<Product_detailsState> emit) async {
    if(!reviewFormKey.currentState!.validate()) return;
    emit(state.clone(reviewSubmitLoading: true));
    Map<String,String> body = {
      AppConstant.user_id: state.auth!.data!.user!.id!.toString(),
      AppConstant.product_id: state.product!.data!.id!.toString(),
      AppConstant.rating: myRating.toString(),
      AppConstant.comment: review.text,
    };
    await repository.submitProductReview(
      body: body,
      onSuccess: (data){
        state.product!.data!.reviews!.add(data.data!);
        emit(state.clone(product: state.product));
        backPage();
      },
      onError: (data){}
    );
    emit(state.clone(reviewSubmitLoading: false));
  }

  void showNotEnoughProductDialog(){
    showDialog(
      context: appContext,
      builder: (context){
        return DefaultDialog(
          title: appLanguage().not_enough_product,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appLanguage().not_enough_product_message.replaceAll('@', state.product!.data!.sizeData![state.product!.data!.selectedSize!].quantities![state.product!.data!.sizeData![state.product!.data!.selectedSize!].selectedIndex!]).replaceAll('\$', "'${state.product!.data!.sizeData![state.product!.data!.selectedSize!].name!}'"),
                style: appTheme().textTheme.bodyLarge,
              ),
              16.verticalSpace,
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  DefaultButton(
                      onTap: ()=> backPage(),
                      padding: EdgeInsets.symmetric(vertical:10.r,horizontal: 12.r),
                      borderRadius: 5.r,
                      child: Container(
                          constraints: BoxConstraints(
                              minWidth: 0.2.sw
                          ),
                          alignment: Alignment.center,
                          child: Text(appLanguage().ok,style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.White),)
                      )
                  ),
                ],
              ),
              16.verticalSpace,
            ],
          ),
        );
      }
    );
  }

  Future _addToCart(AddToCartEvent event, Emitter<Product_detailsState> emit) async {
    event.context.read<CartBloc>().add(CartEvent.AddToCartEvent(state.product!.data!));
    SuccessMessage(message: appLanguage().product_successfully_added_to_cart);
  }

  FutureOr<void> _addToFavourite(AddToFavouriteEvent event, Emitter<Product_detailsState> emit) async {
    emit(state.clone(addToCartLoading: true));
    await event.context.read<FavouriteBloc>().addToFavourite(state.product!.data!.id!);
    emit(state.clone(addToCartLoading: false));
  }

  FutureOr<void> _changeCommentState(ActiveComment event, Emitter<Product_detailsState> emit) {
    emit(state.clone(commentActive: !state.commentActive));
  }

  FutureOr<void> _storeCommentState(StoreCommentEvent event, Emitter<Product_detailsState> emit) async {
    emit(state.clone(commentSubmitLoading: true));
    Map<String,String> body = {
      AppConstant.product_id: state.product!.data!.id!.toString(),
      AppConstant.comment: comment.text,
    };
    await repository.submitNewComment(
      body: body,
      onSuccess: (data){
        comment.clear();
        state.product!.data!.comments!.add(data);
        emit(state.clone(commentActive: false,product: state.product,commentSubmitLoading: false));
      },
      onError: (data){
        emit(state.clone(commentSubmitLoading: false));
      }
    );
  }


  FutureOr<void> _updateCommentState(UpdateCommentEvent event, Emitter<Product_detailsState> emit) async {
    state.product!.data!.comments![event.commentIndex].loading = true;
    emit(state.clone(product: state.product));
    Map<String,String> body = {
      AppConstant.id: state.product!.data!.comments![event.commentIndex].id!.toString(),
      AppConstant.comment: state.product!.data!.comments![event.commentIndex].textEditingController!.text,
    };
    await repository.updateComment(
        body: body,
        onSuccess: (data){
          state.product!.data!.comments![event.commentIndex].textEditingController!.clear();
          state.product!.data!.comments![event.commentIndex] = data;
          state.product!.data!.comments![event.commentIndex].editEnable = false;
          state.product!.data!.comments![event.commentIndex].loading = false;
          emit(state.clone(commentActive: false,product: state.product,));
        },
        onError: (data){
          state.product!.data!.comments![event.commentIndex].loading = false;
          emit(state.clone(product: state.product));
        }
    );
  }


  FutureOr<void> _deleteCommentState(DeleteCommentEvent event, Emitter<Product_detailsState> emit) async {
    await repository.deleteComment(
        commentId: state.product!.data!.comments![event.commentIndex].id!,
        onSuccess: (data){
          state.product!.data!.comments!.removeAt(event.commentIndex);
          emit(state.clone(commentActive: false,product: state.product,));
        },
        onError: (data){
        }
    );
  }

  FutureOr<void> _storeCommentReplyState(StoreCommentReplyEvent event, Emitter<Product_detailsState> emit) async {
    state.product!.data!.comments![event.commentIndex].loading = true;
    emit(state.clone(product: state.product));
    Map<String,String> body = {
      AppConstant.comment_id: state.product!.data!.comments![event.commentIndex].id!.toString(),
      AppConstant.reply: state.product!.data!.comments![event.commentIndex].replyTextEditingController!.text,
    };
    await repository.submitCommentReply(
        body: body,
        onSuccess: (data){
          state.product!.data!.comments![event.commentIndex].replyTextEditingController!.clear();
          state.product!.data!.comments![event.commentIndex].replies!.add(data);
          state.product!.data!.comments![event.commentIndex].replyEnable = false;
          state.product!.data!.comments![event.commentIndex].loading = false;
          emit(state.clone(commentActive: false,product: state.product,));
        },
        onError: (data){
          state.product!.data!.comments![event.commentIndex].loading = false;
          emit(state.clone(product: state.product));
        }
    );
  }

  FutureOr<void> _updateCommentReplyState(UpdateCommentReplyEvent event, Emitter<Product_detailsState> emit) async {
    state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].loading = true;
    emit(state.clone(product: state.product));
    Map<String,String> body = {
      AppConstant.id: state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].id!.toString(),
      AppConstant.reply: state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].textEditingController!.text,
    };
    await repository.updateCommentReply(
        body: body,
        onSuccess: (data){
          state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].textEditingController!.clear();
          state.product!.data!.comments![event.commentIndex].replies![event.replyIndex] = data;
          state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].editEnable = false;
          state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].loading = false;
          emit(state.clone(commentActive: false,product: state.product,));
        },
        onError: (data){
          state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].loading = false;
          emit(state.clone(product: state.product));
        }
    );
  }

  FutureOr<void> _deleteCommentReplyState(DeleteCommentReplyEvent event, Emitter<Product_detailsState> emit) async {
    await repository.deleteCommentReply(
        replyId: state.product!.data!.comments![event.commentIndex].replies![event.replyIndex].id!,
        onSuccess: (data){
          state.product!.data!.comments![event.commentIndex].replies!.removeAt(event.replyIndex);
          emit(state.clone(commentActive: false,product: state.product,));
        },
        onError: (data){
        }
    );
  }
}
