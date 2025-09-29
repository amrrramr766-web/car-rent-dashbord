import 'package:dartz/dartz.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/core/class/states_request.dart';
import 'package:dashboard/data/model/booking_model.dart';
import 'package:dashboard/link_api.dart';

class BookingData {
  final Crud crud;
  BookingData(this.crud);

  /// أضف حجز جديد
  Future<Either<StatusRequest, int>> addBooking({
    required int userId,
    required int carID,
    required double totalPrice,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    String startDateStr = startDate.toIso8601String();
    String endDateStr = endDate.toIso8601String();

    var response = await crud.postData(LinkApi.getAllBooking, {
      "userID": userId,
      "carID": carID,
      "totalPrice": totalPrice,
      "status": 0,
      "startDate": startDateStr,
      "endDate": endDateStr,
    });

    return response.fold((l) => Left(l), (r) {
      print("Response from server: $r");
      int bookingId = r['bookingID'];
      return Right(bookingId);
    });
  }

  Future<Either<StatusRequest, List<BookingModel>>> getBooking() async {
    var response = await crud.getData(LinkApi.getAllBooking);

    return response.fold((l) => Left(l), (r) {
      print("Response from server: $r"); // see the response
      List<BookingModel> bookingList = (r as List)
          .map((json) => BookingModel.fromJson(json))
          .toList();
      return Right(bookingList);
    });
  }

  Future<Either<StatusRequest, List<BookingModel>>> getBookingByStatus(
    String status,
  ) async {
    var response = await crud.getData(
      '${LinkApi.getAllBookingByStatus}$status',
    );

    return response.fold((l) => Left(l), (r) {
      print("Response from server: $r"); // see the response
      List<BookingModel> bookingList = (r as List)
          .map((json) => BookingModel.fromJson(json))
          .toList();
      return Right(bookingList);
    });
  }

  Future<Either<StatusRequest, bool>> updateStatus(
    int bookingId,
    String status,
  ) async {
    // Send the status as a raw JSON string
    var response = await crud.putDataRaw(
      LinkApi.updateBookingStatus(bookingId),
      '"$status"', // ⬅ raw JSON string
    );

    return response.fold((l) => Left(l), (r) {
      print("Response from server: $r");
      return const Right(true); // success
    });
  }
}
