import 'package:material_ui/material_ui.dart';

const String kFontFamily = 'Poppins';

// Soft shadow so white text stays readable over bright cover photos.
const List<Shadow> kTextShadow = [
  Shadow(color: Color(0x66000000), blurRadius: 16, offset: Offset(0, 2)),
];

const TextStyle kTourTitleStyle = TextStyle(
  fontSize: 40,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.6,
  height: 1.1,
  shadows: kTextShadow,
);

const TextStyle kRatingStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  shadows: kTextShadow,
);

const TextStyle kStatValueStyle = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.w600,
  height: 1.2,
  fontFeatures: [FontFeature.tabularFigures()],
  shadows: kTextShadow,
);

const TextStyle kStatLabelStyle = TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: Colors.white70,
);

const TextStyle kButtonStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  letterSpacing: 0.2,
);
