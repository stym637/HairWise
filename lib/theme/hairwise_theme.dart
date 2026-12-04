import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Exact color tokens from HairWise Tailwind/Stitch design system.
class AppColors {
  AppColors._();

  // Brand Palette
  static const Color deepForestGreen = Color(0xFF245C46);
  static const Color sageGreen = Color(0xFF8BAF98);
  static const Color warmOffWhite = Color(0xFFF8FAF7);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color darkCharcoal = Color(0xFF26332D);
  static const Color mutedGreyGreen = Color(0xFF78877E);
  static const Color softMint = Color(0xFFDDECE2);

  // Semantic M3 Tokens
  static const Color primary = Color(0xFF245C46);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFDDECE2);
  static const Color onPrimaryContainer = Color(0xFF111E19);

  static const Color secondary = Color(0xFF8BAF98);
  static const Color onSecondary = Color(0xFF111E19);
  static const Color secondaryContainer = Color(0xFFE5F4EB);
  static const Color onSecondaryContainer = Color(0xFF26332D);

  static const Color background = Color(0xFFF8FAF7);
  static const Color onBackground = Color(0xFF26332D);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF26332D);
  static const Color surfaceVariant = Color(0xFFF4FFF7);
  static const Color onSurfaceVariant = Color(0xFF54615A);

  static const Color surfaceContainerLow = Color(0xFFF8FAF7);
  static const Color surfaceContainer = Color(0xFFEFF5F0);
  static const Color surfaceContainerHigh = Color(0xFFE5EFE8);

  static const Color outline = Color(0xFFBBCAC1);
  static const Color outlineVariant = Color(0xFFDCE5DE);

  // Status
  static const Color success = Color(0xFF245C46);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFDDECE2);
  static const Color onSuccessContainer = Color(0xFF111E19);

  static const Color warning = Color(0xFFD99B26);
  static const Color onWarning = Color(0xFF281900);
  static const Color warningContainer = Color(0xFFFFEEDA);
  static const Color onWarningContainer = Color(0xFF432C00);

  static const Color error = Color(0xFFB84444);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFEDEB);
  static const Color onErrorContainer = Color(0xFF660611);
}

/// Spacing tokens from Tailwind config (`gutter-*`, `section`, `page-margin`).
class AppSpacing {
  AppSpacing._();

  static const double gutter2xs = 4;
  static const double gutterXs = 8;
  static const double gutterSm = 12;
  static const double gutterMd = 16;
  static const double gutterLg = 20;
  static const double gutterXl = 24;
  static const double section = 32;
  static const double pageMargin = 20;
}

/// Border radius tokens from Tailwind config.
class AppRadii {
  AppRadii._();

  static const double sm = 6;
  static const double regular = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double full = 9999;
}

/// Typography tokens mapped from `Instrument Sans`, `Manrope`, and `Fira Code`.
class AppTypography {
  AppTypography._();

  static TextStyle displayLgMobile({Color? color}) =>
      GoogleFonts.instrumentSans(
        fontSize: 30,
        height: 36 / 30,
        letterSpacing: -0.35,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle headlineLgMobile({Color? color}) =>
      GoogleFonts.instrumentSans(
        fontSize: 26,
        height: 32 / 26,
        letterSpacing: -0.25,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle headlineMd({Color? color}) => GoogleFonts.instrumentSans(
        fontSize: 22,
        height: 28 / 22,
        letterSpacing: -0.2,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle headlineSm({Color? color}) => GoogleFonts.instrumentSans(
        fontSize: 18,
        height: 24 / 18,
        letterSpacing: -0.1,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle titleLg({Color? color}) => GoogleFonts.manrope(
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle titleMd({Color? color}) => GoogleFonts.manrope(
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle titleSm({Color? color}) => GoogleFonts.manrope(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle bodyLg({Color? color}) => GoogleFonts.manrope(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle bodyMd({Color? color}) => GoogleFonts.manrope(
        fontSize: 14,
        height: 21 / 14,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle bodySm({Color? color}) => GoogleFonts.manrope(
        fontSize: 12,
        height: 18 / 12,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.onSurfaceVariant,
      );

  static TextStyle labelLg({Color? color}) => GoogleFonts.manrope(
        fontSize: 14,
        height: 20 / 14,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle labelMd({Color? color}) => GoogleFonts.manrope(
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle labelSm({Color? color}) => GoogleFonts.manrope(
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.25,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onSurface,
      );

  static TextStyle monoMd({Color? color}) => GoogleFonts.firaCode(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.onSurface,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  static TextStyle monoSm({Color? color}) => GoogleFonts.firaCode(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.onSurfaceVariant,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

class HairWiseTheme {
  HairWiseTheme._();

  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      error: AppColors.error,
      onError: AppColors.onError,
      errorContainer: AppColors.errorContainer,
      onErrorContainer: AppColors.onErrorContainer,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      surfaceContainerLowest: AppColors.pureWhite,
      surfaceContainerLow: AppColors.surfaceContainerLow,
      surfaceContainer: AppColors.surfaceContainer,
      surfaceContainerHigh: AppColors.surfaceContainerHigh,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      outline: AppColors.outline,
      outlineVariant: AppColors.outlineVariant,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: TextTheme(
        displayLarge: AppTypography.displayLgMobile(),
        headlineLarge: AppTypography.headlineLgMobile(),
        headlineMedium: AppTypography.headlineMd(),
        headlineSmall: AppTypography.headlineSm(),
        titleLarge: AppTypography.titleLg(),
        titleMedium: AppTypography.titleMd(),
        titleSmall: AppTypography.titleSm(),
        bodyLarge: AppTypography.bodyLg(),
        bodyMedium: AppTypography.bodyMd(),
        bodySmall: AppTypography.bodySm(),
        labelLarge: AppTypography.labelLg(),
        labelMedium: AppTypography.labelMd(),
        labelSmall: AppTypography.labelSm(),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          minimumSize: const Size(double.infinity, 52),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: AppTypography.labelLg(color: AppColors.onPrimary),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.primary,
          minimumSize: const Size(double.infinity, 52),
          side: const BorderSide(color: AppColors.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: AppTypography.labelLg(color: AppColors.primary),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterMd,
          vertical: AppSpacing.gutterSm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}
