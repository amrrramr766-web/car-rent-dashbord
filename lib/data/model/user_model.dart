class UserModel {
  int? userID;
  String? name;
  String? email;
  String? password;
  String? phone;
  int? role;
  String? createdAt;

  UserModel({
    this.userID,
    this.name,
    this.email,
    this.password,
    this.phone,
    this.role,
    this.createdAt,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    role = json['role'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userID'] = this.userID;
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['role'] = this.role;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
