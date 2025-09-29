part of 'car_cubit.dart';

@immutable
sealed class CarState {}

final class CarInitial extends CarState {}

final class CarLoding extends CarState {}

final class CarLoded extends CarState {
  final List<CarModel> cars;
  CarLoded({required this.cars});
}

final class CarError extends CarState {
  final String errorMessage;

  CarError(this.errorMessage);
}
