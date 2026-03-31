import 'package:flutter/material.dart';
import 'package:powerbank_webapp/core/theme/app_colors.dart';

final light = ThemeData.light().copyWith(
  extensions: [
    lightAppColors,
  ],
);

final lightAppColors = AppColorsExtension(
  appBackground: AppColors.white,
  cardsBackground: AppColors.grey,
  textPrimary: AppColors.black,
  textSecondary: AppColors.black.withOpacity(0.2),
  textField: AppColors.grey1,
  textFieldIcons: AppColors.grey2,
  error: AppColors.red,
  separator: AppColors.grey3,
  applePayButton: AppColors.black1,
  bottomSheetToggle: AppColors.grey4,
);

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  AppColorsExtension({
    required this.appBackground,
    required this.cardsBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.textField,
    required this.textFieldIcons,
    required this.error,
    required this.separator,
    required this.applePayButton,
    required this.bottomSheetToggle,
  });

  final Color appBackground;
  final Color cardsBackground;
  final Color textPrimary;
  final Color textSecondary;
  final Color textField;
  final Color textFieldIcons;
  final Color error;
  final Color separator;
  final Color applePayButton;
  final Color bottomSheetToggle;

  @override
  ThemeExtension<AppColorsExtension> copyWith({
    Color? appBackground,
    Color? widgetBackground,
    Color? textPrimary,
    Color? textSecondary,
    Color? textField,
    Color? textFieldIcons,
    Color? error,
    Color? primary,
    Color? separator,
    Color? applePayButton,
    Color? bottomSheetToggle,
  }) {
    return AppColorsExtension(
      appBackground: appBackground ?? this.appBackground,
      cardsBackground: widgetBackground ?? this.cardsBackground,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textField: textField ?? this.textField,
      textFieldIcons: textFieldIcons ?? this.textFieldIcons,
      error: error ?? this.error,
      separator: separator ?? this.separator,
      applePayButton: applePayButton ?? this.applePayButton,
      bottomSheetToggle: bottomSheetToggle ?? this.bottomSheetToggle,
    );
  }

  @override
  ThemeExtension<AppColorsExtension> lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) {
      return this;
    }

    return AppColorsExtension(
      appBackground: Color.lerp(appBackground, other.appBackground, t)!,
      cardsBackground: Color.lerp(cardsBackground, other.cardsBackground, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textField: Color.lerp(textField, other.textField, t)!,
      textFieldIcons: Color.lerp(textFieldIcons, other.textFieldIcons, t)!,
      error: Color.lerp(error, other.error, t)!,
      separator: Color.lerp(separator, other.separator, t)!,
      applePayButton: Color.lerp(applePayButton, other.applePayButton, t)!,
      bottomSheetToggle: Color.lerp(bottomSheetToggle, other.bottomSheetToggle, t)!,
    );
  }
}

extension AppThemeExtension on ThemeData {
  AppColorsExtension get appColors => extension<AppColorsExtension>() ?? lightAppColors;
}

extension ThemeGetter on BuildContext {
  ThemeData get theme => Theme.of(this);
}
