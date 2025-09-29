import 'package:dashboard/controller/user/cubit/user_cubit.dart';
import 'package:dashboard/data/model/user_history_model.dart';
import 'package:dashboard/frontLayer/view/widgets/user/user_history.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserHistoryPage extends StatefulWidget {
  final int userId;
  final String userName;

  const UserHistoryPage({
    super.key,
    required this.userId,
    required this.userName,
  });

  @override
  State<UserHistoryPage> createState() => _UserHistoryPageState();
}

class _UserHistoryPageState extends State<UserHistoryPage> {
  @override
  void initState() {
    super.initState();
    // ✅ Call only once when page opens
    context.read<UserCubit>().getUsersHistory(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.userName} History')),
      body: BlocBuilder<UserCubit, UserState>(
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserErorr) {
            return Center(child: Text('Error: ${state.erorr}'));
          }

          if (state is UserHistoryLoaded) {
            final histories = state.userHistory;

            if (histories.isEmpty) {
              return const Center(child: Text('No history available'));
            }

            return ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: histories.length,
              itemBuilder: (context, index) {
                final history = histories[index];

                final carBrand = (history.carBrand?.trim().isNotEmpty ?? false)
                    ? history.carBrand
                    : "Unknown";
                final carModel = (history.carModel?.trim().isNotEmpty ?? false)
                    ? history.carModel
                    : "Unknown";
                final startDate = history.startDate != null
                    ? history.startDate!.toString().split("T")[0]
                    : "N/A";
                final endDate = history.endDate != null
                    ? history.endDate!.toString().split("T")[0]
                    : "N/A";
                final totalPrice =
                    (history.totalPrice != null && history.totalPrice! > 0)
                    ? history.totalPrice.toString()
                    : "0";

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  child: ListTile(
                    title: Text('$carBrand $carModel'),
                    subtitle: Text('From: $startDate\nTo: $endDate'),
                    trailing: Text(
                      "\$$totalPrice",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                        color: Colors.green,
                      ),
                    ),
                    onTap: () {
                      UserHistory.showBookingDialog(context, [
                        history.toJson(),
                      ]);
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
