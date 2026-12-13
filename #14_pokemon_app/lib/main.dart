import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/ui/pokemons_screen.dart';

import 'constants.dart';

void main() {
  runApp(const PokemonApp());
}

class PokemonApp extends StatelessWidget {
  const PokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Keep the original Material 2 look: the app was designed before
      // Material 3 became the default.
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'SpaceGrotesk',
        primaryColor: kPrimaryColor,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ).copyWith(primary: kPrimaryColor),
        // Softer than the default M2 elevation of 4.
        appBarTheme: AppBarTheme(elevation: 2),
        // M2 app bars take their title style from primaryTextTheme.titleLarge;
        // setting it here (not in appBarTheme) keeps the app font applied.
        primaryTextTheme: TextTheme(titleLarge: kTitleTextStyle),
        textTheme: TextTheme(
          titleLarge: kTitleTextStyle,
          titleMedium: kSectionTextStyle,
          bodyMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
          bodySmall: kMetaTextStyle,
        ),
      ),
      home: const PokemonsScreen(),
    );
  }
}
