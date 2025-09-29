part of 'booking_cubit.dart';

@immutable
sealed class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

final class BookingInitial extends BookingState {}

final class BookingLoding extends BookingState {}

class BookingUpdated extends BookingState {}

final class BookingLoded extends BookingState {
  final List<BookingModel> bookingList;
  const BookingLoded(this.bookingList);
  List<Object> get props => [bookingList];
}

final class Bookingerorr extends BookingState {
  final String errorMessage;
  const Bookingerorr(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
