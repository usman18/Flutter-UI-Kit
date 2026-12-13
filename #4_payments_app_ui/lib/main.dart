import 'package:material_ui/material_ui.dart';
import 'package:payments_app/provider/transactions_provider.dart';
import 'dart:math';

import 'model/transaction.dart';
import 'styles.dart';

void main() => runApp(PaymentsApp());

class PaymentsApp extends StatelessWidget {
  const PaymentsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Same as ThemeData.dark(useMaterial3: false), plus the app font.
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: false,
        fontFamily: 'Manrope',
        primaryColor: AppColors.surface,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.surface),
      ),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Random _random = Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 72,
        title: Padding(
          padding: const EdgeInsets.only(
            top: 12,
            bottom: 8,
            left: 8,
            right: 8,
          ),
          child: Text(
            "Payments App",
            style: AppText.screenTitle,
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          // The last section pads itself for the home indicator.
          padding: EdgeInsets.zero,
          children: <Widget>[
            _buildCardSection(),
            _buildSendMoneySection(context),
            _buildTransactionsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildCardSection() {
    return Container(
      color: Theme.of(context).primaryColor,
      child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          padding: EdgeInsets.all(
            24,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(
              16,
            )),
            boxShadow: [
              BoxShadow(
                color: Color(0xffC147EF).withValues(alpha: 0.28),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ],
            gradient: LinearGradient(
              colors: [
                Color(0xffBC63F3),
                Color(0xffC147EF),
                Color(0xffDB61E7),
                Color(0xffE863EC),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "BALANCE",
                style: AppText.cardOverline,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: <Widget>[
                    Text(
                      "\$",
                      style: AppText.currency,
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Text(
                      "14,530",
                      style: AppText.balance,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Text(
                "CARD NUMBER",
                style: AppText.cardOverline,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "1234 1234 1234 1234",
                  style: AppText.cardNumber,
                ),
              ),
            ],
          ),
      ),
    );
  }

  // ignore: unused_element
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 24,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(
            Icons.search,
            size: 30,
          )
        ],
      ),
    );
  }

  Widget _buildTransactionsSection(BuildContext context) {
    return Container(
      color: AppColors.surface,
      // Extend the section under the home indicator instead of leaving a gap.
      padding: EdgeInsets.only(bottom: 8 + MediaQuery.of(context).padding.bottom),
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  "LAST MOVEMENTS",
                  style: AppText.overline,
                ),
                Text(
                  "SEE MORE",
                  style: AppText.overline,
                ),
              ],
            ),
          ),
          ListView.builder(
            itemBuilder: (_, position) {
              Transaction transaction = TransactionsProvider.transactions[position];
              return ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                leading: _buildAvatar(transaction),
                title: Text(transaction.name, style: AppText.listTitle),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(transaction.timestamp, style: AppText.listMeta),
                ),
                trailing: Text(
                  transaction.amount,
                  style: AppText.amount,
                ),
              );
            },
            itemCount: TransactionsProvider.transactions.length,
            shrinkWrap: true,
            physics: ClampingScrollPhysics(),
          ),
        ],
      ),
    );
  }

  Widget _buildSendMoneySection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      color: Theme.of(context).primaryColor,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              "SEND MONEY",
              style: AppText.overline,
            ),
          ),
          Row(
            children: TransactionsProvider.transactions.map((transaction) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    _buildAvatar(transaction),
                    SizedBox(
                      height: 8,
                    ),
                    SizedBox(
                      width: 64,
                      child: Text(
                        transaction.name,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.contactName,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// Initials avatar. Keeps the original random colours, but fully opaque and
  /// at a fixed lightness so the white initials are always readable.
  Widget _buildAvatar(Transaction transaction) {
    return CircleAvatar(
      radius: 25,
      backgroundColor: HSLColor.fromAHSL(
        1,
        _random.nextDouble() * 360,
        0.5,
        0.38,
      ).toColor(),
      child: Text(
        transaction.name.substring(0, 2).toUpperCase(),
        style: AppText.initials,
      ),
    );
  }
}
