import 'package:awra_agent/ui/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:stacked/stacked.dart';

import 'start_up_viewmodel.dart';

class StartUpView extends StackedView<StartUpViewModel> {
  const StartUpView({super.key});

  @override
  Widget builder(
    BuildContext context,
    StartUpViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(body: loadingScreen());
  }

  @override
  StartUpViewModel viewModelBuilder(BuildContext context) => StartUpViewModel();

  @override
  void onViewModelReady(StartUpViewModel viewModel) => SchedulerBinding.instance
      .addPostFrameCallback((timeStamp) => viewModel.runStartupLogic());
}
