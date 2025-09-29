import 'package:dashboard/controller/user/cubit/user_cubit.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/data/data_sorse/remote/user/user_data.dart';
import 'package:dashboard/data/model/user_model.dart';
import 'package:dashboard/frontLayer/view/pages/user_history_page%20.dart';
import 'package:dashboard/frontLayer/view/widgets/user/user_history.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserDataTable extends StatelessWidget {
  final List<UserModel> users;

  const UserDataTable({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          return ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: MediaQuery.of(context).size.width - 100,
            ),
            child: DataTable(
              columnSpacing: 12.w,
              headingTextStyle: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
              dataTextStyle: TextStyle(fontSize: 13.sp),
              columns: const [
                DataColumn(label: Text("ID")),
                DataColumn(label: Text("Name")),
                DataColumn(label: Text("Email")),
                DataColumn(label: Text("Phone")),
                DataColumn(label: Text("Role")),
                DataColumn(label: Text("Created At")),
                DataColumn(label: Text("Actions")),
              ],
              rows: users.map((user) {
                return DataRow(
                  cells: [
                    DataCell(Text(user.userID?.toString() ?? "-")),
                    DataCell(Text(user.name ?? "-")),
                    DataCell(Text(user.email ?? "-")),
                    DataCell(Text(user.phone ?? "-")),
                    DataCell(Text(user.role?.toString() ?? "-")),
                    DataCell(Text(user.createdAt ?? "-")),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.edit,
                              color: Colors.green,
                              size: 20.sp,
                            ),
                            onPressed: () {
                              // TODO: Show edit user dialog
                            },
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.info,
                              color: Colors.blueAccent,
                              size: 20.sp,
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BlocProvider(
                                    create: (context) =>
                                        UserCubit(UserData(Crud())),
                                    child: UserHistoryPage(
                                      userId: user.userID!,
                                      userName: user.name ?? '',
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          IconButton(
                            icon: Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: 20.sp,
                            ),
                            onPressed: () {
                              // TODO: Delete user
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
