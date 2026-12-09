import 'package:flutter/material.dart';

/// Tokens oficiales de color del sistema de diseño TrackCash / CashTrack (DESIGN.md).
/// Ningún color debe definirse como literal hexadecimal fuera de este archivo.
abstract final class AppColors {
  // Marca base
  static const Color brandCharcoal = Color(0xFF50514F);
  static const Color brandSage = Color(0xFFE0E6DB);
  static const Color brandWhite = Color(0xFFFFFCFF);
  static const Color brandTeal = Color(0xFF2680A6);
  static const Color brandSand = Color(0xFFC3B299);

  // Estados semánticos
  static const Color success = Color(0xFF1F6E4A);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFD8F3E5);
  static const Color onSuccessContainer = Color(0xFF0B3B24);

  static const Color warning = Color(0xFF875301);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFFEEDF);
  static const Color onWarningContainer = Color(0xFF482A00);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);

  // Modo claro
  static const Color lightPrimary = Color(0xFF006688);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFC2E8FF);
  static const Color lightOnPrimaryContainer = Color(0xFF001E2C);
  static const Color lightSecondary = Color(0xFF6A5D48);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFF3E0C5);
  static const Color lightOnSecondaryContainer = Color(0xFF231A0A);
  static const Color lightSurface = Color(0xFFFFFCFF);
  static const Color lightSurfaceDim = Color(0xFFE0E6DB);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFF6F8F4);
  static const Color lightSurfaceContainer = Color(0xFFE0E6DB);
  static const Color lightSurfaceContainerHigh = Color(0xFFD6DDD1);
  static const Color lightOnSurface = Color(0xFF1A1C1A);
  static const Color lightOnSurfaceVariant = Color(0xFF50514F);
  static const Color lightOutline = Color(0xFF777775);
  static const Color lightOutlineVariant = Color(0xFFC7C6C4);

  // Modo oscuro
  static const Color darkPrimary = Color(0xFF81D0F9);
  static const Color darkOnPrimary = Color(0xFF003548);
  static const Color darkPrimaryContainer = Color(0xFF004D67);
  static const Color darkOnPrimaryContainer = Color(0xFFE2F3FF);
  static const Color darkSecondary = Color(0xFFD6C4AA);
  static const Color darkOnSecondary = Color(0xFF392F1D);
  static const Color darkSecondaryContainer = Color(0xFF514531);
  static const Color darkOnSecondaryContainer = Color(0xFFFFEED8);
  static const Color darkSurface = Color(0xFF141614);
  static const Color darkSurfaceDim = Color(0xFF0E100E);
  static const Color darkSurfaceContainerLowest = Color(0xFF0E100E);
  static const Color darkSurfaceContainerLow = Color(0xFF1A1C1A);
  static const Color darkSurfaceContainer = Color(0xFF232623);
  static const Color darkSurfaceContainerHigh = Color(0xFF2F312F);
  static const Color darkOnSurface = Color(0xFFE3E2DF);
  static const Color darkOnSurfaceVariant = Color(0xFFC7C6C4);
  static const Color darkOutline = Color(0xFF90918E);
  static const Color darkOutlineVariant = Color(0xFF464745);

  static const Color transparent = Colors.transparent;
}

