import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tour_info_app/components/label.dart';
import 'package:tour_info_app/components/transparent_button.dart';
import 'package:tour_info_app/text_styles.dart';
import 'package:tour_info_app/tours_provider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import 'model/tour.dart';

void main() => runApp(TourApp());

class TourApp extends StatelessWidget {
  const TourApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: false,
        fontFamily: kFontFamily,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ToursProvider toursProvider = ToursProvider();
  late Tour currentTour;

  @override
  void initState() {
    super.initState();
    currentTour = toursProvider.nextTour();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: <Widget>[
        _buildBackground(),
        _buildGradient(),
        Positioned(top: MediaQuery.of(context).size.height * 0.45,
          left: 24,
          right: 24,child: _buildContentUI(),
        ),
        Positioned(bottom: 24 + MediaQuery.of(context).padding.bottom,
          left: 40,
          right: 40,child: _buildControlButtons(),
        ),

      ],
    ));
  }


  Widget _buildGradient() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.8)],
          stops: [0.3,1],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }


  Widget _buildBackground() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.8)],
          stops: [0.7,1],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      height: double.infinity,
      child: CachedNetworkImage(
        imageUrl: currentTour.coverPic,
        fit: BoxFit.cover,
        placeholder: (context, url) => _buildImagePlaceholder(Icons.landscape_rounded),
        errorWidget: (context, url, error) => _buildImagePlaceholder(Icons.image_not_supported_outlined),
      ),
    );
  }

  // Soft tinted backdrop shown while the cover photo loads or if it fails.
  Widget _buildImagePlaceholder(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff2A3140), Color(0xff161A22)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      alignment: Alignment(0, -0.4),
      child: Icon(icon,
        size: 64,
        color: Colors.white.withValues(alpha: 0.18),
      ),
    );
  }


  Widget _buildControlButtons() {
    return Row(
      children: <Widget>[
        Expanded(
          child: TransparentButton(text: "Previous",
            onTap: () {
              setState(() {
                currentTour = toursProvider.previousTour();
              });
            },
          ),
        ),
        SizedBox(
          width: 12,
        ),
        Expanded(
          child: TransparentButton(text: "Next",
            onTap: () {
              setState(() {
                currentTour = toursProvider.nextTour();
              });
            },
          ),
        ),
      ],
    );
  }


  Widget _buildContentUI() {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(currentTour.tourName,
          style: kTourTitleStyle,
        ),

        SizedBox(height: 8,),

        Row(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: RatingBar.builder(
                itemCount: 5,
                rating: currentTour.rating,
                itemBuilder: (context, index) => Icon(Icons.star, color: Colors.amber,),
                itemSize: 20,
                itemSpacing: 12,
                unratedColor: Colors.grey[200],
                direction: Axis.horizontal,
              ),
            ),
            SizedBox(
              width: 8,
            ),
            Text(currentTour.rating.toStringAsFixed(1),
              style: kRatingStyle,
            ),
          ],
        ),

        SizedBox(height: 16,),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Label(title: currentTour.tourTime,
              icon: Icons.timer,
              subTitle: "Tour time",
            ),
            Label(title: currentTour.price,
              icon: Icons.label,
              subTitle: "Price",
            ),
            Label(title: currentTour.placesCount,
              icon: Icons.place,
              subTitle: "Places",
            ),
            Label(title: currentTour.closeHrs,
              icon: Icons.fullscreen_exit,
              subTitle: "Close",
            ),



          ],
        ),

      ],
    );



  }
}
