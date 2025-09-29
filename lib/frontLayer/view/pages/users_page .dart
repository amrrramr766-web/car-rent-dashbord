import 'package:dashboard/controller/user/cubit/user_cubit.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/data/data_sorse/remote/user/user_data.dart';
import 'package:dashboard/frontLayer/view/widgets/user/user_data_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserCubit(UserData(Crud()))..getAllUsers(),
      child: Builder(
        builder: (context) {
          // new context has access to CarCubit
          return Scaffold(
            appBar: AppBar(
              title: Row(
                children: const [
                  Icon(Icons.person), // أيقونة الشخص
                  SizedBox(width: 8), // مسافة بين الأيقونة والنص
                  Text("Manage User"), // النص
                ],
              ),
              centerTitle: true, // لو تحب تجعل العنوان في الوسط
            ),
            body: BlocBuilder<UserCubit, UserState>(
              buildWhen: (previous, current) => previous != current,
              builder: (context, state) {
                if (state is UserLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is UserLoaded) {
                  return UserDataTable(users: state.users);
                } else if (state is UserErorr) {
                  return Center(child: Text("Error: ${state.erorr}"));
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          );
        },
      ),
    );
  }
}
