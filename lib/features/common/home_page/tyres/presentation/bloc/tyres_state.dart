part of 'tyres_bloc.dart';

class TyresState extends Equatable {
  final String selectedSize;
  final String selectedBrand;

  const TyresState({this.selectedSize = '', this.selectedBrand = ''});

  TyresState copyWith({String? selectedSize, String? selectedBrand}) {
    return TyresState(
      selectedSize: selectedSize ?? this.selectedSize,
      selectedBrand: selectedBrand ?? this.selectedBrand,
    );
  }

  @override
  List<Object?> get props => [selectedSize, selectedBrand];
}
