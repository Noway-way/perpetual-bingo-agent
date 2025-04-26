import 'package:awra_agent/constants/app_colors.dart';
import 'package:awra_agent/constants/app_styles.dart';
import 'package:awra_agent/ui/common/ui_helpers.dart';
import 'package:awra_agent/ui/widgets/common/credit/credit.dart';
import 'package:awra_agent/ui/widgets/common/transactions/transactions.dart';
import 'package:awra_agent/ui/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import 'dashboard_viewmodel.dart';

class DashboardView extends StackedView<DashboardViewModel> {
  const DashboardView({super.key});

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    return viewModel.isBusy || viewModel.data == null
        ? Scaffold(body: loadingScreen())
        : Scaffold(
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
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: AppInsets.mediumAll,
                        child: RichText(
                          text: TextSpan(
                            text: 'Welcome back, ',
                            style: AppTextSstyle.xl2Bold.copyWith(
                              color: Colors.black,
                            ),
                            children: [
                              TextSpan(
                                text: '${viewModel.data!.name} 👋',
                                style: AppTextSstyle.lgRegular.copyWith(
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
                          Expanded(
                            child: Card(
                              color: AppColors.primary,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 45,
                                  vertical: 10,
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Balance',
                                          style: AppTextSstyle.baseBold
                                              .copyWith(color: Colors.white),
                                        ),
                                        horizontalSpaceSmall,
                                        GestureDetector(
                                          onTap: viewModel.setShowBalance,
                                          child:
                                              !viewModel.showBalance
                                                  ? Icon(
                                                    Icons.visibility,
                                                    color: Colors.white,
                                                  )
                                                  : Icon(
                                                    Icons.visibility_off,
                                                    color: Colors.white,
                                                  ),
                                        ),
                                      ],
                                    ),
                                    AnimatedCrossFade(
                                      firstCurve: Curves.bounceInOut,
                                      secondCurve: Curves.bounceOut,
                                      sizeCurve: Curves.bounceInOut,
                                      firstChild: Text(
                                        NumberFormat.currency(
                                          decimalDigits: 0,
                                          symbol: '',
                                        ).format(viewModel.data!.balance),
                                        style: AppTextSstyle.xl2SemiBold
                                            .copyWith(color: Colors.white),
                                      ),
                                      secondChild: Text(
                                        '*******',
                                        style: AppTextSstyle.xl2SemiBold
                                            .copyWith(color: Colors.white),
                                      ),
                                      crossFadeState:
                                          viewModel.showBalance
                                              ? CrossFadeState.showFirst
                                              : CrossFadeState.showSecond,
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                    ),
                                  ],
                                ),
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
                                    'Total Users',
                                    style: AppTextSstyle.baseBold,
                                  ),
                                  Text(
                                    '${viewModel.data!.users.length}',
                                    style: AppTextSstyle.xl2SemiBold,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Transactions(),
                    ],
                  ),
                ),
                viewModel.data!.users.values.isEmpty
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
                    : ListView.builder(
                      // shrinkWrap: true,
                      itemCount: viewModel.data!.users.values.length,
                      itemBuilder:
                          (context, index) => Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    viewModel.data!.users.values.elementAt(
                                      index,
                                    ),
                                    style: AppTextSstyle.lgBold,
                                  ),
                                  Credit(
                                    name: viewModel.data!.users.values
                                        .elementAt(index),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    ),
              ][viewModel.selectedIndex],
          floatingActionButton: SpeedDial(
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
              SpeedDialChild(
                child: const Icon(Icons.add_card),
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                label: 'Send Credit',
                onTap: viewModel.sendCredit,
              ),
              SpeedDialChild(
                child: const Icon(Icons.person_add),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                label: 'Create user',
                visible: true,
                onTap: viewModel.createUser,
              ),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.person), label: 'Users'),
            ],
            onDestinationSelected: viewModel.selectDestination,
            selectedIndex: viewModel.selectedIndex,
          ),
        );
  }

  @override
  DashboardViewModel viewModelBuilder(BuildContext context) =>
      DashboardViewModel();

  @override
  void onViewModelReady(DashboardViewModel viewModel) async {
    await viewModel.getUser();
    super.onViewModelReady(viewModel);
  }
}
