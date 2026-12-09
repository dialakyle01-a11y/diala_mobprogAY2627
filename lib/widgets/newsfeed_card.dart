import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarText,
    this.hasImage = false,
    this.imagePath,
  });

  final String userName;
  final String postContent;
  final String date;
  final String avatarText;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  bool isLiked = false;
  late int likes;

  final TextEditingController commentController = TextEditingController();

  final FocusNode commentFocus = FocusNode();
  final List<String> comments = [];

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  void dispose() {
    commentController.dispose();
    commentFocus.dispose();
    super.dispose();
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  void addComment() {
    final comment = commentController.text.trim();

    if (comment.isNotEmpty) {
      setState(() {
        comments.add(comment);
        commentController.clear();
      });
    }
  }

  Widget imagePlaceholder() {
    return Container(
      color: FB_BACKGROUND,
      alignment: Alignment.center,
      child: const Icon(Icons.image_outlined, size: 60, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Enhancement 2: Customized profile avatar
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: FB_PRIMARY,
                  child: Text(
                    widget.avatarText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Text(
                        widget.date,
                        style: const TextStyle(color: FB_GREY, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            const SizedBox(height: 12),

            Text(widget.postContent),

            // Enhancement 1: Dynamic image
            if (widget.hasImage) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: widget.imagePath != null
                      ? Image.asset(
                          widget.imagePath!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, error, stack) {
                            return imagePlaceholder();
                          },
                        )
                      : imagePlaceholder(),
                ),
              ),
            ],

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.thumb_up, color: FB_PRIMARY, size: 16),
                const SizedBox(width: 6),
                Text('$likes'),
                const Spacer(),
                Text('${comments.length} Comments'),
              ],
            ),

            const Divider(),

            // Enhancement 3: Reusable action widgets
            Row(
              children: [
                PostActionButton(
                  icon: isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  label: 'Like',
                  color: isLiked ? FB_PRIMARY : FB_GREY,
                  onPressed: toggleLike,
                ),
                PostActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: 'Comment',
                  color: FB_GREY,
                  onPressed: () {
                    commentFocus.requestFocus();
                  },
                ),
                PostActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  color: FB_GREY,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share button pressed')),
                    );
                  },
                ),
              ],
            ),

            const Divider(),

            Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  child: Icon(Icons.person, size: 20),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: commentController,
                    focusNode: commentFocus,
                    onSubmitted: (_) => addComment(),
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      filled: true,
                      fillColor: FB_BACKGROUND,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: addComment,
                  icon: const Icon(Icons.send, color: FB_PRIMARY),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              'View comments',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            ...comments.map(
              (comment) => Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text('You: $comment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PostActionButton extends StatelessWidget {
  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: color,
          padding: const EdgeInsets.all(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                style: const TextStyle(fontSize: 12),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
