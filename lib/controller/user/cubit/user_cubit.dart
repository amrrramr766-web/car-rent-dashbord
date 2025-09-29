import 'package:bloc/bloc.dart';
import 'package:dashboard/data/data_sorse/remote/user/user_data.dart';
import 'package:dashboard/data/model/user_history_model.dart';
import 'package:dashboard/data/model/user_model.dart';
import 'package:meta/meta.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserData userData;
  UserCubit(this.userData) : super(UserInitial());

  Future<void> getAllUsers() async {
    emit(UserLoading());

    final result = await userData.getUsers();

    result.fold(
      (failure) {
        // 👇 failure is of type StatusRequest
        emit(UserErorr(erorr: failure.toString()));
      },
      (data) {
        try {
          // assuming your API returns a list of users
          final List<UserModel> users = (data as List)
              .map((json) => UserModel.fromJson(json))
              .toList();

          emit(UserLoaded(users: users));
        } catch (e) {
          emit(UserErorr(erorr: "Parsing error: $e"));
        }
      },
    );
  }

  Future<List<UserHistoryModel>> getUsersHistory(int id) async {
    emit(UserLoading());

    final result = await userData.getUsersHistory(id);
    print(result);

    return result.fold(
      (failure) {
        emit(UserErorr(erorr: failure.toString()));
        return <UserHistoryModel>[]; // return empty list on failure
      },
      (data) {
        try {
          final List<UserHistoryModel> users = (data as List)
              .map((json) => UserHistoryModel.fromJson(json))
              .toList();

          emit(UserHistoryLoaded(userHistory: users));
          return users; // <-- return here
        } catch (e) {
          emit(UserErorr(erorr: "Parsing error: $e"));
          return <UserHistoryModel>[]; // return empty list if parsing fails
        }
      },
    );
  }
}
