class Note {
  int? id;
  String? title;
  String? content;
  String? image;
  int? userId;

  Note({this.id, this.title, this.content, this.image, this.userId});

  Note.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    image = json['image'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "content": content,
      "image": image,
      "userId": userId,
    };
  }
}
