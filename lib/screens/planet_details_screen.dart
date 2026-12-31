import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_text_styles.dart';
import 'package:space_app/models/planet_model.dart';
import 'package:space_app/widgets/planet_3d_viewer.dart';
import 'package:space_app/widgets/space_header.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({
    super.key,
    this.planet,
    this.use3DFallback = false,
  });

  static const String routeName = '/planet-details';

  final PlanetModel? planet;
  final bool use3DFallback;

  @override
  Widget build(BuildContext context) {
    final routeArgs = ModalRoute.of(context)?.settings.arguments;
    final activePlanet =
        planet ??
        (routeArgs is PlanetModel ? routeArgs : PlanetModel.planets.first);

    final stats = <(String, String)>[
      ('Distance from Sun (km)', activePlanet.distanceFromSun),
      ('Length of Day (hours)', activePlanet.lengthOfDay),
      ('Orbital Period (Earth years)', activePlanet.orbitalPeriod),
      ('Radius (km)', activePlanet.radius),
      ('Mass (kg)', activePlanet.mass),
      ('Gravity (m/s²)', activePlanet.gravity),
      ('Surface Area (km²)', activePlanet.surfaceArea),
    ];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          SpaceHeader(
            topTitle: activePlanet.name,
            bottomTitle: activePlanet.title,
            showBackButton: true,
            height: 185,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Planet3DViewer(
                    modelPath: activePlanet.modelPath,
                    fallbackImagePath: activePlanet.imagePath,
                    height: 340,
                    useFallbackImage: use3DFallback,
                  ),
                  const SizedBox(height: 24),
                  Text('About', style: AppTextStyles.titleLarge),
                  const SizedBox(height: 12),
                  Text(activePlanet.about, style: AppTextStyles.bodyLarge),
                  const SizedBox(height: 20),
                  for (final stat in stats)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        '${stat.$1} : ${stat.$2}',
                        style: AppTextStyles.statText,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
