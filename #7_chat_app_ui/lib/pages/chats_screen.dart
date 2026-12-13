import 'package:cached_network_image/cached_network_image.dart';
import 'package:chat_app/chats_provider.dart';
import 'package:chat_app/model/chat.dart';
import 'package:chat_app/pages/chat_screen.dart';
import 'package:chat_app/pictures_provider.dart';
import 'package:chat_app/components/profile_avatar.dart';
import 'package:chat_app/theme.dart';
import 'package:material_ui/material_ui.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverAppBar(
            title: Text(
              "Chats",
              style: AppText.screenTitle,
            ),
            floating: true,
            elevation: 0,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 4),
              child: Text(
                "Stories",
                style: AppText.section,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 180,
              child: ListView.builder(
                itemBuilder: (_, position) {
                  return Container(
                    margin: EdgeInsets.all(8),
                    foregroundDecoration: BoxDecoration(
                      border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: ProfilePicturesProvider.pics[position],
                        fit: BoxFit.cover,
                        placeholder: (context, url) => _buildStoryPlaceholder(
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white.withValues(alpha: 0.4)),
                          ),
                        ),
                        errorWidget: (context, url, error) => _buildStoryPlaceholder(
                          Icon(Icons.image_outlined, color: Colors.white.withValues(alpha: 0.3)),
                        ),
                      )
                    ),
                  );
                },
                physics: BouncingScrollPhysics(),
                itemCount: ProfilePicturesProvider.pics.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 8),
              child: Text(
                "Messages",
                style: AppText.section,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, position) {
                Chat chat = ChatsProvider.chats[position % ChatsProvider.chats.length];
                String profilePic = ProfilePicturesProvider.pics[position % ChatsProvider.chats.length];
                chat.profilePic = profilePic;

                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(chat)));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Stack(
                          children: <Widget>[
                            ProfileAvatar(
                              url: profilePic,
                              radius: 25,
                            ),
                            Positioned(
                              bottom: 1,
                              right: 4,
                              child: CircleAvatar(
                                radius: 4,
                                backgroundColor: chat.isActive ? Colors.green[700] : Colors.transparent,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(chat.userName,
                                          style: AppText.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          chat.messages.last.message,
                                          style: AppText.meta,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 8,),
                                  Column(
                                    children: <Widget>[
                                      Text(
                                        chat.timestamp,
                                        style: AppText.time,
                                      ),
                                      SizedBox(
                                        height: 4,
                                      ),
                                      chat.unreadMessages == 0
                                          ? SizedBox(height: 16,)
                                          : CircleAvatar(
                                              backgroundColor: AppColors.accent,
                                              radius: 8,
                                              foregroundColor: Colors.white,
                                              child: Text(
                                                "${chat.unreadMessages}",
                                                style: AppText.badge,
                                              ),
                                            ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 4,
                              ),
                              Divider(
                                color: Colors.white.withValues(alpha: 0.12),
                                thickness: 0.5,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: ChatsProvider.chats.length * 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryPlaceholder(Widget child) {
    return Container(
      width: 110,
      color: AppColors.placeholder,
      alignment: Alignment.center,
      child: child,
    );
  }
}
