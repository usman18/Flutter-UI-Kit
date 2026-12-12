import 'package:pokemon_app/model/pokemon.dart';

class PokemonCache {
  static Pokemons? pokemonsList;

  static Pokemon? getPokemon(int id) {
    final pokemons = pokemonsList?.pokemonList ?? const <Pokemon>[];
    for (final pokemon in pokemons) {
      if (pokemon.id == id) return pokemon;
    }
    return null;
  }
}
