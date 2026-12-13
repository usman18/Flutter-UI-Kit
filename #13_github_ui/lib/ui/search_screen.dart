import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Screen", style: kTitleTextStyle,),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text("Not constructed for brevity \n (You could go ahead and do it as an exercise)",
            textAlign: TextAlign.center,
            style: kTextStyle.copyWith(color: Colors.grey.shade600, height: 1.5),
          ),
        ),
      ),
    );
  }
}
