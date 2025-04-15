import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/data/blogs.dart';
import 'package:king_commerce/main.dart';

import 'blog_details_event.dart';
import 'blog_details_state.dart';

class BlogDetailsBloc extends Bloc<BlogDetailsEvent, BlogDetailsState> {
  BlogDetailsBloc() : super(BlogDetailsState().init()) {
    on<InitEvent>(_init);
  }

  void _init(InitEvent event, Emitter<BlogDetailsState> emit) async {
    emit(state.clone(
      blocData: settings(event.context).arguments as BlogData
    ));
  }
}
