import 'package:material_ui/material_ui.dart';

const Color kPrimaryColor = Color(0xffffffff);
const Color kBlueColor = Color(0xff256fff);
const Color kBlueLight = Color(0xff3ecdff);
const Color kIndigoDark = Color(0xff2c3550);
const Color kIndigoLight = Color(0xff7080b3);
const Color kBackgroundColor = Color(0xffF3F6FF);

const String kFontFamily = 'DMSans';

// Typography: titles bold with tighter tracking, section headers SemiBold,
// body Regular, meta text smaller and lower contrast.
const TextStyle kScreenTitleStyle = TextStyle(
  color: kIndigoDark,
  fontSize: 34,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.8,
  height: 1.15,
);

const TextStyle kGreetingStyle = TextStyle(
  color: kIndigoLight,
  fontSize: 20,
  fontWeight: FontWeight.w400,
);

const TextStyle kSectionHeaderStyle = TextStyle(
  color: kIndigoLight,
  fontSize: 14,
  fontWeight: FontWeight.w600,
  letterSpacing: 0.2,
);

const TextStyle kNameStyle = TextStyle(
  color: kIndigoDark,
  fontSize: 16,
  fontWeight: FontWeight.w600,
  height: 1.25,
);

const TextStyle kBodyStyle = TextStyle(
  color: kIndigoDark,
  fontSize: 17,
  fontWeight: FontWeight.w400,
  height: 1.5,
);

const TextStyle kMetaStyle = TextStyle(
  color: kIndigoLight,
  fontSize: 13,
  fontWeight: FontWeight.w500,
  fontFeatures: [FontFeature.tabularFigures()],
);

// ButtonStyle.textStyle is not merged with the theme font, so name it here.
const TextStyle kButtonLabelStyle = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 14,
  fontWeight: FontWeight.w600,
  letterSpacing: 0.8,
);

// Shape and elevation
const double kCardRadius = 16;
const double kLargeCardRadius = 20;

List<BoxShadow> softShadow({double opacity = 0.08}) => [
      BoxShadow(
        color: kIndigoDark.withValues(alpha: opacity),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ];
