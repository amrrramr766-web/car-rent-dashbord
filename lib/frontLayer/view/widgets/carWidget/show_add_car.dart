import 'package:dashboard/controller/car/cubit/car_cubit.dart';
import 'package:dashboard/data/model/car_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowAddCar {
  static void show(BuildContext context, CarCubit cubit, {CarModel? car}) {
    final brandController = TextEditingController(text: car?.brand ?? '');
    final modelController = TextEditingController(text: car?.model ?? '');
    final yearController = TextEditingController(text: car?.year ?? '');
    final priceController = TextEditingController(
      text: car?.pricePerDay.toString() ?? '',
    );
    final seatsController = TextEditingController(
      text: car?.seat.toString() ?? '',
    );
    final plateNumberController = TextEditingController(
      text: car?.plateNumber ?? '',
    );
    final gasController = TextEditingController(text: car?.gas ?? '');
    final gearController = TextEditingController(text: car?.gear ?? '');
    final imageUrlController = TextEditingController(text: car?.imageUrl ?? '');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r), // scaled radius
          ),
          title: Text(
            car == null ? "➕ Add New Car" : "✏️ Edit Car",
            style: TextStyle(fontSize: 20.sp), // scaled font
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField("Brand", brandController),
                _buildTextField("Model", modelController),
                _buildTextField(
                  "Year",
                  yearController,
                  keyboardType: TextInputType.number,
                ),
                _buildTextField(
                  "Seats",
                  seatsController,
                  keyboardType: TextInputType.number,
                ),
                _buildTextField("Plate Number", plateNumberController),
                _buildTextField("Gas", gasController),
                _buildTextField("Gear", gearController),
                _buildTextField("Image URL", imageUrlController),
                _buildTextField(
                  "Price/Day",
                  priceController,
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text("Cancel", style: TextStyle(fontSize: 16.sp)),
            ),
            ElevatedButton(
              onPressed: () {
                final brand = brandController.text;
                final model = modelController.text;
                final year = yearController.text;
                final price = double.tryParse(priceController.text) ?? 0;
                final seats = int.tryParse(seatsController.text) ?? 0;
                final plate = plateNumberController.text;
                final gas = gasController.text;
                final gear = gearController.text;
                final image = imageUrlController.text;

                final newCar = CarModel(
                  carId: car?.carId ?? 0,
                  brand: brand,
                  model: model,
                  year: year,
                  pricePerDay: price,
                  isAvailable: true,
                  imageUrl: image,
                  plateNumber: plate,
                  gas: gas,
                  gear: gear,
                  seat: seats,
                );

                if (car == null) {
                  cubit.addCar(newCar);
                } else {
                  cubit.updateCar(newCar);
                }

                Navigator.pop(ctx);
              },
              child: Text("Save", style: TextStyle(fontSize: 16.sp)),
            ),
          ],
        );
      },
    );
  }

  static Widget _buildTextField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 14.sp),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
        ),
      ),
    );
  }
}
