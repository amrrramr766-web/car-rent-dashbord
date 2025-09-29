import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserHistory {
  static final DateFormat dateFormat = DateFormat('yyyy-MM-dd');

  static void showBookingDialog(BuildContext context, List userHitory) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Booking Details'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: userHitory.map((booking) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRow('Booking ID', booking['bookingID']),
                    _buildRow(
                      'Car',
                      '${booking['carBrand']} ${booking['carModel']}',
                    ),
                    _buildRow(
                      'Start Date',
                      booking['startDate'] is DateTime
                          ? dateFormat.format(booking['startDate'])
                          : booking['startDate'].toString().split('T')[0],
                    ),
                    _buildRow(
                      'End Date',
                      booking['endDate'] is DateTime
                          ? dateFormat.format(booking['endDate'])
                          : booking['endDate'].toString().split('T')[0],
                    ),
                    _buildRow('Total Price', '\$${booking['totalPrice']}'),
                    _buildRow('Payment ID', booking['paymentID']),
                    _buildRow('Amount', '\$${booking['amount']}'),
                    _buildRow(
                      'Payment Date',
                      booking['paymentDate'] ?? 'Not Paid',
                    ),
                    _buildRow(
                      'Payment Method',
                      booking['paymentMethod'] ?? '-',
                    ),
                    _buildRow(
                      'Payment Status',
                      booking['paymentStatus'] ?? 'Pending',
                    ),

                    const Divider(), // separate bookings
                  ],
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  static Widget _buildRow(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              '$title:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(flex: 5, child: Text(value.toString())),
        ],
      ),
    );
  }
}
