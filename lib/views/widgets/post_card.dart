import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:social_media_clone/controllers/auth_controller.dart';
import 'package:social_media_clone/controllers/post_controller.dart';
import 'package:social_media_clone/models/post.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final bool isLiked;
  const PostCard({super.key, required this.post, required this.isLiked});

  @override
  Widget build(BuildContext context) {
    final postCtrl = Provider.of<PostController>(context, listen: false);
    final auth = Provider.of<AuthController>(context, listen: false);

    Widget postImage() {
      if (post.imagePath.startsWith('http')) {
        return Image.network(
          post.imagePath,
          width: double.infinity,
          height: 220,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              const Center(child: Text('Unable to load image')),
        );
      } else if (post.imagePath.startsWith('assets/')) {
        return Image.asset(
          post.imagePath,
          width: double.infinity,
          height: 220,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              const Center(child: Text('Unable to load image')),
        );
      } else {
        return Image.file(
          File(post.imagePath),
          width: double.infinity,
          height: 220,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              const Center(child: Text('Unable to load image')),
        );
      }
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              width: double.infinity,
              height: 220,
              child: postImage(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(post.caption, style: const TextStyle(fontSize: 16)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (auth.user == null) return;
                    postCtrl.toggleLike(post.id, auth.user!.id);
                  },
                  child: Row(
                    children: [
                      Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        color: isLiked ? Colors.red : Colors.black,
                      ),
                      const SizedBox(width: 6),
                      Text('${post.likes}'),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  'by ${post.authorId}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                if (auth.user != null && auth.user!.id == post.authorId) ...[
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Delete Post?'),
                          content: const Text(
                            'Are you sure you want to delete this post?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );

                      if (confirmed == true) {
                        await postCtrl.deletePost(post.id);
                      }
                    },
                    child: const Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
