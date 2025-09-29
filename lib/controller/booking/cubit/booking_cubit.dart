import 'package:bloc/bloc.dart';
import 'package:dashboard/data/data_sorse/remote/booking/booking_data.dart';
import 'package:dashboard/data/model/booking_model.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final BookingData bookingData;
  BookingCubit(this.bookingData) : super(BookingInitial());

  List<BookingModel> bookings = [];
  String currentStatus = ""; // 👈 هذا المتغير مهم

  Future<void> getAllBooking() async {
    print("🔹 getAllBooking called");
    emit(BookingLoding());

    var response = await bookingData.getBooking();

    response.fold(
      (failure) {
        print("❌ getAllBooking failed: $failure");
        emit(Bookingerorr(failure.toString()));
      },
      (data) {
        bookings = data;
        print("✅ getAllBooking success: ${bookings.length} bookings loaded");
        emit(BookingLoded(bookings));
      },
    );
  }

  Future<void> updateBooking(int bookingid, String status) async {
    print(
      "🔹 updateBooking called for bookingID=$bookingid with status=$status",
    );
    emit(BookingLoding());

    var response = await bookingData.updateStatus(bookingid, status);

    response.fold(
      (failure) {
        print("❌ updateBooking failed: $failure");
        emit(Bookingerorr(failure.toString()));
      },
      (success) async {
        if (success) {
          print(
            "✅ updateBooking success, reloading bookings for status=$currentStatus",
          );
          if (currentStatus.isNotEmpty) {
            await getAllBookingByStatus(currentStatus);
          } else {
            await getAllBooking();
          }
        } else {
          print("⚠️ updateBooking returned false");
          emit(Bookingerorr("Failed to update booking status"));
        }
      },
    );
  }

  Future<void> getAllBookingByStatus(String status) async {
    currentStatus = status; // 👈 حفظ الحالة
    print("🔹 getAllBookingByStatus called for status=$status");
    emit(BookingLoding());

    try {
      final response = await bookingData.getBookingByStatus(status);

      response.fold(
        (failure) {
          print("❌ getAllBookingByStatus failed: $failure");
          emit(Bookingerorr(failure.toString()));
        },
        (data) {
          bookings = data;
          print(
            "✅ getAllBookingByStatus success: ${bookings.length} bookings loaded",
          );
          emit(BookingLoded(bookings));
        },
      );
    } catch (e, stack) {
      print("🔥 Unexpected error in getAllBookingByStatus: $e\n$stack");
      emit(Bookingerorr("Unexpected error: $e"));
    }
  }
}
