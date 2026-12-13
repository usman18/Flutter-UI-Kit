import 'package:material_ui/material_ui.dart';

const kPrimaryColor = Color(0xff186049);
const kBorderColor = Color(0xffE4D5C7);
const kBackgroundWhiteColor = Color(0xffF8F6F5);

const kAmounts = ["50", "100", "250", "500"];


// Gilroy ships two weights here: Light (300) and ExtraBold (800).
// Regular text renders Light, anything SemiBold or heavier renders ExtraBold.

const kTextStyle = TextStyle(
  fontWeight: FontWeight.bold,
);

/// Section headers ("How much would you like to send", "Choose a recipient").
const kSectionTextStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.2,
);

/// The big amount: Light, with tabular figures so it doesn't jitter while sliding.
const kAmountTextStyle = TextStyle(
  color: kPrimaryColor,
  fontSize: 44,
  fontWeight: FontWeight.w300,
  letterSpacing: -1,
  fontFeatures: [FontFeature.tabularFigures()],
);

/// Small bold labels: amount chips, recipient names, buttons.
const kLabelTextStyle = TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w800,
  fontFeatures: [FontFeature.tabularFigures()],
);

const kCornerRadius = 12.0;

