import 'package:material_ui/material_ui.dart';
import 'package:payments_app_ui/screens/payments_screen.dart';
import 'constants.dart';

void main() {
  runApp(PaymentsApp());
}

class PaymentsApp extends StatelessWidget {
  const PaymentsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: kPrimaryColor,
        fontFamily: 'Gilroy',
        sliderTheme: SliderThemeData(
          activeTrackColor: kPrimaryColor,
          thumbColor: kPrimaryColor,
          inactiveTrackColor: Colors.grey.shade200,
        ), colorScheme: ColorScheme.fromSwatch().copyWith(secondary: kPrimaryColor),
        appBarTheme: AppBarTheme(backgroundColor: kPrimaryColor, foregroundColor: Colors.white),
      ),
      home: PaymentsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }

}
