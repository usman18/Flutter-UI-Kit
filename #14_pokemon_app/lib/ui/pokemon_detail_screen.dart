import 'dart:async';
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:pokemon_app/model/pokemon.dart';
import 'package:pokemon_app/ui/widgets/pokemon_image.dart';

import '../constants.dart';
import '../pokemon_cache.dart';

const kHeaderTextStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w500,
  color: Colors.white,
);

const kValueTextStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w700,
  fontFeatures: kTabularFigures,
);

class PokemonDetailScreen extends StatefulWidget {
  final Pokemon pokemon;

  const PokemonDetailScreen({super.key, required this.pokemon});


  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  late Pokemon pokemon;
  List<Pokemon> pokemonEvolutions = [];

  PaletteGenerator? _paletteGenerator;
  Color _darkVibrantColor = kPrimaryColor; //will be generated from pallete generator

  bool isColorExtractedFromImage = false;

  @override
  void initState() {
    super.initState();
    pokemon = widget.pokemon;
    populatePokemonEvolutions();
    generatePallete();
  }

  void generatePallete() async {
    try {
      _paletteGenerator = await PaletteGenerator.fromImage(await _loadImageForPalette(), maximumColorCount: 20);
    } catch (_) {
      _paletteGenerator = null;
    }
    if (!mounted) return;

    if (_paletteGenerator != null) {
      PaletteColor? paletteColor = _paletteGenerator!.darkVibrantColor;
      setState(() {
        _darkVibrantColor = paletteColor?.color ?? kPrimaryColor;
        isColorExtractedFromImage = true;
      });
    } else {
      setState(() {
        isColorExtractedFromImage = true;
        _darkVibrantColor = kPrimaryColor;         //Fall back color
      });
    }
  }

