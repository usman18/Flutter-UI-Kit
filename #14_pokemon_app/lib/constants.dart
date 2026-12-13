import 'package:material_ui/material_ui.dart';

const kPrimaryColor = Color(0xFF1E88E5);

// Type scale (Space Grotesk). Titles bold and slightly tight, section
// headers SemiBold, body Regular, meta text smaller and softer, numbers tabular.
const kTabularFigures = [FontFeature.tabularFigures()];

const kTitleTextStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.3);
const kSectionTextStyle = TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.2);
const kNameTextStyle = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: -0.2);
const kMetaTextStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontFeatures: kTabularFigures);

const kCardRadius = 16.0;
