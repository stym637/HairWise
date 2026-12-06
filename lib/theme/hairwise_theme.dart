import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Direct Dart translation of the HairWise design tokens from /design/*.html.
class HairWiseColors {
  HairWiseColors._();

  static const Color deepForestGreen = Color(0xFF245C46);
  static const Color sageGreen = Color(0xFF8BAF98);
  static const Color warmOffWhite = Color(0xFFF8FAF7);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color darkCharcoal = Color(0xFF26332D);
  static const Color mutedGreyGreen = Color(0xFF78877E);
  static const Color softMint = Color(0xFFDDECE2);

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

class HairWiseSpacing {
  HairWiseSpacing._();

  static const double gutter2xs = 4;
  static const double gutterXs = 8;
  static const double gutterSm = 12;
  static const double gutterMd = 16;
  static const double gutterLg = 20;
  static const double gutterXl = 24;
  static const double section = 32;
  static const double pageMargin = 20;
}

class HairWiseRadii {
  HairWiseRadii._();

  static const double sm = 6;
  static const double standard = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double full = 9999;
}

class HairWiseDurations {
  HairWiseDurations._();

  static const Duration stateChange = Duration(milliseconds: 150);
  static const Duration surfaceEnter = Duration(milliseconds: 260);
  static const Duration surfaceExit = Duration(milliseconds: 180);
}

class HairWiseTypography {
  HairWiseTypography._();

  static TextStyle displayLgMobile = GoogleFonts.instrumentSans(
    fontSize: 30,
    height: 36 / 30,
    letterSpacing: -0.35,
    fontWeight: FontWeight.w700,
    color: HairWiseColors.onSurface,
  );

  static TextStyle headlineLgMobile = GoogleFonts.instrumentSans(
    fontSize: 26,
    height: 32 / 26,
    letterSpacing: -0.25,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle headlineMd = GoogleFonts.instrumentSans(
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: -0.2,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle headlineSm = GoogleFonts.instrumentSans(
    fontSize: 18,
    height: 24 / 18,
    letterSpacing: -0.1,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle titleLg = GoogleFonts.manrope(
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w700,
    color: HairWiseColors.onSurface,
  );

  static TextStyle titleMd = GoogleFonts.manrope(
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle titleSm = GoogleFonts.manrope(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle bodyLg = GoogleFonts.manrope(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    color: HairWiseColors.onSurface,
  );

  static TextStyle bodyMd = GoogleFonts.manrope(
    fontSize: 14,
    height: 21 / 14,
    fontWeight: FontWeight.w400,
    color: HairWiseColors.onSurfaceVariant,
  );

  static TextStyle bodySm = GoogleFonts.manrope(
    fontSize: 12,
    height: 18 / 12,
    letterSpacing: 0.1,
    fontWeight: FontWeight.w400,
    color: HairWiseColors.onSurfaceVariant,
  );

  static TextStyle labelLg = GoogleFonts.manrope(
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.1,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle labelMd = GoogleFonts.manrope(
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.2,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurface,
  );

  static TextStyle labelSm = GoogleFonts.manrope(
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.25,
    fontWeight: FontWeight.w600,
    color: HairWiseColors.onSurfaceVariant,
  );

  static TextStyle monoMd = GoogleFonts.firaCode(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
    color: HairWiseColors.onSurface,
  );

  static TextStyle monoSm = GoogleFonts.firaCode(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    color: HairWiseColors.onSurfaceVariant,
  );
}

class HairWiseTheme {
  HairWiseTheme._();

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: HairWiseColors.primary,
      onPrimary: HairWiseColors.onPrimary,
      primaryContainer: HairWiseColors.primaryContainer,
      onPrimaryContainer: HairWiseColors.onPrimaryContainer,
      secondary: HairWiseColors.secondary,
      onSecondary: HairWiseColors.onSecondary,
      secondaryContainer: HairWiseColors.secondaryContainer,
      onSecondaryContainer: HairWiseColors.onSecondaryContainer,
      error: HairWiseColors.error,
      onError: HairWiseColors.onError,
      errorContainer: HairWiseColors.errorContainer,
      onErrorContainer: HairWiseColors.onErrorContainer,
      surface: HairWiseColors.surface,
      onSurface: HairWiseColors.onSurface,
      surfaceContainerLowest: HairWiseColors.pureWhite,
      surfaceContainerLow: HairWiseColors.surfaceContainerLow,
      surfaceContainer: HairWiseColors.surfaceContainer,
      surfaceContainerHigh: HairWiseColors.surfaceContainerHigh,
      onSurfaceVariant: HairWiseColors.onSurfaceVariant,
      outline: HairWiseColors.outline,
      outlineVariant: HairWiseColors.outlineVariant,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: HairWiseColors.background,
      textTheme: TextTheme(
        displayLarge: HairWiseTypography.displayLgMobile,
        headlineLarge: HairWiseTypography.headlineLgMobile,
        headlineMedium: HairWiseTypography.headlineMd,
        headlineSmall: HairWiseTypography.headlineSm,
        titleLarge: HairWiseTypography.titleLg,
        titleMedium: HairWiseTypography.titleMd,
        titleSmall: HairWiseTypography.titleSm,
        bodyLarge: HairWiseTypography.bodyLg,
        bodyMedium: HairWiseTypography.bodyMd,
        bodySmall: HairWiseTypography.bodySm,
        labelLarge: HairWiseTypography.labelLg,
        labelMedium: HairWiseTypography.labelMd,
        labelSmall: HairWiseTypography.labelSm,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: HairWiseColors.primary,
          foregroundColor: HairWiseColors.onPrimary,
          minimumSize: const Size(double.infinity, 52),
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HairWiseRadii.md),
          ),
          textStyle: HairWiseTypography.labelLg,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: HairWiseColors.primary,
          backgroundColor: HairWiseColors.surface,
          minimumSize: const Size(double.infinity, 52),
          side: const BorderSide(color: HairWiseColors.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HairWiseRadii.md),
          ),
          textStyle: HairWiseTypography.labelLg,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: HairWiseColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: HairWiseSpacing.gutterMd,
          vertical: HairWiseSpacing.gutterSm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HairWiseRadii.md),
          borderSide: const BorderSide(color: HairWiseColors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HairWiseRadii.md),
          borderSide: const BorderSide(color: HairWiseColors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HairWiseRadii.md),
          borderSide: const BorderSide(color: HairWiseColors.primary, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: HairWiseColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HairWiseRadii.lg),
          side: const BorderSide(color: HairWiseColors.outlineVariant),
        ),
      ),
    );
  }
}
