import 'package:bloc/bloc.dart';
import 'package:dashboard/data/data_sorse/remote/car/car_data.dart';
import 'package:dashboard/data/model/car_model.dart';
import 'package:meta/meta.dart';

part 'car_state.dart';

class CarCubit extends Cubit<CarState> {
  final CarData carData;
  CarCubit(this.carData) : super(CarInitial());

  late List<CarModel> cars;

  Future<void> fetchCars() async {
    emit(CarLoding());
    try {
      final response = await carData.gaetAllCar();
      response.fold((failure) => emit(CarError(failure.toString())), (data) {
        cars = List<CarModel>.from(
          (data as List).map((car) => CarModel.fromJson(car)),
        );
        emit(CarLoded(cars: cars));
      });
    } catch (e) {
      emit(CarError(e.toString()));
    }
  }

  Future<void> addCar(CarModel car) async {
    emit(CarLoding());
    try {
      final response = await carData.addCar(car);
      response.fold((failure) => emit(CarError(failure.toString())), (data) {
        cars.add(car); // add locally
        emit(CarLoded(cars: cars));
      });
    } catch (e) {
      emit(CarError(e.toString()));
    }
  }

  Future<void> updateCar(CarModel car) async {
    emit(CarLoding());
    try {
      final response = await carData.updateCar(
        car,
      ); // you need to implement this in CarData
      response.fold((failure) => emit(CarError(failure.toString())), (data) {
        // update local list
        final index = cars.indexWhere((c) => c.carId == car.carId);
        if (index != -1) cars[index] = car;
        emit(CarLoded(cars: cars));
      });
    } catch (e) {
      emit(CarError(e.toString()));
    }
  }

  Future<void> deleteCar(int carId) async {
    emit(CarLoding());
    try {
      final response = await carData.deleteCar(carId);
      response.fold((failure) => emit(CarError(failure.toString())), (data) {
        // Remove the car locally without refetching all
        cars.removeWhere((car) => car.carId == carId);
        emit(CarLoded(cars: cars));
      });
    } catch (e) {
      emit(CarError(e.toString()));
    }
  }
}
