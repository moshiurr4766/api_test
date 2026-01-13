

class NotificationModel {
  final String? id;
  final String? title;
  final String? body;
  final bool? isRead;
  final DateTime? createdAt;
  final dynamic sender;

  NotificationModel({
    this.id,
    this.title,
    this.body,
    this.isRead,
    this.createdAt,
    this.sender,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    id: json["id"],
    title: json["title"],
    body: json["body"],
    isRead: json["isRead"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    sender: json["sender"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "body": body,
    "isRead": isRead,
    "createdAt": createdAt?.toIso8601String(),
    "sender": sender,
  };
}
