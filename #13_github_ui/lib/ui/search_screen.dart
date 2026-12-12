import 'package:material_ui/material_ui.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Screen"),
      ),
      body: Center(
        child: Text("Not constructed for brevity \n (You could go ahead and do it as an excercise)",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
