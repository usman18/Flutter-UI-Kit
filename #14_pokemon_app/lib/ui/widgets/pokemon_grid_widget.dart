import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/model/pokemon.dart';
import 'package:pokemon_app/ui/widgets/pokemon_image.dart';

import '../../constants.dart';


class PokemonGridWidget extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonGridWidget({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      // Soft blue-tinted shadow instead of the heavy elevation 12.
      elevation: 4,
      shadowColor: kPrimaryColor.withValues(alpha: 0.35),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(kCardRadius))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          // Takes the space left above the info panel, so tall artwork can
          // never push the card into an overflow.
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Hero(
                tag: pokemon.id,
                child: PokemonImage(pokemon.img, placeholderColor: kPrimaryColor.withValues(alpha: 0.3)),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(kCardRadius), bottomRight: Radius.circular(kCardRadius),
              topRight: Radius.circular(24)
              ),
              color: kPrimaryColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(pokemon.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: kNameTextStyle.copyWith(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 6,),
                Text("Height ${pokemon.height}", style: kMetaTextStyle.copyWith(color: Colors.white.withValues(alpha: 0.85)),),
                SizedBox(height: 2,),
                Text("Weight ${pokemon.weight}", style: kMetaTextStyle.copyWith(color: Colors.white.withValues(alpha: 0.85)),),
              ],
            ),
          )
        ],
      ),
    );
  }
}
