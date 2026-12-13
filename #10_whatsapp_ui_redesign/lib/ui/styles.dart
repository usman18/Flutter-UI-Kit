import 'package:material_ui/material_ui.dart';

const String kFontFamily = 'Nunito';

// Styles name the family themselves because AppBar/TabBar text styles are
// not merged with ThemeData.fontFamily.
// Typography: app title bold with tighter tracking, names SemiBold/Bold,
// body Regular, meta text smaller and lower contrast.
const TextStyle kAppTitleStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 22,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.3,
);

const TextStyle kActiveTabTextStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 16,
  fontWeight: FontWeight.w700,
);

const TextStyle kInactiveTabTextStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 14,
  fontWeight: FontWeight.w600,
);

const TextStyle kChatNameStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 16,
  fontWeight: FontWeight.w700,
  color: Colors.black87,
);

const TextStyle kChatMessageStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: Color(0xff6B7280),
);

const TextStyle kMetaStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 12,
  fontWeight: FontWeight.w500,
  color: Color(0xff8A8F98),
);

const TextStyle kCountStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 10,
  fontWeight: FontWeight.w700,
  color: Colors.white,
  height: 1,
  fontFeatures: [FontFeature.tabularFigures()],
);

const TextStyle kNavLabelStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 12,
  fontWeight: FontWeight.w600,
  color: Color(0xff757575),
);

const TextStyle kMenuItemStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 15,
  fontWeight: FontWeight.w600,
  color: Colors.blueGrey,
);
