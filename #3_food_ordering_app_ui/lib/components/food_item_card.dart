import 'package:material_ui/material_ui.dart';

import '../styles.dart';

class FoodItemCard extends StatelessWidget {
  final String imageUrl;
  final String itemName;
  final String estimatedTime;
  final String rating;
  final String price;

  const FoodItemCard({super.key, required this.imageUrl, required this.itemName, required this.estimatedTime, required this.rating, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.card)),
          boxShadow: AppShadows.soft,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.card,),),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                child: FoodImage(url: imageUrl),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(itemName,
                      style: AppText.cardTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: <Widget>[
                        Icon(Icons.watch_later, color: AppColors.time, size: 16,),
                        SizedBox(width: 4,),
                        Flexible(
                          child: Text(estimatedTime,
                            style: AppText.meta.copyWith(color: AppColors.time),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        SizedBox(width: 8,),

                        Icon(Icons.star_border, color: AppColors.rating, size: 16,),
                        SizedBox(width: 4,),
                        Text(rating, style: AppText.meta.copyWith(color: AppColors.rating),),

                      ],
                    ),
                    SizedBox(height: 8),
                    Text("$price \$", style: AppText.priceSmall),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }



}
