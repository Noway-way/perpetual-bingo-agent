import 'package:awra_agent/constants/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'users_model.dart';

class Users extends StackedView<UsersModel> {
  const Users({super.key});

  @override
  Widget builder(BuildContext context, UsersModel viewModel, Widget? child) {
    return ListView.builder(
      // shrinkWrap: true,
      itemCount: viewModel.tempData.length,
      itemBuilder:
          (context, index) => Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    viewModel.tempData[index]["to"].toString().isEmpty
                        ? viewModel.tempData[index]["from"].toString()
                        : viewModel.tempData[index]["to"].toString(),
                    style: AppTextSstyle.lgBold,
                  ),
                  Column(
                    children: [
                      Text(
                        'Balance',
                        style: AppTextSstyle.baseBold.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        viewModel.tempData[index]["amount"].toString(),
                        style: AppTextSstyle.lgBold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  @override
  UsersModel viewModelBuilder(BuildContext context) => UsersModel();
}
