import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';
import '../models/post.dart';
import '../services/hive_service.dart';
import 'dart:convert';

class PostController with ChangeNotifier {
  List<Post> _posts = [];
  List<Post> get posts => _posts;

  PostController() {
    loadPosts();
  }

  Future<void> loadPosts() async {
    _posts = HiveService.getPosts();

    if (_posts.isEmpty) {
      try {
        final data = await rootBundle.loadString('assets/data/posts.json');
        final List<dynamic> jsonList = json.decode(data);
        _posts = jsonList.map((e) => Post.fromMap(e)).toList();

        for (var post in _posts) {
          await HiveService.addOrUpdatePost(post);
        }
      } catch (e) {
        debugPrint('Error loading JSON posts: $e');
      }
    }

    notifyListeners();
  }

  Future<void> addPost({
    required String imagePath,
    required String caption,
    required String authorId,
  }) async {
    final post = Post(
      id: const Uuid().v4(),
      imagePath: imagePath,
      caption: caption,
      authorId: authorId,
      likes: 0,
      likedBy: [],
    );
    _posts.insert(0, post);
    await HiveService.addOrUpdatePost(post);
    notifyListeners();
  }

  Future<void> toggleLike(String postId, String userId) async {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx == -1) return;
    final post = _posts[idx];
    if (post.likedBy.contains(userId)) {
      post.likedBy.remove(userId);
      post.likes = (post.likes - 1).clamp(0, 999999);
    } else {
      post.likedBy.add(userId);
      post.likes += 1;
    }
    _posts[idx] = post;
    await HiveService.addOrUpdatePost(post);
    notifyListeners();
  }
  Future<void> deletePost(String postId) async {
  final idx = _posts.indexWhere((p) => p.id == postId);
  if (idx == -1) return;

  final post = _posts[idx];

  await HiveService.deletePost(postId);

  if (!post.imagePath.startsWith('assets/') && File(post.imagePath).existsSync()) {
    try {
      await File(post.imagePath).delete();
    } catch (e) {
      debugPrint('Error deleting image file: $e');
    }
  }

  _posts.removeAt(idx);
  notifyListeners();
}

}