  /// Decodes the artwork's pixels for the palette.
  ///
  /// Unlike PaletteGenerator.fromImageProvider this also listens for load
  /// errors, so a failure falls back to the default colour at once instead of
  /// after a 15 second timeout. On web the image host sends no CORS headers,
  /// so the pixels can't be read and this fails fast: the screen then uses
  /// kPrimaryColor. (The artwork itself still shows, via an HTML <img>.)
  Future<ui.Image> _loadImageForPalette() {
    final ImageProvider provider = kIsWeb ? NetworkImage(widget.pokemon.img) : CachedNetworkImageProvider(widget.pokemon.img);
    final completer = Completer<ui.Image>();
    final stream = provider.resolve(ImageConfiguration(devicePixelRatio: 1.0));
    late ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        stream.removeListener(listener);
        if (!completer.isCompleted) completer.complete(info.image);
      },
      onError: (error, stackTrace) {
        stream.removeListener(listener);
        if (!completer.isCompleted) completer.completeError(error, stackTrace);
      },
    );
    stream.addListener(listener);
    return completer.future.timeout(const Duration(seconds: 8), onTimeout: () {
      stream.removeListener(listener);
      throw TimeoutException('Palette image did not load');
    });
  }

  void populatePokemonEvolutions() {
    List<Evolution> preEvolutions = pokemon.prevEvolution ?? const [];
    List<Evolution> nextEvolutions = pokemon.nextEvolution ?? const [];

    for (final evolution in preEvolutions) {
      Pokemon? pokemon = PokemonCache.getPokemon(int.parse(evolution.num));
      if (pokemon != null) {
        pokemonEvolutions.add(pokemon);
      }
    }

    for (final evolution in nextEvolutions) {
      Pokemon? pokemon = PokemonCache.getPokemon(int.parse(evolution.num));
      if (pokemon != null) {
        pokemonEvolutions.add(pokemon);
      }
    }

    debugPrint("Evolutions length is ${pokemonEvolutions.length}");
  }

  @override
  Widget build(BuildContext context) {
    return isColorExtractedFromImage ? _buildUI() : _buildLoadingUI();
  }



  Widget _buildHeaderSection() {
    return Stack(
      children: <Widget>[
        Column(
          children: <Widget>[
            Container(
              height: MediaQuery.of(context).size.width * 0.5,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: _darkVibrantColor,
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(MediaQuery.of(context).size.width))
              ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.center,
          child: Hero(
            tag: pokemon.id,
            child: PokemonImage(
              pokemon.img,
              height: MediaQuery.of(context).size.width * 0.5,
              width: MediaQuery.of(context).size.width * 0.5,
              fit: BoxFit.contain,
              placeholderColor: Colors.white54,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPokemonTypeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "Type",
            style: kSectionTextStyle.copyWith(color: _darkVibrantColor),
          ),
          SizedBox(height: 8,),
          Wrap(
            direction: Axis.horizontal,
            spacing: 8,
            runSpacing: 8,
            children: pokemon.type.map((typeElement) {
              return Chip(
                label: Text(
                  typeValues.reverse[typeElement] ?? "",
                  style: kHeaderTextStyle.copyWith(fontSize: 14),
                ),
                backgroundColor: _darkVibrantColor,
                padding: EdgeInsets.symmetric(horizontal: 4),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBioSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              children: <Widget>[
                Text(
                  pokemon.candy,
                  style: kValueTextStyle.copyWith(
                    color: _darkVibrantColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  "Candy",
                  style: kMetaTextStyle.copyWith(
                    fontSize: 12,
                    color: _darkVibrantColor.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            height: MediaQuery.of(context).size.height * 0.05,
            width: 1.5,
            color: _darkVibrantColor.withValues(alpha: 0.4),
          ),
          Expanded(
            child: Column(
              children: <Widget>[
                Text(
                  pokemon.height,
                  style: kValueTextStyle.copyWith(
                    color: _darkVibrantColor,
                  ),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  "Height",
                  style: kMetaTextStyle.copyWith(
                    fontSize: 12,
                    color: _darkVibrantColor.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            height: MediaQuery.of(context).size.height * 0.05,
            width: 1.5,
            color: _darkVibrantColor.withValues(alpha: 0.4),
          ),
          Expanded(
            child: Column(
              children: <Widget>[
                Text(
                  pokemon.weight,
                  style: kValueTextStyle.copyWith(
                    color: _darkVibrantColor,
                  ),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  "Weight",
                  style: kMetaTextStyle.copyWith(
                    fontSize: 12,
                    color: _darkVibrantColor.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeaknessesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "Weakness",
            style: kSectionTextStyle.copyWith(color: _darkVibrantColor),
          ),
          SizedBox(height: 8,),
          Wrap(
            direction: Axis.horizontal,
            spacing: 8,
            runSpacing: 8,
            children: pokemon.weaknesses.map((typeElement) {
              return Chip(
                label: Text(
                  typeValues.reverse[typeElement] ?? "",
                  style: kHeaderTextStyle.copyWith(fontSize: 14),
                ),
                backgroundColor: _darkVibrantColor,
                padding: EdgeInsets.symmetric(horizontal: 4),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEvolutionsSection() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16),
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            "Evolution",
            style: kTitleTextStyle.copyWith(
              fontSize: 22,
              color: _darkVibrantColor,
            ),
          ),
          SizedBox(height: 16,),
          Wrap(
            spacing: MediaQuery.of(context).size.width * 0.2,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            direction: Axis.horizontal,
            children: pokemonEvolutions
                .map((pokemon) => Column(
                      children: <Widget>[
                        PokemonImage(
                          pokemon.img,
                          width: 100,
                          height: 100,
                          placeholderColor: _darkVibrantColor.withValues(alpha: 0.3),
                        ),
                        SizedBox(height: 4,),
                        Text(
                          pokemon.name,
                          style: kNameTextStyle.copyWith(
                            fontSize: 16,
                            color: _darkVibrantColor,
                          ),
                        ),
                        Text(
                          "#${pokemon.num}",
                          style: kMetaTextStyle.copyWith(
                            color: _darkVibrantColor.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ))
                .toList(),
          )
        ],
      ),
    );
  }


  Widget _buildSpawnSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                "Spawn Chance",
                style: kSectionTextStyle.copyWith(color: _darkVibrantColor),
              ),
              Text("${(pokemon.spawnChance * 100).round()} %",
                style: kValueTextStyle.copyWith(color: _darkVibrantColor),
              ),
            ],
          ),
          SizedBox(height: 12,),
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(4)),
            child: LinearProgressIndicator(
              value: pokemon.spawnChance,
              minHeight: 6,
              valueColor: AlwaysStoppedAnimation<Color>(_darkVibrantColor),
              backgroundColor: _darkVibrantColor.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildBioSection(),
          _buildPokemonTypeSection(),
          _buildWeaknessesSection(),
          _buildSpawnSection(),
          _buildEvolutionsSection(),
        ],
      ),
    );
  }


  Widget _buildAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Pokedex",
              style: kHeaderTextStyle.copyWith(fontSize: 13, color: Colors.white70),
            ),
            Text(
              pokemon.name,
              style: kTitleTextStyle.copyWith(color: Colors.white),
            ),
          ],
        ),
        Text(
          "#${pokemon.id}",
          style: kTitleTextStyle.copyWith(color: Colors.white, fontFeatures: kTabularFigures),
        ),
      ],
    );
  }



  Widget _buildUI() {
    return Scaffold(
      appBar: AppBar(
        title: _buildAppBar(),
        backgroundColor: _darkVibrantColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          children: <Widget>[_buildHeaderSection(), _buildInfoSection()],
        ),
      ),
    );
  }



  Widget _buildLoadingUI() {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }





}
