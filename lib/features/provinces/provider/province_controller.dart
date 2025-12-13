// import 'package:flutter/material.dart';
// import 'package:flutter_state_management/data/models/province_response.dart';
// import 'package:flutter_state_management/data/repositories/province_repository.dart';

// class ProvinceController extends ChangeNotifier {
//   final ProvinceRepository provinceRepository;

//   ProvinceController(this.provinceRepository) {
//     getProvinces();
//   }

//   bool isLoading = false;

//   List<ProvinceResponse> provinces = [];
//   String? errorMessage;

//   Future<void> getProvinces() async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();

//     try {
//       provinces = await provinceRepository.getProvince();
//     } catch (e) {
//       errorMessage = e.toString();
//     }
//     isLoading = false;
//     notifyListeners();
//   }
// }
