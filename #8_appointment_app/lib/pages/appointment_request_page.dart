import 'package:appointment_app/components/patient_photo.dart';
import 'package:appointment_app/constants.dart';
import 'package:material_ui/material_ui.dart';

class AppointmentRequestPage extends StatelessWidget {
  const AppointmentRequestPage({super.key});

  // The photo row straddles the bottom edge of the blue header.
  static const double _photoBoxSize = 112; // 100 photo + 2 * 6 white border
  static const double _photoOverlap = _photoBoxSize / 2;

  @override
  Widget build(BuildContext context) {
    final headerHeight = MediaQuery.of(context).size.height * 0.35;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.topLeft,
        children: <Widget>[
          _buildBackground(context, headerHeight),
          Positioned(
            top: headerHeight - _photoOverlap,
            left: 40,
            child: _buildContentUI(),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: BackButton(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground(BuildContext context, double headerHeight) {
    return Column(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(112)),
            color: kBlueColor,
          ),
          height: headerHeight,
          child: SafeArea(
            bottom: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: _photoOverlap / 2),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "12 Jan 2020, \n8am - 10 am",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.6,
                      height: 1.2,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(40, _photoOverlap + 24, 40, 32),
            children: <Widget>[
              Text(
                "Louis",
                style: kScreenTitleStyle.copyWith(fontSize: 44, letterSpacing: -1.2, height: 1.1),
              ),
              Text(
                "Patterson",
                style: kScreenTitleStyle.copyWith(fontSize: 44, letterSpacing: -1.2, height: 1.1),
              ),
              SizedBox(
                height: 24,
              ),
              Text(
                "Comment",
                style: kSectionHeaderStyle.copyWith(fontSize: 16),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                "Hello Dr. Peterson, I am going to bring my complete blood count analysis with me",
                style: kBodyStyle,
              ),
              SizedBox(
                height: 8,
              ),
              _buildDocumentAttachmentWidget(),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildContentUI() {
    return Row(
      children: <Widget>[
        Hero(
          tag: 1,
          child: Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(20))
            ),
            child: PatientPhoto(size: 100),
          ),
        ),
        SizedBox(
          width: 16,
        ),
        Container(
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 35,
            foregroundColor: Colors.white,
            backgroundColor: kBlueLight,
            child: Icon(Icons.call),
          ),
        ),
      ],
    );
  }



  Widget _buildDocumentAttachmentWidget() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Color(0xffE7F8FA),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              width: 4,
              color: kBlueLight,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Transform.rotate(
                angle: 3.14 / 180 * 45,
                child: Icon(
                  Icons.attach_file,
                  color: kBlueLight,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "Complete blood count",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: kNameStyle,
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    Text(
                      "05 Mar 2020",
                      style: kMetaStyle,
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
