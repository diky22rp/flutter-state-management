// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'package:flutter_state_management/features/provinces/provider/province_controller.dart';
// import 'package:flutter_state_management/features/provinces/widgets/province_list.dart';
// import 'package:flutter_state_management/features/provinces/widgets/province_loader.dart';

// class ProvincePage extends StatefulWidget {
//   const ProvincePage({super.key});

//   @override
//   State<ProvincePage> createState() => _ProvincePageState();
// }

// class _ProvincePageState extends State<ProvincePage> {
//   @override
//   Widget build(BuildContext context) {
//     final controller = context.watch<ProvinceController>();

//     return Scaffold(
//       appBar: AppBar(title: const Text('Indonesia Province')),

//       body: controller.isLoading
//           ? const Center(child: ProvinceLoader())
//           : controller.errorMessage != null
//           ? Center(
//               child: Text(
//                 controller.errorMessage!,
//                 style: const TextStyle(color: Colors.red),
//               ),
//             )
//           : const ProvinceList(),
//     );
//   }
// }
