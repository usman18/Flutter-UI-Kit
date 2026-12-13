import 'package:material_ui/material_ui.dart';
import 'package:appointment_app/constants.dart';

class AppointmentCard extends StatelessWidget {

  final double padding;
  final bool isActive;
  final String name;
  final String dateTime;

  const AppointmentCard({super.key, required this.padding, this.isActive = false, required this.name, required this.dateTime});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: padding),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(kCardRadius)),
          boxShadow: softShadow(opacity: 0.06),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
          child: Row(
            children: <Widget>[
              Stack(
                children: <Widget>[
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: kBlueColor,
                    foregroundColor: Colors.white,
                    child: Text(name.substring(0, 2).toUpperCase(),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 2,
                    child: Container(
                      padding: EdgeInsets.all(2),
                      child: CircleAvatar(
                        radius: 6,
                        backgroundColor: isActive ? Colors.green[700] : Colors.transparent,
                      ),
                    ),
                  )
                ],
              ),

              SizedBox(width: 16,),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: kNameStyle,
                    ),
                    SizedBox(height: 4,),
                    Text(dateTime,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: kMetaStyle,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(Icons.more_vert,
                  color: kIndigoDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
