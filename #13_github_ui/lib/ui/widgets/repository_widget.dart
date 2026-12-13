import 'package:material_ui/material_ui.dart';
import 'package:github_ui/constants.dart';
import 'package:github_ui/ui/widgets/network_picture.dart';

class RepositoryWidget extends StatelessWidget {
  final String profilePic;
  final String username;
  final String repository;

  final String description;


  final String language;
  final int stars;

  const RepositoryWidget({super.key, required this.profilePic, required this.username, required this.repository, required this.description, required this.language, required this.stars});


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      width: MediaQuery.of(context).size.width * 0.65,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300,),
        borderRadius: BorderRadius.all(
          Radius.circular(12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(4)),
                child: NetworkPicture(profilePic,
                  height: 16,
                  width: 16,
                  iconSize: 10,
                ),
              ),
              SizedBox(width: 8,),
              Expanded(
                child: Text(username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: kMetaTextStyle,
                ),
              ),
            ],
          ),
          SizedBox(height: 8,),
          Text(repository,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: kSectionTextStyle,
          ),
          SizedBox(height: 4,),
          Text(description,
            style: kTextStyle.copyWith(fontSize: 14, color: Colors.grey.shade700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 32,),
          Row(
            children: <Widget>[
              CircleAvatar(
                radius: 6,
                backgroundColor: Colors.cyan,
              ),
              SizedBox(width: 8,),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(language, style: kMetaTextStyle.copyWith(color: Colors.grey.shade700),),
              ),
              Spacer(),
              Icon(Icons.star, color: Colors.amber, size: 20,),
              SizedBox(width: 4,),
              Text(stars.toString(), style: kMetaTextStyle.copyWith(
                color: Colors.grey.shade800,
                fontWeight: FontWeight.w600,
                fontFeatures: kTabularFigures,
              ),),
            ],
          )
        ],
      ),
    );
  }
}
