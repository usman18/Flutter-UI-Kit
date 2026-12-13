import 'package:material_ui/material_ui.dart';
import 'package:github_ui/constants.dart';
import 'package:github_ui/providers/repository_provider.dart';
import 'package:github_ui/ui/widgets/repository_widget.dart';
import 'package:github_ui/ui/widgets/network_picture.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String profilePic = kProfilePic;

  final String homeImage =
      "https://external-content.duckduckgo.com/iu/?u=http%3A%2F%2Ficons.iconarchive.com%2Ficons%2Fgoogle%2Fnoto-emoji-travel-places%2F1024%2F42486-house-icon.png&f=1&nofb=1";

  final String bio = "Flutter & Android Developer | Writer(Android) | Open Source | Freelancer | UI & UX Enthusiast";

  String twitterUrl = "https://twitter.com/khan_usman_18";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        elevation: 0,
        iconTheme: IconThemeData(
          color: kAccentColor,
        ),
        actions: <Widget>[
          IconButton(icon: Icon(Icons.share), onPressed: () {}),
          IconButton(icon: Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: <Widget>[
          _buildInfoSection(),
          SizedBox(
            height: 16,
          ),
          _buildPinnedSection(),
          SizedBox(height: 16,),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(8),
                  ),
                  child: NetworkPicture(
                    profilePic,
                    height: 60,
                    width: 60,
                  ),
                ),
                SizedBox(
                  width: 16,
                ),
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          "Usman Khan",
                          style: kTitleTextStyle.copyWith(fontSize: 22, letterSpacing: -0.5),
                        ),
                        SizedBox(height: 2,),
                        Text(
                          "usman18",
                          style: kTextStyle.copyWith(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              color: Colors.grey.shade200,
            ),
            child: Row(
              children: <Widget>[
                NetworkPicture(
                  homeImage,
                  height: 28,
                  width: 28,
                  fit: BoxFit.contain,
                  iconSize: 16,
                ),
                SizedBox(
                  width: 16,
                ),
                Text(
                  "Working from home",
                  style: kTextStyle.copyWith(fontWeight: FontWeight.w500),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              bio,
              style: kTextStyle.copyWith(height: 1.45),
            ),
          ),
          Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      Icons.location_on,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      "Pune",
                      style: kTextStyle,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.link,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Flexible(
                      child: Text(
                        twitterUrl,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: kTextStyle.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.person,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      "80 followers",
                      style: kTextStyle.copyWith(fontFeatures: kTabularFigures),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "•",
                        style: kTextStyle,
                      ),
                    ),
                    Text(
                      "0 following",
                      style: kTextStyle.copyWith(fontFeatures: kTabularFigures),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildRepositoriesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                Icons.label_important,
                color: Colors.grey.shade400,
              ),
              SizedBox(
                width: 16,
              ),
              Text(
                "Pinned",
                style: kSectionTextStyle,
              ),
            ],
          ),
          SizedBox(
            height: 16,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: RepositoryProvider.repositories.map((repository) {
                    return RepositoryWidget(
                      profilePic: repository.profilePicUrl,
                      username: repository.username,
                      language: repository.language,
                      repository: repository.repository,
                      stars: repository.stars,
                      description: repository.description,
                    );
                  }).toList(),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildPinnedSection() {

    return Card(
      child: Column(
        children: <Widget>[
          _buildRepositoriesSection(),
          _buildSubSections(),
        ],
      ),
    );

  }


  Widget _buildSubSections() {

    return Column(
      children: <Widget>[
        ListTile(
          title: Text("Repositories", style: kTextStyle,),
          trailing: Text("39", style: kTextStyle.copyWith(color: Colors.grey.shade600, fontWeight: FontWeight.w500, fontFeatures: kTabularFigures),),
        ),
        Divider(),
        ListTile(
          title: Text("Organizations", style: kTextStyle,),
          trailing: Text("0", style: kTextStyle.copyWith(color: Colors.grey.shade600, fontWeight: FontWeight.w500, fontFeatures: kTabularFigures),),
        ),
        Divider(),

        ListTile(
          title: Text("Starred", style: kTextStyle,),
          trailing: Text("75", style: kTextStyle.copyWith(color: Colors.grey.shade600, fontWeight: FontWeight.w500, fontFeatures: kTabularFigures),),
        ),
        Divider(),
        ListTile(
          title: Text("Following", style: kTextStyle,),
          trailing: Text("0", style: kTextStyle.copyWith(color: Colors.grey.shade600, fontWeight: FontWeight.w500, fontFeatures: kTabularFigures),),
        ),
        Divider(),

      ],
    );


  }



}
