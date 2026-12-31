import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_assets.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_text_styles.dart';
import 'package:space_app/widgets/circular_red_button.dart';

class SpaceHeader extends StatelessWidget {
  const SpaceHeader({
    super.key,
    required this.topTitle,
    required this.bottomTitle,
    this.showBackButton = false,
    this.onBackPressed,
    this.height = 237,
  });

  final String topTitle;
  final String bottomTitle;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.headerBg,
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.black.withValues(alpha: 0.65),
                    AppColors.black,
                  ],
                  stops: const [0.0, 0.72, 1.0],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 43,
                      width: double.infinity,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (showBackButton)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: CircularRedButton(
                                icon: Icons.arrow_back,
                                onPressed:
                                    onBackPressed ??
                                    () => Navigator.pop(context),
                                tooltip: 'Back',
                              ),
                            ),
                          Text(topTitle, style: AppTextStyles.titleLarge),
                        ],
                      ),
                    ),
                    Text(bottomTitle, style: AppTextStyles.titleLarge),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
