import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'tyres_event.dart';
part 'tyres_state.dart';

class TyresBloc extends Bloc<TyresEvent, TyresState> {
  TyresBloc() : super(const TyresState()) {
    on<SelectTyreSizeEvent>((event, emit) {
      emit(state.copyWith(selectedSize: event.size));
    });
    on<SelectTyreBrandEvent>((event, emit) {
      emit(state.copyWith(selectedBrand: event.brand));
    });
    on<ResetTyresSelectionEvent>((event, emit) {
      emit(const TyresState());
    });
  }
}
