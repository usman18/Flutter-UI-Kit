import 'package:material_ui/material_ui.dart';
import 'package:instagram_ui_redesign/model/post.dart';
import 'package:instagram_ui_redesign/widgets/profile_pic.dart';
import 'package:instagram_ui_redesign/widgets/network_picture.dart';

import '../posts_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final metaStyle = textTheme.bodySmall?.copyWith(fontSize: 13);
    final countStyle = textTheme.titleMedium?.copyWith(
      fontSize: 17,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return CustomScrollView(
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    ProfilePic(
                      radius: 40,
                      profilePic: "https://images.hdqwalls.com/download/1/iron-man-mark-4-suit-5k-l0.jpg",
                    ),
                    SizedBox(
                      width: 24,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("crazy_username", style: textTheme.titleMedium?.copyWith(fontSize: 17),),
                          SizedBox(height: 4,),
                          Text("Marvel | DC | \nRandom pics", style: textTheme.bodyMedium?.copyWith(color: Colors.grey.shade700),),
                          Text("www.someurl.com", style: textTheme.bodyMedium?.copyWith(color: Color(0xff5778DA), fontWeight: FontWeight.w500),),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 24,),
                Divider(height: 1, ),
                Padding(
                  padding: const EdgeInsets.only(top: 24, bottom: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Column(
                        children: <Widget>[
                          Text("700", style: countStyle,),
                          SizedBox(height: 4,),
                          Text("Posts", style: metaStyle,),
                        ],
                      ),
                      Column(
                        children: <Widget>[
                          Text("18m", style: countStyle,),
                          SizedBox(height: 4,),
                          Text("Followers", style: metaStyle,),
                        ],
                      ),
                      Column(
                        children: <Widget>[
                          Text("10", style: countStyle,),
                          SizedBox(height: 4,),
                          Text("Following", style: metaStyle,),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24, ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      gradient: LinearGradient(
                        colors: [Color(0xff5778DA), Color(0xff8970D8)],
                      ),
                      // Soft shadow tinted with the gradient instead of a grey Card elevation.
                      boxShadow: [
                        BoxShadow(color: Color(0xff5778DA).withValues(alpha: 0.3), blurRadius: 16, offset: Offset(0, 6)),
                      ],
                    ),
                    child: Center(
                      child: Text("FOLLOW",
                        style: textTheme.labelLarge?.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8,),
                IconButton(icon: Icon(Icons.send), onPressed: (){})
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 100,
            child: ListView.builder(itemBuilder: (context, position) {
              Post post = PostsProvider.posts[position];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: SizedBox(
                  width: 60,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      ProfilePic(profilePic: post.profilePicUrl, radius: 25,),
                      SizedBox(height: 4,),
                      Text(post.username,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              scrollDirection: Axis.horizontal,
              itemCount: PostsProvider.posts.length,
            ),
          ),
        ),
        SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
          ),
          delegate: SliverChildBuilderDelegate(
          (context, position) {
            Post post = PostsProvider.posts[position];
            return NetworkPicture(post.imageUrl,
              fit: BoxFit.cover,
            );
          },
            childCount: PostsProvider.posts.length,
          ),
        ),
        // Room so the docked FAB doesn't cover the last row.
        SliverToBoxAdapter(child: SizedBox(height: 32,)),
      ],
    );
  }
}
