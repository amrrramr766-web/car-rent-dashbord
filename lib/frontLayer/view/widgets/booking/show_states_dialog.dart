import 'package:dashboard/controller/booking/cubit/booking_cubit.dart';
import 'package:dashboard/controller/car/cubit/car_cubit.dart';
import 'package:dashboard/data/model/booking_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowStatesDialog {
  /// Show the dialog and return the selected status
  static Future<BookingStatus?> show({
    required BuildContext context,
    required BookingCubit cubit,
    required int bookingId,
    BookingStatus? initial,
  }) {
    BookingStatus? selectedStatus = initial;

    return showDialog<BookingStatus>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                "Update Booking Status",
                style: TextStyle(fontSize: 18.sp),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text("Status: ", style: TextStyle(fontSize: 14.sp)),
                      SizedBox(width: 10.w),
                      DropdownButton<BookingStatus>(
                        value: selectedStatus,
                        hint: Text(
                          "Select Status",
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        items: BookingStatus.values.map((status) {
                          return DropdownMenuItem<BookingStatus>(
                            value: status,
                            child: Text(
                              status.toString().split('.').last,
                              style: TextStyle(fontSize: 14.sp),
                            ),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          setState(() {
                            selectedStatus = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text('Cancel', style: TextStyle(fontSize: 14.sp)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (selectedStatus != null) {
                      final statusString = selectedStatus!
                          .toString()
                          .split('.')
                          .last;
                      cubit.updateBooking(bookingId, statusString);
                      Navigator.pop(ctx, selectedStatus);
                    }
                  },
                  child: Text('Save', style: TextStyle(fontSize: 14.sp)),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
