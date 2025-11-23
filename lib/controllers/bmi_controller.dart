import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BmiController extends GetxController {
  final tinggiController = TextEditingController();
  final beratController = TextEditingController();

  var height = ''.obs;
  var weight = ''.obs;
  var bmi = 0.0.obs;
  var category = ''.obs;

  void hitungBMI() {
    height.value = tinggiController.text;
    weight.value = beratController.text;

    if (height.value.isNotEmpty && weight.value.isNotEmpty) {
      double h = double.tryParse(height.value) ?? 0;
      double w = double.tryParse(weight.value) ?? 0;

      bmi.value = w / (h * h);
      print(bmi.value);

      if (bmi.value < 18.5) {
        category.value = 'Underweight';
      } else if (bmi.value >= 18.5 && bmi.value <= 22.9) {
        category.value = 'Ideal';
      } else if (bmi.value > 22.9 && bmi.value < 24.9) {
        category.value = 'Overweight';
      } else if (bmi.value > 24.9 && bmi.value < 29.9) {
        category.value = 'Obesitas 1';
      } else if (bmi.value > 29.9) {
        category.value = 'Obesitas 2';
      } else {
        category.value = 'Tidak Valid';
      }
    }
  }

  void reset() {
    beratController.clear();
    tinggiController.clear();
    category.value = '';
  }
}
