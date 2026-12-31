import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_colors.dart';

class Planet3DViewer extends StatefulWidget {
  const Planet3DViewer({
    super.key,
    required this.modelPath,
    required this.fallbackImagePath,
    this.height = 340,
    this.useFallbackImage = false,
  });

  final String modelPath;
  final String fallbackImagePath;
  final double height;
  final bool useFallbackImage;

  @override
  State<Planet3DViewer> createState() => _Planet3DViewerState();
}

class _Planet3DViewerState extends State<Planet3DViewer> {
  final Flutter3DController _controller = Flutter3DController();
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: widget.useFallbackImage || _hasError
          ? Image.asset(widget.fallbackImagePath, fit: BoxFit.contain)
          : Flutter3DViewer(
              controller: _controller,
              src: widget.modelPath,
              progressBarColor: AppColors.red,
              activeGestureInterceptor: true,
              enableTouch: true,
              onError: (String error) {
                if (mounted) {
                  setState(() => _hasError = true);
                }
              },
            ),
    );
  }
}
