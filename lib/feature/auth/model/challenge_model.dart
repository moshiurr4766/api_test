class ChallengeModel {
  final String id;
  final String userName;
  final String userRole;
  final String userAvatarUrl;
  final String title;
  final String description;
  final List<String> tags;
  final int seedPoints;
  final int likeCount;
  final int commentCount;
  final String status; // "ongoing" or "finished"
  final int? daysLeft; // for ongoing challenges
  final bool isAwarded; // for finished challenges
  final String? awardStatusText; // "Awarded" or null
  final bool canAward; // whether user can award this challenge

  ChallengeModel({
    required this.id,
    required this.userName,
    required this.userRole,
    required this.userAvatarUrl,
    required this.title,
    required this.description,
    required this.tags,
    required this.seedPoints,
    required this.likeCount,
    required this.commentCount,
    required this.status,
    this.daysLeft,
    this.isAwarded = false,
    this.awardStatusText,
    this.canAward = false,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      id: json['id'] as String? ?? '',
      userName: json['userName'] as String? ?? '',
      userRole: json['userRole'] as String? ?? 'Challenger',
      userAvatarUrl: json['userAvatarUrl'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      tags: List<String>.from(json['tags'] as List? ?? []),
      seedPoints: json['seedPoints'] as int? ?? 0,
      likeCount: json['likeCount'] as int? ?? 0,
      commentCount: json['commentCount'] as int? ?? 0,
      status: json['status'] as String? ?? 'ongoing',
      daysLeft: json['daysLeft'] as int?,
      isAwarded: json['isAwarded'] as bool? ?? false,
      awardStatusText: json['awardStatusText'] as String?,
      canAward: json['canAward'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'userRole': userRole,
      'userAvatarUrl': userAvatarUrl,
      'title': title,
      'description': description,
      'tags': tags,
      'seedPoints': seedPoints,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'status': status,
      'daysLeft': daysLeft,
      'isAwarded': isAwarded,
      'awardStatusText': awardStatusText,
      'canAward': canAward,
    };
  }
}
