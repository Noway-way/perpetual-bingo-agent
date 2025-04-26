import 'package:awra_agent/constants/app_colors.dart';
import 'package:awra_agent/constants/app_styles.dart';
import 'package:awra_agent/ui/widgets/loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget logo({Color? color}) {
  return Image.asset('assets/logo.png', color: color);
}

Widget loadingScreen() {
  return const Center(
    child: Loading(
      primaryColor: AppColors.primary,
      secondaryColor: AppColors.tertiary,
      size: 50,
    ),
  );
}

Widget buildElevatedButton({
  required context,
  required VoidCallback onPressed,
  required String label,
  required double width,
  TextStyle? lableStyle,
}) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: AppBorderRadius.medium),
      minimumSize: Size(width, 55),
    ),
    onPressed: onPressed,
    child: Text(label, style: lableStyle),
  );
}

Widget buildTextForm({
  required context,
  required TextEditingController controller,
  required String label,
  TextStyle? lableStyle,
  double? width,
  String? errorText,
  bool obscureText = false,
  String? suffixText,
  bool password = false,
  void Function(String)? onChanged,
  void Function(String)? onFieldSubmitted,
  void Function()? onPressed,
  List<TextInputFormatter>? inputFormatters,
  TextInputAction? textInputAction,
  String? Function(String?)? validator,
  TextInputType keyboardType = TextInputType.name,
}) {
  return SizedBox(
    width: width,
    height: 70,
    child: TextFormField(
      obscureText: obscureText,
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: lableStyle,
        errorText: errorText,
        suffixText: suffixText,
        suffixIcon:
            password
                ? IconButton(
                  onPressed: onPressed,
                  icon:
                      obscureText
                          ? const Icon(Icons.visibility)
                          : const Icon(Icons.visibility_off),
                )
                : null,
        border: OutlineInputBorder(borderRadius: AppBorderRadius.large),
      ),
      validator: validator,
    ),
  );
}
