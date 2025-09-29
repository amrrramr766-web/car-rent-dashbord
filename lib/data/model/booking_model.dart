import 'package:equatable/equatable.dart';

enum BookingStatus { pending, confirmed, cancelled, completed }

class BookingModel extends Equatable {
  final int bookingID;
  final int userID;
  final int carID;
  final double totalPrice;
  final String status; // raw int from DB
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  final String fullName;
  final String brand;
  final String model;
  final String year;

  BookingModel({
    required this.bookingID,
    required this.userID,
    required this.carID,
    required this.totalPrice,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.fullName,
    required this.brand,
    required this.model,
    required this.year,
  });

  /// Convert int -> enum safely

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      bookingID: json['bookingID'] ?? 0,
      userID: json['userID'] ?? 0,
      carID: json['carID'] ?? 0,
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      status: json['status'] ?? 0,
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      createdAt: DateTime.parse(json['createdAt']),
      fullName: json['fullName'] ?? '',
      brand: json['brand']?.toString().trim() ?? '',
      model: json['model']?.toString().trim() ?? '',
      year: json['year']?.toString().trim() ?? '',
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    bookingID,
    userID,
    carID,
    totalPrice,
    status, // raw int from DB
    startDate,
    endDate,
    createdAt,
    fullName,
    brand,
    model,
    year,
  ];
}
