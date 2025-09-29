class UserHistoryModel {
  int? userID;
  String? fullName;
  String? email;
  int? bookingID;
  String? carBrand;
  String? carModel;
  String? startDate;
  String? endDate;
  double? totalPrice; // ✅ was int
  int? paymentID;
  double? amount; // ✅ was int
  String? paymentDate;
  String? paymentMethod;
  String? paymentStatus;

  UserHistoryModel({
    this.userID,
    this.fullName,
    this.email,
    this.bookingID,
    this.carBrand,
    this.carModel,
    this.startDate,
    this.endDate,
    this.totalPrice,
    this.paymentID,
    this.amount,
    this.paymentDate,
    this.paymentMethod,
    this.paymentStatus,
  });

  UserHistoryModel.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    fullName = json['fullName'];
    email = json['email'];
    bookingID = json['bookingID'];
    carBrand = json['carBrand'];
    carModel = json['carModel'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    totalPrice = (json['totalPrice'] != null)
        ? double.tryParse(json['totalPrice'].toString())
        : null; // ✅ safe parse
    paymentID = json['paymentID'];
    amount = (json['amount'] != null)
        ? double.tryParse(json['amount'].toString())
        : null; // ✅ safe parse
    paymentDate = json['paymentDate'];
    paymentMethod = json['paymentMethod'];
    paymentStatus = json['paymentStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userID'] = userID;
    data['fullName'] = fullName;
    data['email'] = email;
    data['bookingID'] = bookingID;
    data['carBrand'] = carBrand;
    data['carModel'] = carModel;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['totalPrice'] = totalPrice;
    data['paymentID'] = paymentID;
    data['amount'] = amount;
    data['paymentDate'] = paymentDate;
    data['paymentMethod'] = paymentMethod;
    data['paymentStatus'] = paymentStatus;
    return data;
  }
}
