import 'package:material_ui/material_ui.dart';
import 'package:food_ordering_app_ui/components/food_item_card.dart';
import 'package:food_ordering_app_ui/pages/food_item_page.dart';
import 'package:food_ordering_app_ui/providers/food_items_provider.dart';
import 'package:food_ordering_app_ui/styles.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: TextStyle(fontSize: 15, color: AppColors.inkMuted,),
              prefixIcon: Icon(Icons.search, size: 20,),
            ),
          ),
        ),
        Expanded(
          child: Container(
            margin: EdgeInsets.only(top: 32,),
            padding: EdgeInsets.only(left: 12, right: 12,),
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(36,),),
            ),
            child: GridView.count(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              physics: ClampingScrollPhysics(),
              padding: EdgeInsets.only(top: 16, bottom: 16),
              children: FoodItemsProvider.items.map((item) {
                return GestureDetector(
                  child: FoodItemCard(
                    imageUrl: item.imageUrl,
                    itemName: item.itemName,
                    estimatedTime: item.estimatedTime,
                    rating: item.rating,
                    price: item.price,
                  ),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FoodItemPage(foodItem: item,))),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
