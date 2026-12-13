import 'package:material_ui/material_ui.dart';
import 'package:pokemon_app/model/pokemon.dart';
import 'package:pokemon_app/ui/widgets/pokemon_image.dart';

import '../../constants.dart';


class PokemonListWidget extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonListWidget({super.key, required this.pokemon});


  @override
  Widget build(BuildContext context) {
    return Card(
      // Soft blue-tinted shadow instead of the heavy elevation 12.
      elevation: 4,
      shadowColor: kPrimaryColor.withValues(alpha: 0.35),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(kCardRadius), bottomRight: Radius.circular(kCardRadius))),
      child: Row(
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(8),
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(kCardRadius),
                bottomRight: Radius.circular(kCardRadius),
              ),
            ),
            child: Hero(
              tag: pokemon.id,
              child: PokemonImage(
                pokemon.img,
                fit: BoxFit.contain,
                placeholderColor: Colors.white54,
              ),
            ),
          ),
          SizedBox(width: 16,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(pokemon.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: kNameTextStyle.copyWith(color: kPrimaryColor),
                ),
                SizedBox(height: 8,),
                Text("Height ${pokemon.height}", style: kMetaTextStyle.copyWith(color: kPrimaryColor.withValues(alpha: 0.8)),),
                SizedBox(height: 4,),
                Text("Weight ${pokemon.weight}", style: kMetaTextStyle.copyWith(color: kPrimaryColor.withValues(alpha: 0.8)),),
              ],
            ),
          ),
          SizedBox(width: 8,),
        ],
      ),
    );
  }
}
