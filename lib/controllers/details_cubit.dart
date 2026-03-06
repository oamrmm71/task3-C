import 'package:flutter_bloc/flutter_bloc.dart';
import 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit()
      : super(
    DetailsState(
      quantity: 1,
      selectedSize: "سنجل",
      extras: {
        "سلطة": false,
        "حار": false,
        "عادي": false,
      },
      basePrice: 2.20,
      sizePrices: {
        "سنجل": 0.50,
        "دبل": 0.50,
      },
      extrasPrices: {
        "سلطة": 0.00,
        "حار": 0.00,
        "عادي": 0.00,
      },
    ),
  );

  void increment() {
    emit(state.copyWith(quantity: state.quantity + 1));
  }

  void decrement() {
    if (state.quantity > 1) {
      emit(state.copyWith(quantity: state.quantity - 1));
    }
  }

  void selectSize(String size) {
    emit(state.copyWith(selectedSize: size));
  }

  void toggleExtra(String key) {
    final newExtras = Map<String, bool>.from(state.extras);
    newExtras[key] = !newExtras[key]!;
    emit(state.copyWith(extras: newExtras));
  }
}