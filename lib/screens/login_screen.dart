import 'package:material_ui/material_ui.dart';
import 'package:space_app/core/app_assets.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_text_styles.dart';
import 'package:space_app/screens/home_screen.dart';
import 'package:space_app/widgets/explore_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const String routeName = '/login';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppAssets.loginBg,
            fit: BoxFit.cover,
            alignment: Alignment.centerLeft,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Explore\nThe\nUniverse',
                style: AppTextStyles.heroTitle,
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 22,
            child: SafeArea(
              top: false,
              child: ExploreButton(
                label: 'Explore',
                onPressed: () {
                  Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
