import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui_redesign/model/post.dart';
import 'package:instagram_ui_redesign/widgets/profile_pic.dart';
import 'package:instagram_ui_redesign/widgets/network_picture.dart';


class PostWidget extends StatelessWidget {
  final Post post;

  const PostWidget(this.post, {super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8,),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              ProfilePic(profilePic: post.profilePicUrl, radius: 16,),
              SizedBox(width: 12,),
              Expanded(
                child: Text(post.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall,
                ),
              ),
              Icon(Icons.more_vert,
                color: Colors.grey.shade600,
              )
             ],
          ),
        ),
        NetworkPicture(
          post.imageUrl,
          width: double.infinity,
          fit: BoxFit.cover,
          iconSize: 40,
          placeholderAspectRatio: 16 / 9,
        ),
        Row(
          children: <Widget>[
            IconButton(icon: Icon(Icons.favorite_border), onPressed: () {},
            ),
            IconButton(icon: Icon(FontAwesomeIcons.comment.data), onPressed: () {},
            ),
            IconButton(icon: Icon(Icons.send), onPressed: () {},
            ),
            Expanded(child: Text("")),
            IconButton(icon: Icon(Icons.bookmark_border), onPressed: () {}),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, bottom: 4),
          child: Text("${post.likes} likes",
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(post.description, style: textTheme.bodyMedium),
        ),
        SizedBox(height: 16,)
      ],
    );
  }
}
