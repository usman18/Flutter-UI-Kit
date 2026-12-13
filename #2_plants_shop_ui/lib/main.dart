import 'package:material_ui/material_ui.dart';
import 'package:plants_shop_ui/components/feature_row.dart';

import 'components/label.dart';
import 'components/size_card.dart';
import 'styles.dart';

void main() => runApp(PlantsApp());

class PlantsApp extends StatelessWidget {
  const PlantsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlantScreen(),
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'Outfit',
        primaryColor: AppColors.background,
        primaryColorDark: AppColors.background,
      ),
    );
  }
}

class PlantScreen extends StatelessWidget {
  const PlantScreen({super.key});

  static const String _plantImageUrl =
      "https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Fthumbs.dreamstime.com%2Fb%2Fyucca-palm-tree-pot-young-plant-many-green-leaves-black-background-56128357.jpg&f=1&nofb=1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 9,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(56), bottomRight: Radius.circular(56)),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Text("Rubber Tree",
                                  textAlign: TextAlign.center,
                                  style: AppText.screenTitle,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12,),
                                child: Text("Robust and dramatic, with glossy leaves",
                                  textAlign: TextAlign.center,
                                  style: AppText.subtitle,
                                ),
                              ),
                              SizedBox(height: 12,),
                              Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Expanded(child: Label(label : "Easy to grow", color: Colors.green,)),
                                    Expanded(child: Label(label : "Air cleaner", color: Colors.blue,)),
                                  ],
                                ),
                              ),
                              SizedBox(height: 32,),
                              _buildFeaturesSection(),
                              SizedBox(height: 16,),
                            ],
                          ),
                        ),
                        _buildPlantImage(),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16,),
                      child: Text("Sizes Available", style: AppText.sectionHeader),
                    ),
                    SizedBox(height: 16,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: <Widget>[
                          SizeCard(size: "10''",),
                          SizeCard(size: "15''",),
                          SizeCard(size: "20''",),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),),
          Expanded(child: SafeArea(top: false, child: _buildBottomButton()),),
        ],
      )
    );
  }

  Widget _buildPlantImage() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.card),),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      margin: EdgeInsets.all(16),
      height: 300,
      width: 120,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.card - 1)),
        child: Image.network(
          _plantImageUrl,
          webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
          loadingBuilder: (context, child, progress) =>
              progress == null ? child : _imagePlaceholder(loading: true),
          errorBuilder: (context, error, stackTrace) => _imagePlaceholder(),
        ),
      ),
    );
  }

  Widget _imagePlaceholder({bool loading = false}) {
    return Container(
      color: AppColors.surface,
      alignment: Alignment.center,
      child: loading
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.sage),
            )
          : Icon(Icons.local_florist_outlined, color: AppColors.sage, size: 32),
    );
  }

  Widget _buildBottomButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text("Add to Cart - ", style: AppText.cta),
        Text("\$55", style: AppText.price),
      ],
    );
  }

  Widget _buildFeaturesSection() {

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(AppRadius.card), topRight: Radius.circular(AppRadius.card),),
      ),
      child: Column(
        children: <Widget>[
          FeatureRow(icon: Icons.pin_drop, feature: "Every 7 days",),
          FeatureRow(icon: Icons.wb_sunny, feature: "Needs sun",),
          FeatureRow(icon: Icons.thermostat, feature: "Minimum of 1C",),
        ],
      ),
    );

  }


}
