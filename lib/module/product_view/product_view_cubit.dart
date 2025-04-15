
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Widgets/show_message.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';

import 'product_view_state.dart';

class ProductViewCubit extends Cubit<ProductViewState> {
  ProductViewCubit() : super(ProductViewState().init());

  Future addToFavorite(Product product, BuildContext context) async {
    if(Auth.getAuth() == null){
      ErrorMessage(message: appLanguage().you_have_to_login_first);
      return;
    }
    emit(state.clone(addToCartLoading: true));
    await context.read<FavouriteBloc>().addToFavourite(product.id!);
    emit(state.clone(addToCartLoading: false));
  }
}
