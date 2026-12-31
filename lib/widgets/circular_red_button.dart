import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_colors.dart';

class CircularRedButton extends StatelessWidget {
  const CircularRedButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final Widget button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        elevation: 0,
        shape: const CircleBorder(),
        fixedSize: const Size(43, 43),
        minimumSize: const Size(43, 43),
        padding: EdgeInsets.zero,
      ),
      child: Icon(icon, size: 22, color: AppColors.white),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}
