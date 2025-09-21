import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:social_media_clone/views/widgets/post_card.dart';
import '../controllers/auth_controller.dart';
import '../controllers/post_controller.dart';
import 'add_post_screen.dart';
import '../constants.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context);
    final postCtrl = Provider.of<PostController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const AddPostScreen()));
        },
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await postCtrl.loadPosts();
        },
        child: postCtrl.posts.isEmpty
            ? const Center(child: Text('No posts yet. Tap + to add.'))
            : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                itemCount: postCtrl.posts.length,
                itemBuilder: (context, i) {
                  final p = postCtrl.posts[i];
                  final isLiked =
                      auth.user != null && p.likedBy.contains(auth.user!.id);
                  return PostCard(post: p, isLiked: isLiked);
                },
              ),
      ),
    );
  }
}
