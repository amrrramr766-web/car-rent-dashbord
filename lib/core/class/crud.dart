import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/core/functions/check_internet.dart';
import 'package:http/io_client.dart';

class Crud {
  Future<Either<StatusRequest, dynamic>> putDataRaw(
    String url,
    String rawJson, // 👈 raw JSON string
  ) async {
    HttpClient httpClient = HttpClient()
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
    IOClient ioClient = IOClient(httpClient);

    try {
      final response = await ioClient.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: rawJson, // 👈 send it as-is
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(jsonDecode(response.body));
      } else {
        return Left(StatusRequest.serverfailure);
      }
    } catch (e) {
      return const Left(StatusRequest.serverfailure);
    }
  }

  Future<Either<StatusRequest, Map>> postData(
    String linkurl,
    Map<String, dynamic> data, // Map بدلاً من String
  ) async {
    HttpClient httpClient = HttpClient()
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
    IOClient ioClient = IOClient(httpClient);

    var response = await ioClient.post(
      Uri.parse(linkurl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data), // JSON
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Right(jsonDecode(response.body));
    } else {
      return const Left(StatusRequest.serverfailure);
    }
  }

  Future<Either<StatusRequest, dynamic>> deleteData(String link) async {
    if (await checkInternet()) {
      try {
        HttpClient httpClient = HttpClient()
          ..badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
        IOClient ioClient = IOClient(httpClient);

        final response = await ioClient.delete(
          Uri.parse(link),
          headers: {'Content-Type': 'application/json'},
        );

        if (response.statusCode == 200) {
          final responseBody = jsonDecode(response.body);
          return Right(responseBody);
        } else if (response.statusCode == 404) {
          return Left(
            StatusRequest.serverfailure,
          ); // You can add a new StatusRequest
        } else {
          return const Left(StatusRequest.serverfailure);
        }
      } catch (e) {
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }

  Future<Either<StatusRequest, dynamic>> putData(
    String url,
    Map<String, dynamic> data,
  ) async {
    HttpClient httpClient = HttpClient()
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
    IOClient ioClient = IOClient(httpClient);

    final response = await ioClient.put(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Right(jsonDecode(response.body));
    } else {
      return Left(StatusRequest.serverfailure);
    }
  }

  Future<Either<StatusRequest, dynamic>> getData(String linkurl) async {
    if (await checkInternet()) {
      try {
        HttpClient httpClient = HttpClient()
          ..badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;

        IOClient ioClient = IOClient(httpClient);

        var uri = Uri.parse(linkurl);
        var response = await ioClient.get(
          uri,
          headers: {'Content-Type': 'application/json'},
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          final responsebody = jsonDecode(response.body);
          return Right(responsebody); // ممكن يبقى Map أو List
        } else {
          return const Left(StatusRequest.serverfailure);
        }
      } catch (e) {
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }
}
