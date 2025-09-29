import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/link_api.dart';

class ReviweData {
  Crud crud;
  ReviweData(this.crud);

  Future<Either<StatusRequest, dynamic>> getData(int carId) async {
    return await crud.getData("${LinkApi.getReviweByCarId}$carId");
  }
}
