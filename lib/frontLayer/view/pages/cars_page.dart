import 'package:dashboard/controller/car/cubit/car_cubit.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/data/data_sorse/remote/car/car_data.dart';
import 'package:dashboard/frontLayer/view/widgets/carWidget/car_data_table.dart';
import 'package:dashboard/frontLayer/view/widgets/carWidget/show_add_car.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CarsPage extends StatelessWidget {
  const CarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CarCubit(CarData(Crud()))..fetchCars(),
      child: Builder(
        builder: (context) {
          // new context has access to CarCubit
          return Scaffold(
            appBar: AppBar(title: const Text("🚘 Manage Cars")),
            body: BlocBuilder<CarCubit, CarState>(
              buildWhen: (previous, current) => previous != current,
              builder: (context, state) {
                if (state is CarLoding) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CarLoded) {
                  return CarDataTableWidget(cars: state.cars);
                } else if (state is CarError) {
                  return Center(child: Text("Error: ${state.errorMessage}"));
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                final cubit = context.read<CarCubit>(); // <- works now
                ShowAddCar.show(context, cubit, car: null);
              },
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
