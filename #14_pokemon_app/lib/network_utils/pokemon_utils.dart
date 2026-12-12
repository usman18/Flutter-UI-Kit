import 'package:http/http.dart';

class PokemonUtils {
  static Future<Response> getPokemons() {
    final apiUrl = Uri.parse(
      "https://raw.githubusercontent.com/Biuni/PokemonGO-Pokedex/master/pokedex.json",
    );
    return get(apiUrl);
  }
}
