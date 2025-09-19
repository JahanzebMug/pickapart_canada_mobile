part of 'tyres_bloc.dart';

abstract class TyresEvent extends Equatable {
  const TyresEvent();

  @override
  List<Object?> get props => [];
}

class SelectTyreSizeEvent extends TyresEvent {
  final String size;
  const SelectTyreSizeEvent(this.size);

  @override
  List<Object?> get props => [size];
}

class SelectTyreBrandEvent extends TyresEvent {
  final String brand;
  const SelectTyreBrandEvent(this.brand);

  @override
  List<Object?> get props => [brand];
}

class ResetTyresSelectionEvent extends TyresEvent {
  const ResetTyresSelectionEvent();
}
