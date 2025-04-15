import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/dispute_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/url.dart';

import 'disputes_event.dart';
import 'disputes_state.dart';

class DisputesBloc extends Bloc<DisputesEvent, DisputesState> {
  DisputeRepository repository = DisputeRepository();
  Map? arguments;

  DisputesBloc() : super(DisputesState().init()) {
    on<InitEvent>(_init);
    on<DeleteEvent>(_deleteData);
    on<SendNewDataEvent>(_storeData);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<DisputesState> emit) async {
    arguments ??= settings(event.context).arguments as Map;
    emit(state.clone(
      isDisputes: arguments![AppConstant.page] == Routes.DISPUTES,
      pageState: PageState.Loading
    ));
    await getOrders(emit);
  }

  Future getOrders(Emitter<DisputesState> emit) async {
    await repository.getDisputes(
        url: state.isDisputes ? URL.disputes : URL.tickets,
        onSuccess: (data) {
          emit(state.clone(disputes: data,pageState: PageState.Success));
        },
        onError: (data){
          emit(
            state.clone(
              pageState: PageState.Error,
            ),
          );
        }
    );
  }

  FutureOr<void> _deleteData(DeleteEvent event, Emitter<DisputesState> emit) async {
    await repository.deleteData(
        id: state.disputes!.data![event.index].id!.toString(),
        onSuccess: (data) {
          state.disputes!.data!.removeAt(event.index);
          emit(state.clone());
        },
        onError: (data){
        }
    );
  }

  FutureOr<void> _storeData(SendNewDataEvent event, Emitter<DisputesState> emit) async {
    emit(state.clone(newDataDialogLoading: true));
    await repository.storeData(
        body: event.body,
        onSuccess: (data) {
          emit(state.clone(newDataDialogLoading: false));
          backPage(true);
        },
        onError: (data){
          emit(state.clone(newDataDialogLoading: true));
        }
    );
  }
}
