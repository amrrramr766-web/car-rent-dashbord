import 'package:dashboard/controller/booking/cubit/booking_cubit.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/data/data_sorse/remote/booking/booking_data.dart';
import 'package:dashboard/frontLayer/view/widgets/booking/booking.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingsPageStatus extends StatelessWidget {
  final String stuts;
  const BookingsPageStatus({super.key, required this.stuts});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BookingCubit(BookingData(Crud()))..getAllBookingByStatus(stuts),
      child: Scaffold(
        appBar: AppBar(title: const Text("📅 Manage Bookings")),
        body: BlocBuilder<BookingCubit, BookingState>(
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is BookingLoding) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is BookingLoded) {
              return BookingsTable(bookings: state.bookingList);
            } else if (state is Bookingerorr) {
              return Center(child: Text("Error: ${state.errorMessage}"));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