/// Extensión de tema para exponer colores de marca y estados semánticos desde DESIGN.md.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.brandCharcoal,
    required this.brandSage,
    required this.brandWhite,
    required this.brandTeal,
    required this.brandSand,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
  });

  final Color brandCharcoal;
  final Color brandSage;
  final Color brandWhite;
  final Color brandTeal;
  final Color brandSand;
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;

  static const AppSemanticColors standard = AppSemanticColors(
    brandCharcoal: AppColors.brandCharcoal,
    brandSage: AppColors.brandSage,
    brandWhite: AppColors.brandWhite,
    brandTeal: AppColors.brandTeal,
    brandSand: AppColors.brandSand,
    success: AppColors.success,
    onSuccess: AppColors.onSuccess,
    successContainer: AppColors.successContainer,
    onSuccessContainer: AppColors.onSuccessContainer,
    warning: AppColors.warning,
    onWarning: AppColors.onWarning,
    warningContainer: AppColors.warningContainer,
    onWarningContainer: AppColors.onWarningContainer,
  );

  @override
  AppSemanticColors copyWith({
    Color? brandCharcoal,
    Color? brandSage,
    Color? brandWhite,
    Color? brandTeal,
    Color? brandSand,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
  }) {
    return AppSemanticColors(
      brandCharcoal: brandCharcoal ?? this.brandCharcoal,
      brandSage: brandSage ?? this.brandSage,
      brandWhite: brandWhite ?? this.brandWhite,
      brandTeal: brandTeal ?? this.brandTeal,
      brandSand: brandSand ?? this.brandSand,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
    );
  }

  @override
  AppSemanticColors lerp(covariant AppSemanticColors? other, double t) {
    if (other == null) return this;
    return AppSemanticColors(
      brandCharcoal: Color.lerp(brandCharcoal, other.brandCharcoal, t)!,
      brandSage: Color.lerp(brandSage, other.brandSage, t)!,
      brandWhite: Color.lerp(brandWhite, other.brandWhite, t)!,
      brandTeal: Color.lerp(brandTeal, other.brandTeal, t)!,
      brandSand: Color.lerp(brandSand, other.brandSand, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
    );
  }
}

/// Escala tipográfica del sistema de diseño (DESIGN.md).
abstract final class AppTypography {
  static const String displayFontFamily = 'Red Hat Display';
  static const String bodyFontFamily = 'Commissioner';
  static const String monoFontFamily = 'Red Hat Mono';

  static const List<FontFeature> tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  static const TextStyle displayLg = TextStyle(
    fontFamily: displayFontFamily,
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 44 / 40,
    letterSpacing: -0.5,
    fontFeatures: tabularFigures,
  );

  static const TextStyle displayLgMobile = TextStyle(
    fontFamily: displayFontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 38 / 32,
    letterSpacing: -0.4,
    fontFeatures: tabularFigures,
  );

  static const TextStyle headlineLg = TextStyle(
    fontFamily: displayFontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    letterSpacing: -0.25,
    fontFeatures: tabularFigures,
  );

  static const TextStyle headlineLgMobile = TextStyle(
    fontFamily: displayFontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 30 / 24,
    letterSpacing: -0.2,
    fontFeatures: tabularFigures,
  );

  static const TextStyle headlineMd = TextStyle(
    fontFamily: displayFontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 26 / 20,
    letterSpacing: -0.15,
    fontFeatures: tabularFigures,
  );

  static const TextStyle titleMd = TextStyle(
    fontFamily: bodyFontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: bodyFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
  );

  static const TextStyle bodySm = TextStyle(
    fontFamily: bodyFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0.1,
  );

  static const TextStyle labelLg = TextStyle(
    fontFamily: bodyFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamily: bodyFontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 16 / 11,
    letterSpacing: 0.3,
  );

  static const TextStyle monoSm = TextStyle(
    fontFamily: monoFontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0,
    fontFeatures: tabularFigures,
  );
}

/// Escala de espaciado base 4px (DESIGN.md).
abstract final class AppSpacing {
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterLg = 16;
  static const double gutterXl = 24;
  static const double section = 32;
  static const double pageMargin = 20;
}

/// Radios de esquina del sistema de diseño (DESIGN.md).
abstract final class AppRadii {
  static const double sm = 6;
  static const double base = 10;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double full = 9999;
}

/// Duraciones y curvas de animación del sistema de diseño (DESIGN.md).
abstract final class AppMotion {
  static const Duration stateChangeDuration = Duration(milliseconds: 120);
  static const Duration surfaceEnterDuration = Duration(milliseconds: 220);
  static const Duration surfaceExitDuration = Duration(milliseconds: 150);

  static const Curve stateChangeCurve = Curves.easeOut;
  static const Curve surfaceEnterCurve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve surfaceExitCurve = Cubic(0.3, 0.0, 1.0, 1.0);
}

/// Acceso conveniente a tokens desde BuildContext.
extension AppDesignContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>() ??
      AppSemanticColors.standard;
}
