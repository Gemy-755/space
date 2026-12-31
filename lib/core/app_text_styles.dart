import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle get heroTitle => GoogleFonts.inter(
    fontSize: 48,
    fontWeight: FontWeight.w900,
    color: AppColors.white,
    height: 1.05,
  );

  static TextStyle get titleLarge => GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    height: 1.3,
  );

  static TextStyle get buttonText => GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    color: AppColors.white,
    height: 1.5,
  );

  static TextStyle get statText => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    height: 1.4,
  );
}
