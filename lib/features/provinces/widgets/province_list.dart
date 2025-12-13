// import 'package:flutter/material.dart';
// import 'package:flutter_state_management/features/provinces/provider/province_controller.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_state_management/features/provinces/widgets/province_item.dart';

// class ProvinceList extends StatelessWidget {
//   const ProvinceList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = context.watch<ProvinceController>();
//     final provinceList = controller.provinces;

//     if (provinceList.isEmpty && !controller.isLoading) {
//       return Center(
//         child: Text(
//           'No province found',
//           style: Theme.of(context).textTheme.bodyMedium,
//         ),
//       );
//     }

//     return Column(
//       children: [
//         FilledButton(
//           onPressed: controller.getProvinces,
//           child: Text('Refresh Data'),
//         ),
//         Expanded(
//           child: ListView.separated(
//             padding: EdgeInsets.all(16),
//             itemCount: provinceList.length,
//             separatorBuilder: (context, index) => SizedBox(height: 16),
//             itemBuilder: (context, index) =>
//                 ProvinceItem(province: provinceList[index]),
//           ),
//         ),
//       ],
//     );
//   }
// }
