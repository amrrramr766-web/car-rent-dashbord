import 'package:dashboard/controller/car/cubit/car_cubit.dart';
import 'package:dashboard/core/class/crud.dart';
import 'package:dashboard/data/data_sorse/remote/car/car_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class _ChartData {
  final String car;
  final int count;
  _ChartData(this.car, this.count);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CarCubit(CarData(Crud()))..fetchCars(),
      child: BlocBuilder<CarCubit, CarState>(
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is CarLoding) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CarLoded) {
            // Count cars per brand
            final Map<String, int> brandCounts = {};
            for (var car in state.cars) {
              brandCounts[car.model] = (brandCounts[car.model] ?? 0) + 1;
            }

            final chartData = brandCounts.entries
                .map((entry) => _ChartData(entry.key, entry.value))
                .toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "📊 Dashboard Overview",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: SfCircularChart(
                    title: ChartTitle(text: "Car Rentals Distribution"),
                    legend: Legend(isVisible: true),
                    series: <CircularSeries>[
                      PieSeries<_ChartData, String>(
                        dataSource: chartData,
                        xValueMapper: (_ChartData data, _) => data.car,
                        yValueMapper: (_ChartData data, _) => data.count,
                        dataLabelSettings: DataLabelSettings(isVisible: true),
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else if (state is CarError) {
            return Center(child: Text(state.errorMessage));
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
