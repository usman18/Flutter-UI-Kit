import 'package:material_ui/material_ui.dart';

const double kBottomNavCornerRadius = 30;

const Color kPrimaryColor = Color(0xff353036);
const Color kGrey = Color(0xff5d585e);
const Color kYellow = Color(0xffe3ad33);
const Color kBlue = Color(0xff49d4cd);
const Color kRed = Color(0xffef1d41);


// Typography. The font family (Urbanist) is set once on the ThemeData, so
// these only describe size, weight and spacing.
const TextStyle kScreenTitleStyle = TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.3,
  color: Colors.white,
);

const TextStyle kSongTitleStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.1,
);

const TextStyle kSongSubtitleStyle = TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w500,
  color: Color(0xffC9C3C9),
);

const TextStyle kOverlineStyle = TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.w600,
  letterSpacing: 0.3,
  color: Color(0xffC9C3C9),
);

const TextStyle kTimeStyle = TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w600,
  color: Color(0xffC9C3C9),
  fontFeatures: [FontFeature.tabularFigures()],
);
