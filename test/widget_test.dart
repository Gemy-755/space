import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:space_app/main.dart';
import 'package:space_app/models/planet_model.dart';
import 'package:space_app/screens/home_screen.dart';
import 'package:space_app/screens/planet_details_screen.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('PlanetModel', () {
    test('contains all 9 celestial bodies with valid asset paths', () {
      expect(PlanetModel.planets.length, 9);
      for (final planet in PlanetModel.planets) {
        expect(planet.name, isNotEmpty);
        expect(planet.imagePath, startsWith('assets/images/'));
        expect(planet.imagePath, endsWith('.png'));
        expect(planet.modelPath, startsWith('assets/models/'));
        expect(planet.modelPath, endsWith('.glb'));
        expect(planet.title, isNotEmpty);
        expect(planet.about, isNotEmpty);
        expect(planet.distanceFromSun, isNotEmpty);
        expect(planet.lengthOfDay, isNotEmpty);
        expect(planet.orbitalPeriod, isNotEmpty);
        expect(planet.radius, isNotEmpty);
        expect(planet.mass, isNotEmpty);
        expect(planet.gravity, isNotEmpty);
        expect(planet.surfaceArea, isNotEmpty);
      }
      final mercury = PlanetModel.planets.firstWhere(
        (p) => p.name == 'Mercury',
      );
      expect(mercury.about, contains('Mercury'));
      expect(mercury.about, isNot(contains('nuclear fusion')));
    });
  });

  testWidgets('LoginScreen displays title and navigates to HomeScreen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SpaceApp());
    await tester.pump();

    expect(find.text('Explore\nThe\nUniverse'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Which planet\nwould you like to explore?'), findsOneWidget);
    expect(find.text('Sun'), findsOneWidget);
    expect(find.text('Explore Sun'), findsOneWidget);
  });

  testWidgets('HomeScreen arrow buttons cycle and wrap planets', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pump();

    expect(find.text('Sun'), findsOneWidget);
    expect(find.text('Explore Sun'), findsOneWidget);

    await tester.tap(find.byTooltip('Next planet'));
    await tester.pumpAndSettle();

    expect(find.text('Mercury'), findsOneWidget);
    expect(find.text('Explore Mercury'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous planet'));
    await tester.pumpAndSettle();

    expect(find.text('Sun'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous planet'));
    await tester.pumpAndSettle();

    expect(find.text('Neptune'), findsOneWidget);
    expect(find.text('Explore Neptune'), findsOneWidget);
  });

  testWidgets('PlanetDetailsScreen displays Earth info and pops on back', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 1096);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final earth = PlanetModel.planets.firstWhere((p) => p.name == 'Earth');
    final observerKey = GlobalKey<NavigatorState>();

    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: observerKey,
        home: const Scaffold(body: Text('Root')),
      ),
    );
    observerKey.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) =>
            PlanetDetailsScreen(planet: earth, use3DFallback: true),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Earth'), findsOneWidget);
    expect(find.text('Earth: Our Blue Marble'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text(earth.about), findsOneWidget);
    expect(
      find.text('Distance from Sun (km) : 149,598,026'),
      findsOneWidget,
    );
    expect(find.text('Length of Day (hours) : 23.93'), findsOneWidget);
    expect(find.text('Orbital Period (Earth years) : 1'), findsOneWidget);
    expect(find.text('Radius (km) : 6,371'), findsOneWidget);
    expect(find.text('Mass (kg) : 5.972 × 10²⁴'), findsOneWidget);
    expect(find.text('Gravity (m/s²) : 9.81'), findsOneWidget);
    expect(find.text('Surface Area (km²) : 5.10 × 10⁸'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Root'), findsOneWidget);
  });
}
