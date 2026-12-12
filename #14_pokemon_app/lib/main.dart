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
        primaryColor: kPrimaryColor,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ).copyWith(primary: kPrimaryColor),
      ),
      home: const PokemonsScreen(),
    );
  }
}
