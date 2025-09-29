import 'dart:convert';


import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/link_api.dart';

class RegsterData {
  Crud crud;
  RegsterData(this.crud);

  Future<Either<StatusRequest, dynamic>> postdata(
    String name,
    String email,
    String password,
    String phone,
  ) async {
    // print("Sending login request to: ${LinkApi.login}"); // Debug print
    /* print(
      "Request body: {email: $email, password: $password} phone: $phone NAME:$name",
    ); */
    var response = await crud.postData(LinkApi.register, {
      "name": name,
      "email": email,
      "password": password,
      "phone": phone,
    });
    //  print("Response received: $response");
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
