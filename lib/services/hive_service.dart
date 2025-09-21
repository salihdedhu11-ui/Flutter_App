import 'package:hive_flutter/hive_flutter.dart';
import '../models/post.dart';
import '../models/user.dart';

class HiveService {
  static const String boxUser = 'box_user';
  static const String boxPosts = 'box_posts';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxUser);
    await Hive.openBox(boxPosts);
  }

  static Future<void> saveUser(Map<String, dynamic> userMap) async {
    final box = Hive.box(boxUser);
    await box.put('current_user', userMap);
  }

  static UserModel? getUser() {
    final box = Hive.box(boxUser);
    final data = box.get('current_user');
    if (data == null) return null;
    return UserModel.fromMap(Map<String, dynamic>.from(data));
  }

  static Future<void> clearUser() async {
    final box = Hive.box(boxUser);
    await box.delete('current_user');
  }

  // POSTS - store map of post.id -> postMap
  static Future<void> savePosts(List<Post> posts) async {
    final box = Hive.box(boxPosts);
    await box.clear();
    for (var p in posts) {
      await box.put(p.id, p.toMap());
    }
  }

  static List<Post> getPosts() {
    final box = Hive.box(boxPosts);
    return box.values
        .map((e) => Post.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
  }

  static Future<void> addOrUpdatePost(Post p) async {
    final box = Hive.box(boxPosts);
    await box.put(p.id, p.toMap());
  }

  static Future<void> deletePost(String id) async {
    final box = Hive.box(boxPosts);
    await box.delete(id);
  }
}
