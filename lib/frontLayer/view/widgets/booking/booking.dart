import 'package:dashboard/controller/booking/cubit/booking_cubit.dart';
import 'package:dashboard/data/model/booking_model.dart';
import 'package:dashboard/frontLayer/view/widgets/booking/show_states_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class BookingsTable extends StatelessWidget {
  final List<BookingModel> bookings;
  const BookingsTable({required this.bookings, super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookingCubit>();
    final dateFormat = DateFormat('yyyy-MM-dd');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              constraints: BoxConstraints(
                minWidth: MediaQuery.of(context).size.width - 100,
              ),
              child: DataTable(
                columns: const [
                  DataColumn(label: Text("Booking ID")),
                  DataColumn(label: Text("User")),
                  DataColumn(label: Text("Car")),
                  DataColumn(label: Text("Start Date")),
                  DataColumn(label: Text("End Date")),
                  DataColumn(label: Text("Status")),
                  DataColumn(label: Text("created At")),
                  DataColumn(label: Text("Action")),
                ],
                rows: bookings.map((b) {
                  return DataRow(
                    cells: [
                      DataCell(Text(b.bookingID.toString())),
                      DataCell(Text(b.fullName)),
                      DataCell(Text("${b.brand} ${b.model} (${b.year})")),
                      DataCell(
                        Text(dateFormat.format(b.startDate)),
                      ), // or format it nicely
                      DataCell(Text(dateFormat.format(b.endDate))),
                      DataCell(Text(b.status.toString())),
                      DataCell(Text(dateFormat.format(b.createdAt))),
                      DataCell(
                        IconButton(
                          onPressed: () {
                            ShowStatesDialog.show(
                              bookingId: b.bookingID,
                              cubit: cubit,
                              context: context,
                            );
                          },
                          icon: const Icon(
                            Icons.assignment_turned_in,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
