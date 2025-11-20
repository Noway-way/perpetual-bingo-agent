// import 'package:awra_agent/app/app.locator.dart';
// import 'package:awra_agent/constants/app_styles.dart';
// import 'package:awra_agent/services/user_service.dart';
// import 'package:flutter/material.dart';

// class Credit extends StatefulWidget {
//   const Credit({required this.name, super.key});
//   final String name;
//   @override
//   State<Credit> createState() => _CreditState();
// }

// final _userService = locator<UserService>();

// class _CreditState extends State<Credit> {
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: _userService.streamUserCredit(
//         croupierId: widget.name.split('.')[0],
//         branchId: widget.name.split('.')[1],
//       ),
//       builder: (context, snapsshots) {
//         return snapsshots.connectionState == ConnectionState.waiting
//             ? Text('loading...')
//             : snapsshots.data == null
//             ? Text('No data')
//             : Column(
//               children: [
//                 Text(
//                   'Balance',
//                   style: AppTextSstyle.baseBold.copyWith(color: Colors.grey),
//                 ),
//                 Text(
//                   (snapsshots.data?.availableCredit ?? 0).toString(),
//                   style: AppTextSstyle.lgBold,
//                 ),
//               ],
//             );
//       },
//     );
//   }
// }
