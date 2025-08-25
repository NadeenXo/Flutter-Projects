class Album {
  String? title;
  int? userId;
  int? id;

  Album({ this.title, required this.userId, required this.id});

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(title: json['title'], userId: json['userId'], id: json['id']);
  }
}
