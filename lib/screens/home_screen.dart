import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_text_styles.dart';
import 'package:space_app/models/planet_model.dart';
import 'package:space_app/screens/planet_details_screen.dart';
import 'package:space_app/widgets/circular_red_button.dart';
import 'package:space_app/widgets/explore_button.dart';
import 'package:space_app/widgets/space_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  void _goToPrevious() {
    final target =
        (_currentIndex - 1 + PlanetModel.planets.length) %
        PlanetModel.planets.length;
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _goToNext() {
    final target = (_currentIndex + 1) % PlanetModel.planets.length;
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentPlanet = PlanetModel.planets[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          const SpaceHeader(
            topTitle: 'Explore',
            bottomTitle: 'Which planet\nwould you like to explore?',
            height: 237,
          ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: PlanetModel.planets.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Image.asset(
                    PlanetModel.planets[index].imagePath,
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircularRedButton(
                  icon: Icons.arrow_back,
                  onPressed: _goToPrevious,
                  tooltip: 'Previous planet',
                ),
                Expanded(
                  child: Text(
                    currentPlanet.name,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleLarge,
                  ),
                ),
                CircularRedButton(
                  icon: Icons.arrow_forward,
                  onPressed: _goToNext,
                  tooltip: 'Next planet',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 22),
            child: SafeArea(
              top: false,
              child: ExploreButton(
                label: 'Explore ${currentPlanet.name}',
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    PlanetDetailsScreen.routeName,
                    arguments: currentPlanet,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
