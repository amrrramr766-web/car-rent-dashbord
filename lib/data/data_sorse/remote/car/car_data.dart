import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/data/model/car_model.dart';
import 'package:dashboard/link_api.dart';

class CarData {
  Crud crud;
  CarData(this.crud);
  Future<Either<StatusRequest, dynamic>> gaetAllCar() async {
    return await crud.getData(LinkApi.getCars);
  }

  Future<Either<StatusRequest, dynamic>> addCar(CarModel car) async {
    return await crud.postData(LinkApi.addCar, {
      "brand": car.brand,
      "model": car.model,
      "year": car.year,
      "imageUrl": car.imageUrl,
      "plateNumber": car.plateNumber,
      "gear": car.gear,
      "gas": car.gas,
      "pricePerDay": car.pricePerDay,
      "seat": car.seat,
      "isAvailable": car.isAvailable,
    });
  }

  Future<Either<StatusRequest, dynamic>> updateCar(CarModel car) async {
    // Build the URL with the car ID
    final String url = "${LinkApi.updateCar}${car.carId}";
    print("Updating car with URL: $url");

    // Body must have the same CarID as in the URL
    final body = {
      "carID": car.carId,
      "brand": car.brand,
      "model": car.model,
      "year": car.year,
      "imageUrl": car.imageUrl,
      "plateNumber": car.plateNumber,
      "gear": car.gear,
      "gas": car.gas,
      "pricePerDay": car.pricePerDay,
      "seat": car.seat,
      "isAvailable": car.isAvailable,
    };

    // Call the PUT method from your Crud class
    final result = await crud.putData(url, body);

    // Debug prints
    result.fold(
      (failure) => print("Failed to update car ${car.carId}: $failure"),
      (data) => print("Successfully updated car ${car.carId}: $data"),
    );

    return result;
  }

  Future<Either<StatusRequest, dynamic>> deleteCar(int carid) async {
    // Build the full URL including the car ID
    final String url = "${LinkApi.deleteCar}$carid";
    print("Deleting car with URL: $url"); // Debug print

    // Call the deleteData method
    final result = await crud.deleteData(url);
    result.fold(
      (failure) => print("Failed to delete car $carid: $failure"),
      (data) => print("Successfully deleted car $carid: $data"),
    );

    return result;
  }
}
