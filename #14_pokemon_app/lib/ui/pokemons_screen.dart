import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart';
import 'package:pokemon_app/model/pokemon.dart';
import 'package:pokemon_app/network_utils/pokemon_utils.dart';
import 'package:pokemon_app/ui/pokemon_detail_screen.dart';
import 'package:pokemon_app/ui/widgets/pokemon_grid_widget.dart';
import 'package:pokemon_app/ui/widgets/pokemon_list_widget.dart';

import '../pokemon_cache.dart';

class PokemonsScreen extends StatefulWidget {
  const PokemonsScreen({super.key});

  @override
  State<PokemonsScreen> createState() => _PokemonsScreenState();
}

class _PokemonsScreenState extends State<PokemonsScreen> {

  bool gridView = false;

  bool pokemonsFetched = false;
  bool fetchFailed = false;
  late Pokemons pokemons;

  @override
  void initState() {
    super.initState();
    _fetchPokemons();
  }

  void _fetchPokemons() {
    PokemonUtils.getPokemons()
      .then((res) {
        Response response = res;
        debugPrint("${response.statusCode}");
        pokemons = pokemonsFromJson(response.body);
        PokemonCache.pokemonsList = pokemons;
        if (!mounted) return;
        setState(() {
          pokemonsFetched = true;
        });
      })
      .catchError((Object error) {
        debugPrint("Could not load pokemons: $error");
        if (!mounted) return;
        setState(() {
          fetchFailed = true;
        });
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pokedex"),
        actions: <Widget>[
          IconButton(icon: Icon(gridView ? Icons.list : Icons.grid_on), onPressed: () {
            setState(() {
              gridView = !gridView;
            });
          })
        ],
      ),
      body: pokemonsFetched ? _buildUI() : fetchFailed ? _buildErrorUI() : Center(
        child: CircularProgressIndicator(),
      )
    );
  }

  Widget _buildErrorUI() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(Icons.wifi_off_rounded, size: 48, color: Colors.grey.shade400),
            SizedBox(height: 16,),
            Text("Couldn't load the Pokedex",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 8,),
            TextButton(
              onPressed: () {
                setState(() {
                  fetchFailed = false;
                });
                _fetchPokemons();
              },
              child: Text("Try again"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.count(crossAxisCount: 2,
      childAspectRatio: 0.62,
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.all(8),
      children: pokemons.pokemonList.map((pokemon) {
        return InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => PokemonDetailScreen(
              pokemon: pokemon,
            )));
          },
          child: PokemonGridWidget(
            pokemon: pokemon,
          ),
        );
      }).toList(),
    );
  }


  Widget _buildListView() {
    return ListView.builder(itemBuilder: (_, position) {
      Pokemon pokemon = pokemons.pokemonList[position];
      return InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => PokemonDetailScreen(pokemon: pokemon,)));
        },
        child: PokemonListWidget(
          pokemon: pokemon,
        ),
      );
    },
      itemCount: pokemons.pokemonList.length,
      padding: EdgeInsets.symmetric(vertical: 8),
    );
  }


  Widget _buildUI() {
    return gridView ? _buildGridView() : _buildListView();
  }


}


