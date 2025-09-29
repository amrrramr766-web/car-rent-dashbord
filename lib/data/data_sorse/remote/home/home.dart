
import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/link_api.dart';

class HomeData {
  Crud crud;
  HomeData(this.crud);
  Future<Either<StatusRequest, dynamic>> getData() async {
    return await crud.getData(LinkApi.getCars);
  }
}
