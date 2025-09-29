import 'package:dashboard/frontLayer/view/widgets/carWidget/show_add_car.dart';
import 'package:flutter/material.dart';
import 'package:dashboard/data/model/car_model.dart';
import 'package:dashboard/controller/car/cubit/car_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarDataTableWidget extends StatelessWidget {
  final List<CarModel> cars;

  const CarDataTableWidget({super.key, required this.cars});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CarCubit>();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth:
              MediaQuery.of(context).size.width - 100, // ✅ Fill screen width
        ),
        child: DataTable(
          columnSpacing: 12.w, // responsive spacing
          headingTextStyle: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
          ),
          dataTextStyle: TextStyle(fontSize: 15.sp),
          columns: const [
            DataColumn(label: Text("ID")),
            DataColumn(label: Text("Brand")),
            DataColumn(label: Text("Model")),
            DataColumn(label: Text("Year")),
            DataColumn(label: Text("Seats")),
            DataColumn(label: Text("Plate Number")),
            DataColumn(label: Text("Gas")),
            DataColumn(label: Text("Gear")),
            DataColumn(label: Text("Image URL")),
            DataColumn(label: Text("Price/Day")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("Delete")),
            DataColumn(label: Text("Update")),
          ],
          rows: cars.map((car) {
            return DataRow(
              cells: [
                DataCell(Text(car.carId.toString())),
                DataCell(Text(car.brand)),
                DataCell(Text(car.model)),
                DataCell(Text(car.year)),
                DataCell(Text(car.seat.toString())),
                DataCell(Text(car.plateNumber)),
                DataCell(Text(car.gas)),
                DataCell(Text(car.gear)),
                DataCell(
                  SizedBox(
                    width: 150.w, // ✅ fixed width for long URLs
                    child: Text(
                      car.imageUrl,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.sp),
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    "\$${car.pricePerDay}",
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
                DataCell(
                  Text(
                    car.isAvailable ? "Available" : "Rented",
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
                DataCell(
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red, size: 20.sp),
                    onPressed: () async {
                      await cubit.deleteCar(car.carId);
                    },
                  ),
                ),
                DataCell(
                  IconButton(
                    icon: Icon(
                      Icons.edit_note,
                      color: Colors.green,
                      size: 20.sp,
                    ),
                    onPressed: () {
                      ShowAddCar.show(context, cubit, car: car);
                    },
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
