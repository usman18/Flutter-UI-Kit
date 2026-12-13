import 'package:appointment_app/pages/appointment_request_page.dart';
import 'package:material_ui/material_ui.dart';
import 'components/appointment_card.dart';
import 'components/patient_photo.dart';
import 'constants.dart';

void main() => runApp(AppointmentApp());

class AppointmentApp extends StatelessWidget {
  const AppointmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: kFontFamily,
        primaryColor: Colors.white, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xff2B7EFF)),
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        iconTheme: IconThemeData(
          color: kIndigoDark,
        ),
        elevation: 0,
        leading: Icon(Icons.drag_handle),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.calendar_today),
          ),
        ],
      ),
      backgroundColor: kBackgroundColor,
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: _buildHeaderSection(),
          ),
          SliverToBoxAdapter(
            child: _buildAppointmentRequestSection(),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 8),
              child: Text("Next Appointments",
                style: kSectionHeaderStyle,
              ),
            ),
          ),

          SliverList(delegate: SliverChildListDelegate(
            [
              AppointmentCard(name: "Dorothy Nelson", dateTime: "09 Jan 2020, 8am - 10am", padding: 16,),
              AppointmentCard(name: "Carl Pope", dateTime: "09 Jan 2020, 11am - 02pm", padding: 16,),
              AppointmentCard(name: "Ora Murray", dateTime: "10 Jan 2020, 9am - 10am", padding: 16,),
              AppointmentCard(name: "Dorothy Nelson", dateTime: "09 Jan 2020, 8am - 10am", padding: 16,),
              AppointmentCard(name: "Carl Pope", dateTime: "09 Jan 2020, 11am - 02pm", padding: 16,),
              AppointmentCard(name: "Ora Murray", dateTime: "10 Jan 2020, 9am - 10am", padding: 16,),
            ],
          ),
          ),

          SliverSafeArea(
            top: false,
            sliver: SliverToBoxAdapter(child: SizedBox(height: 16)),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.only(left: 28, right: 28, top: 16, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "Welcome Back!",
            style: kGreetingStyle,
          ),
          SizedBox(
            height: 4,
          ),
          Text(
            "Doctor Peterson",
            style: kScreenTitleStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentRequestSection() {
    const borderRadius = BorderRadius.all(Radius.circular(kLargeCardRadius));
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 28, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: softShadow(opacity: 0.12),
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Material(
          color: Colors.white,
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => AppointmentRequestPage()));
            },
            child: Column(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.fromLTRB(16, 16, 8, 16),
                  color: kBlueColor,
                  child: Column(
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text("Appointment Request",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),

                          Icon(Icons.more_vert,
                            color: Colors.white.withValues(alpha: 0.8),
                          )
                        ],
                      ),

                      SizedBox(height: 8,),

                      Row(
                        children: <Widget>[
                          Icon(Icons.watch_later,
                            color: Colors.white,
                            size: 20,
                          ),

                          SizedBox(width: 8,),

                          Expanded(
                            child: Text("12 Jan 2020, 8am - 10am",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),

                        ],
                      ),

                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Hero(
                            tag: 1,
                            child: PatientPhoto(size: 56),
                          ),

                          SizedBox(width: 16,),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("Louis",
                                  style: kNameStyle,
                                ),
                                SizedBox(height: 2,),
                                Text("Patterson",
                                  style: kNameStyle,
                                )
                              ],
                            ),
                          ),

                          Icon(Icons.info_outline,
                            color: kBlueColor,
                            size: 24,
                          )
                        ],
                      ),

                      SizedBox(
                        height: 16,
                      ),

                      Row(
                        children: <Widget>[
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: TextButton(onPressed: (){},
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    backgroundColor: kBlueColor,
                                    padding: EdgeInsets.symmetric(horizontal: 16),
                                    minimumSize: Size(88, 44),
                                    textStyle: kButtonLabelStyle,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(22))),
                                  ),
                                  child: Text("ACCEPT",),
                                ),
                              ),
                            ),

                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: TextButton(onPressed: (){},
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.grey[700],
                                    backgroundColor: Colors.grey[200],
                                    padding: EdgeInsets.symmetric(horizontal: 16),
                                    minimumSize: Size(88, 44),
                                    textStyle: kButtonLabelStyle,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(22))),
                                  ),
                                  child: Text("DECLINE",),
                                ),
                              ),
                            ),

                        ],
                      )


                    ],
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
