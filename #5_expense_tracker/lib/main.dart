import 'package:expense_tracker/pages/help_page.dart';
import 'package:expense_tracker/pages/stats_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'components/icon_button.dart';
import 'theme.dart';

void main() => runApp(ExpenseTrackerApp());

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Expense Tracker",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: buildAppTheme(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<IconData> bottomBarIcons = [Icons.calendar_today, Icons.insert_chart, Icons.person_outline];


  double amount = 10;
  int currentTabSelected = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        children: <Widget>[
          _buildBody(),
          Align(alignment: Alignment.bottomCenter,child: _buildBottomBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(66,)),
              gradient: LinearGradient(colors: [Color(0xff682CFC),
                Color(0xffB730F9),],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 32, bottom: 40, left: 24,),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[

                        Text("This week", style: AppText.display,),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text("\$4.12", style: AppText.amountHero,),

                            SizedBox(height: 8,),

                            Text("Total Contributions", style: AppText.label.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),),
                          ],
                        ),

                        Text("Will be collected on Monday",
                          style: AppText.meta.copyWith(
                          color: Colors.white.withValues(alpha: 0.75),
                        ),),
                        
                      ],
                    ),
                  ),
                ),
                Expanded(flex: 2, child: Padding(
                  padding: const EdgeInsets.only(top: 36, bottom: 36, right: 24),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Icon(FontAwesomeIcons.piggyBank.data,
                      color: Color(0xffFB71BC),
                      size: 100,
                    ),
                  ),
                ),),
              ],
            ),
            ),
          ),
        ),
        Expanded(child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 24, left: 24, right: 24,),
              child: Text("Recurring contribution",
                style: AppText.section,
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24,),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  ActionButton(icon: FontAwesomeIcons.minus.data, onTap: () {
                    if (amount == 1) {
                      return;
                    }
                    setState(() {
                      amount--;
                    });
                  }),
                  Text("\$${amount.toStringAsFixed(2)}", style: AppText.amount,),
                  ActionButton(icon: FontAwesomeIcons.plus.data, onTap: () {
                    setState(() {
                      amount++;
                    });
                  }),
                ],
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Flexible(
                    child: Text("Next contribution date:",
                      style: AppText.body.copyWith(
                        color: AppColors.mutedText,
                      ),
                    ),
                  ),
                  SizedBox(width: 16,),
                  Text("15 Oct 2017",
                    style: AppText.label.copyWith(
                      color: AppColors.accentText,
                      fontWeight: FontWeight.w600,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
        
                ],
              ),
            )
        
          ],
        )),
      ],
    );
  }

  Widget _buildBottomBar() {

    return SafeArea(
      top: false,
      child: Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(36), bottomRight: Radius.circular(36),),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 20, offset: Offset(0, 6),),
        ],
      ),
      margin: EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8,),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: IconButton(icon: Icon(bottomBarIcons[0],
                color: currentTabSelected == 0 ? Colors.pink : AppColors.inactiveIcon,
              ), onPressed: () {
                setState(() {
                  currentTabSelected = 0;
                });
              }),
            ),
            Expanded(
              child: IconButton(icon: Icon(bottomBarIcons[1],
                color: currentTabSelected == 1 ? Colors.pink : AppColors.inactiveIcon,
              ), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => StatisticsPage()));
              }),
            ),
            Expanded(
              child: IconButton(icon: Icon(bottomBarIcons[2],
                color: currentTabSelected == 2 ? Colors.pink : AppColors.inactiveIcon,
              ), onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => HelpPage(),));
              }),
            ),
          ]
        ),
      ),
      ),
    );
  }

}



