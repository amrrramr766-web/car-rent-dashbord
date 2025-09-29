part of 'user_cubit.dart';

@immutable
sealed class UserState {}

final class UserInitial extends UserState {}

final class UserLoading extends UserState {}

final class UserLoaded extends UserState {
  final List<UserModel> users;
  UserLoaded({required this.users});
}

final class UserHistoryLoaded extends UserState {
  final List<UserHistoryModel> userHistory;
  UserHistoryLoaded({required this.userHistory});
}

final class UserErorr extends UserState {
  final String erorr;
  UserErorr({required this.erorr});
}
