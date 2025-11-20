import 'dart:async';

import 'package:awra_agent/constants/app_colors.dart';
import 'package:awra_agent/constants/app_styles.dart';
// import 'package:awra_agent/models/branch.dart';
import 'package:awra_agent/ui/common/ui_helpers.dart';
// import 'package:awra_agent/ui/widgets/common/credit/credit.dart';
import 'package:awra_agent/ui/widgets/common/transactions/transactions.dart';
import 'package:awra_agent/ui/widgets/common/users/users.dart';
import 'package:awra_agent/ui/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import 'dashboard_viewmodel.dart';

class DashboardView extends StackedView<DashboardViewModel> {
  DashboardView({super.key});

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  final CameraPosition _addis = CameraPosition(
    target: LatLng(9.1450, 40.4897),
    zoom: 7,
  );

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    if (viewModel.isBusy) {
      return Scaffold(body: loadingScreen());
    } else {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: viewModel.logout,
            ),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        body:
            <Widget>[
              Padding(
                padding: const EdgeInsets.all(2.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: AppInsets.mediumAll,
                      child: RichText(
                        text: TextSpan(
                          text: 'Welcome back, ',
                          style: AppTextSstyle.lgBold.copyWith(
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: '${viewModel.data!.name} 👋',
                              style: AppTextSstyle.smMedium.copyWith(
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    verticalSpaceSmall,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Expanded(
                        //   child: Card(
                        //     color: AppColors.primary,
                        //     child: Padding(
                        //       padding: EdgeInsets.symmetric(
                        //         horizontal: 45,
                        //         vertical: 10,
                        //       ),
                        //       child: Column(
                        //         children: [
                        //           // Row(
                        //           //   mainAxisAlignment: MainAxisAlignment.center,
                        //           //   children: [
                        //           //     Text(
                        //           //       'Balance',
                        //           //       style: AppTextSstyle.baseBold.copyWith(
                        //           //         color: Colors.white,
                        //           //       ),
                        //           //     ),
                        //           //     horizontalSpaceSmall,
                        //           //     GestureDetector(
                        //           //       onTap: viewModel.setShowBalance,
                        //           //       child:
                        //           //           !viewModel.showBalance
                        //           //               ? Icon(
                        //           //                 Icons.visibility,
                        //           //                 color: Colors.white,
                        //           //               )
                        //           //               : Icon(
                        //           //                 Icons.visibility_off,
                        //           //                 color: Colors.white,
                        //           //               ),
                        //           //     ),
                        //           //   ],
                        //           // ),
                        //           // AnimatedCrossFade(
                        //           //   firstCurve: Curves.bounceInOut,
                        //           //   secondCurve: Curves.bounceOut,
                        //           //   sizeCurve: Curves.bounceInOut,
                        //           //   firstChild: Text(
                        //           //     NumberFormat.currency(
                        //           //       decimalDigits: 0,
                        //           //       symbol: '',
                        //           //     ).format(viewModel.data!.balance),
                        //           //     style: AppTextSstyle.xl2SemiBold.copyWith(
                        //           //       color: Colors.white,
                        //           //     ),
                        //           //   ),
                        //           //   secondChild: Text(
                        //           //     '*******',
                        //           //     style: AppTextSstyle.xl2SemiBold.copyWith(
                        //           //       color: Colors.white,
                        //           //     ),
                        //           //   ),
                        //           //   crossFadeState:
                        //           //       viewModel.showBalance
                        //           //           ? CrossFadeState.showFirst
                        //           //           : CrossFadeState.showSecond,
                        //           //   duration: const Duration(milliseconds: 300),
                        //           // ),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        Card(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 10,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Total Users',
                                  style: AppTextSstyle.baseBold,
                                ),
                                Text(
                                  '${viewModel.allUsers.length}',
                                  style: AppTextSstyle.xl2SemiBold,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Card(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 10,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Daily Users',
                                  style: AppTextSstyle.baseBold,
                                ),
                                Text(
                                  '${viewModel.activeUsers.length}',
                                  style: AppTextSstyle.xl2SemiBold,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Users(),
                    Transactions(),
                  ],
                ),
              ),
              viewModel.allUsers.isEmpty
                  ? Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person,
                            color: AppColors.primary,
                            size: 50,
                          ),
                          Center(
                            child: Text(
                              'Your users will show up here once you create some',
                              textAlign: TextAlign.center,
                              style: AppTextSstyle.baseRegular.copyWith(
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  : Users(),
              Stack(
                children: [
                  GoogleMap(
                    mapType: MapType.normal,
                    initialCameraPosition: _addis,
                    onMapCreated: (GoogleMapController controller) {
                      _controller.complete(controller);
                    },
                    // markers:
                    //     viewModel.allUsers.isNotEmpty
                    //         ? viewModel.allUsers
                    //             .where(
                    //               (element) =>
                    //                   element.branches != null &&
                    //                   element.branches?.containsKey(
                    //                         'location',
                    //                       ) ==
                    //                       true,
                    //             )
                    //             .map(
                    //               (user) => Marker(
                    //                 markerId: MarkerId(user.username!),
                    //                 position: LatLng(
                    //                   user.branches?['location']['latitude'],
                    //                   user.branches?['location']['longitude'],
                    //                 ),
                    //                 onTap: () {
                    //                   ScaffoldMessenger.of(
                    //                     context,
                    //                   ).removeCurrentSnackBar();
                    //                   ScaffoldMessenger.of(
                    //                     context,
                    //                   ).showSnackBar(
                    //                     SnackBar(
                    //                       content: Center(
                    //                         child: Text(
                    //                           '${user.username}.${user.branches?['name'] ?? 'No address provided'}',
                    //                         ),
                    //                       ),
                    //                     ),
                    //                   );
                    //                 },
                    //               ),
                    //             )
                    //             .toSet()
                    //         : {},
                  ),

                  // Card(
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(8.0),
                  //     child: Text(
                  //       viewModel.allUsers
                  //           .where((element) => element.branches != null)
                  //           .length
                  //           .toString(),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ][viewModel.selectedIndex],
        floatingActionButton:
            viewModel.selectedIndex != 2
                ? SpeedDial(
                  icon: Icons.add,
                  activeIcon: Icons.close,
                  spacing: 3,
                  childPadding: const EdgeInsets.all(5),
                  spaceBetweenChildren: 4,

                  onOpen: () => debugPrint('OPENING DIAL'),
                  onClose: () => debugPrint('DIAL CLOSED'),
                  // useRotationAnimation: useRAnimation,
                  tooltip: 'Open Speed Dial',
                  heroTag: 'speed-dial-hero-tag',
                  // foregroundColor: Colors.black,
                  // backgroundColor: Colors.white,
                  // activeForegroundColor: Colors.red,
                  // activeBackgroundColor: Colors.blue,
                  elevation: 8.0,
                  animationCurve: Curves.elasticInOut,
                  isOpenOnStart: false,

                  children: [
                    // SpeedDialChild(
                    //   child: const Icon(Icons.add_card),
                    //   backgroundColor: Colors.deepOrange,
                    //   foregroundColor: Colors.white,
                    //   label: 'Send Credit',
                    //   onTap: viewModel.sendCredit,
                    // ),
                    SpeedDialChild(
                      child: const Icon(Icons.person_add),
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      label: 'Create user',
                      visible: true,
                      onTap: viewModel.createUser,
                    ),
                  ],
                )
                : null,
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Users'),
            // NavigationDestination(icon: Icon(Icons.map), label: 'Map'),
          ],
          onDestinationSelected: viewModel.selectDestination,
          selectedIndex: viewModel.selectedIndex,
        ),
      );
    }
  }

  @override
  DashboardViewModel viewModelBuilder(BuildContext context) =>
      DashboardViewModel();

  @override
  void onViewModelReady(DashboardViewModel viewModel) {
    viewModel.getCroupiers();
    viewModel.getActiveCroupiers();
    // print(viewModel.allUsers);
    super.onViewModelReady(viewModel);
  }
}
