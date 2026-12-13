import 'package:carousel_slider/carousel_slider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:payments_app_ui/widgets/round_button.dart';
import 'package:payments_app_ui/widgets/round_corner_button.dart';
import 'package:payments_app_ui/widgets/round_corner_image.dart';

import '../constants.dart';
import '../recipients_provider.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  int amount = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Send Money",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300, letterSpacing: 0.2),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      backgroundColor: kPrimaryColor,
      body: _buildBody(),
      bottomNavigationBar: _buildButtonsSection(),
    );
  }

  Widget _buildBody() {
    return Container(
      margin: EdgeInsets.only(top: 48),
      height: double.maxFinite,
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(48),
          topLeft: Radius.circular(48),
        ),
        color: Colors.white,
      ),
      child: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 32,
            ),
            child: Text(
              "How much would you like to send",
              textAlign: TextAlign.center,
              style: kSectionTextStyle.copyWith(color: Colors.grey.shade700),
            ),
          ),
          Divider(color: Colors.grey.shade200, height: 1,),
          _buildAmountSection(),
          _buildRecepientsSection(),
        ],
      ),
    );
  }

  Widget _buildAmountSection() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              RoundButton(
                onTap: () {
                  setState(() {
                    amount--;
                  });
                },
                icon: Icons.remove,
              ),
              // Scales down rather than overflowing for 4-digit amounts on narrow phones.
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "\$ $amount",
                    maxLines: 1,
                    style: kAmountTextStyle,
                  ),
                ),
              ),
              RoundButton(
                onTap: () {
                  setState(() {
                    amount++;
                  });
                },
                icon: Icons.add,
              ),
            ],
          ),
          Slider(
            value: amount.toDouble(),
            onChanged: (newValue) {
              setState(() {
                amount = newValue.toInt();
              });
            },
            min: 10,
            max: 2000,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: kAmounts.map((amount) {
                return RoundCornerButton(
                  text: amount,
                  onTap: () {
                    setState(() {
                      this.amount = int.parse(amount);
                    });
                  },
                );
              }).toList(),
            ),
          ),
          Divider(color: Colors.grey.shade200, height: 1,),
        ],
      ),
    );
  }

  Widget _buildRecepientsSection() {
    return Container(
      color: kBackgroundWhiteColor,
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16,
            ),
            child: Text("Choose a recipient",
              style: kSectionTextStyle.copyWith(color: Colors.grey.shade600),
            ),
          ),
          CarouselSlider(
            items: RecipientsProvider.recipients.map((recipient) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  RoundCornerImage(
                    imageUrl: recipient.imageUrl,
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text(
                    recipient.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kLabelTextStyle.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              );
            }).toList(),
            options: CarouselOptions(
              enableInfiniteScroll: true,
              initialPage: 0,
              height: 150,
              viewportFraction: 0.3,
              enlargeCenterPage: true,
              enlargeStrategy: CenterPageEnlargeStrategy.height,
              scrollDirection: Axis.horizontal,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildButtonsSection() {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(kCornerRadius)));
    return Container(
      color: kBackgroundWhiteColor,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton(onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.grey.shade700,
                    minimumSize: Size(88, 48),
                    elevation: 0,
                    shape: shape,
                  ),
                  child: Text("Cancel",
                    style: kLabelTextStyle.copyWith(fontSize: 15),
                  ),
                ),
              ),
              SizedBox(
                width: 16,
              ),
              Expanded(
                child: ElevatedButton(onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: Size(88, 48),
                    // Soft green-tinted shadow instead of the grey default.
                    elevation: 4,
                    shadowColor: kPrimaryColor.withValues(alpha: 0.4),
                    shape: shape,
                  ),
                  child: Text("Send",
                    style: kLabelTextStyle.copyWith(fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
