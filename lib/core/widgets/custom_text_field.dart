import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_theme.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final bool? autofocus;
  final String? labelText;
  final String? hintText;
  final double? textFontSize;
  final double? textHeight;
  final TextInputType keyboardType;
  final int? maxLines;
  final int? minLines;
  final bool obscureText;
  final TextInputAction textInputAction;
  final FormFieldValidator<String>? validator; // Add this line
  final ValueChanged<String>? onChanged;
  final bool? isEnabled;
  final String? initValue;
  final Widget? prefixIcon;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double? contentPaddingHorizontal;
  final double? contentPaddingVertical;
  final double? borderRadius;

  const CustomTextField({
    super.key,
    this.controller,
    this.autofocus,
    this.labelText,
    this.hintText,
    this.textFontSize,
    this.textHeight,
    this.keyboardType = TextInputType.text,
    this.maxLines,
    this.minLines,
    this.obscureText = false,
    this.textInputAction = TextInputAction.done,
    this.validator,
    this.onChanged,
    this.isEnabled,
    this.initValue,
    this.prefixIcon,
    this.onTap,
    this.backgroundColor,
    this.contentPaddingHorizontal,
    this.contentPaddingVertical,
    this.borderRadius,
  });

  @override
  TextFieldWidgetState createState() => TextFieldWidgetState();
}

class TextFieldWidgetState extends State<CustomTextField> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder _defaultBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.formFieldColor, width: 1.0),
      borderRadius: BorderRadius.circular(
          widget.borderRadius ?? AppSpacing.fullRoundedBorderRadius),
    );
    return TextFormField(
      onTap: widget.onTap,
      mouseCursor: MouseCursor.uncontrolled,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      enabled: widget.isEnabled ?? true,
      autofocus: widget.autofocus ?? false,
      initialValue: widget.initValue,
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      textAlignVertical: TextAlignVertical.center,
      validator: widget.validator,
      style: TextStyle(
        color: AppColors.textPrimary,
        height: widget.textHeight,
        fontSize: widget.textFontSize ??
            AppTextTheme.lightTextTheme.bodySmall!.fontSize,
      ),
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      obscureText: widget.obscureText && !_isPasswordVisible,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        filled: widget.backgroundColor != null ? true : false,
        fillColor: widget.backgroundColor,
        prefixIcon: widget.prefixIcon,
        contentPadding: EdgeInsets.symmetric(
          horizontal: widget.contentPaddingHorizontal ?? AppSpacing.medium,
          vertical: widget.contentPaddingVertical ?? AppSpacing.medium,
        ),
        border: _defaultBorder,
        focusedBorder: _defaultBorder,
        disabledBorder: _defaultBorder,
        enabledBorder: _defaultBorder,
        errorBorder: _defaultBorder.copyWith(
          borderSide: const BorderSide(
            color: AppColors.error,
          ),
        ),
        hintText: widget.hintText,
        suffixIcon: widget.obscureText
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                ),
              )
            : null,
      ),
      cursorColor: AppColors.primary,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
    );
  }
}
