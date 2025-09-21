
class Post {
  final String id;
  final String imagePath; 
  final String caption;
  final String authorId;
  int likes;
  List<String> likedBy; 

  Post({
    required this.id,
    required this.imagePath,
    required this.caption,
    required this.authorId,
    this.likes = 0,
    List<String>? likedBy,
  }) : likedBy = likedBy ?? [];

  Map<String, dynamic> toMap() => {
        'id': id,
        'imagePath': imagePath,
        'caption': caption,
        'authorId': authorId,
        'likes': likes,
        'likedBy': likedBy,
      };

  factory Post.fromMap(Map<dynamic, dynamic> m) => Post(
        id: m['id'] as String,
        imagePath: m['imagePath'] as String,
        caption: m['caption'] as String,
        authorId: m['authorId'] as String,
        likes: m['likes'] as int,
        likedBy: List<String>.from(m['likedBy'] ?? []),
      );
}
