import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/link_api.dart';

class UserData {
  Crud crud;
  UserData(this.crud);

  Future<Either<StatusRequest, dynamic>> getUsers() async {
    //  print("Sending login request to: ${LinkApi.login}"); // Debug print
    //  print("Request body: {email: $email, password: $password}"); // Debug print

    var response = await crud.getData(LinkApi.getUsers);

    //   print("Response received: $response"); // Debug print

    return response.fold(
      (l) {
        //    print("Request failed with status: $l"); // Debug print
        return Left(l);
      },
      (r) {
        //    print("Request succeeded with response: $r"); // Debug print
        return Right(r);
      },
    );
  }

  Future<Either<StatusRequest, dynamic>> getUsersHistory(int id) async {
    //  print("Sending login request to: ${LinkApi.login}"); // Debug print
    //  print("Request body: {email: $email, password: $password}"); // Debug print

    var response = await crud.getData(LinkApi.getUserHistory(id));

    //   print("Response received: $response"); // Debug print

    return response.fold(
      (l) {
        //    print("Request failed with status: $l"); // Debug print
        return Left(l);
      },
      (r) {
        //    print("Request succeeded with response: $r"); // Debug print
        return Right(r);
      },
    );
  }
}
