import 'package:material_ui/material_ui.dart';
import 'package:food_ordering_app_ui/components/action_button.dart';
import 'package:food_ordering_app_ui/model/food_item.dart';
import 'package:food_ordering_app_ui/styles.dart';

class FoodItemPage extends StatelessWidget {
  
  final FoodItem foodItem;

  const FoodItemPage({super.key, required this.foodItem,});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            _buildBody(context),
            _buildAppBar(context),
            Align(
              alignment: Alignment.bottomCenter,
              child: _buildBottomBar(context),
            ),
          ],
        ),
      )
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.35,
          width: double.infinity,
          child: FoodImage(url: foodItem.imageUrl),
        ),
        Expanded(
          child: SingleChildScrollView(
            // Leave room for the floating bottom bar.
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(child: Text(foodItem.itemName, style: AppText.itemTitle,)),

                    Icon(Icons.watch_later, color: AppColors.time, size: 18,),
                    SizedBox(width: 4,),
                    Text(foodItem.estimatedTime, style: AppText.meta.copyWith(color: AppColors.time, fontSize: 13),),

                    SizedBox(width: 12,),

                    Icon(Icons.star_border, color: AppColors.rating, size: 18,),
                    SizedBox(width: 4,),
                    Text(foodItem.rating, style: AppText.meta.copyWith(color: AppColors.rating, fontSize: 13),),

                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16,),
                  child: Text("${foodItem.price}\$", style: AppText.priceLarge,),
                ),

                Text("Some random text picked from somewhere just to get plenty of text, so please ignore what follows next. This application makes it possible using the convenient interface not only to order an interesting dish for yourself, but also to pay for the entire order with the ability to leave a tip to the waiter.",
                  style: AppText.body,
                )

              ],
            ),
          )
        ),
      ],
    );
  }


  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          ActionButton(icon: Icons.arrow_back_ios_new, onTap: () => Navigator.pop(context),),
          ActionButton(icon: Icons.add_shopping_cart,),
        ],
      ),
    );
  }


  Widget _buildBottomBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        height: 56,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              width: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.button)),
                boxShadow: AppShadows.soft,
              ),
              child: Icon(Icons.favorite_border, color: Theme.of(context).colorScheme.secondary,),
            ),
            SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 16,),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadius.button,))),
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  minimumSize: Size(88, 36),
                ),
                child: Text("Add to Cart", style: AppText.button,),
              ),
            ),
          ],
        ),
      ),
    );
  }



}
