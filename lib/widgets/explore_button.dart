import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_text_styles.dart';

class ExploreButton extends StatelessWidget {
  const ExploreButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.buttonText,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, size: 22, color: AppColors.white),
          ],
        ),
      ),
    );
  }
}
