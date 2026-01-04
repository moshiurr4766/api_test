class Urls {
  static const String baseUrl = 'https://seed-lift-backend.vercel.app/api/v1';

  static const String getME = '$baseUrl/user/me';
  static const String profile = '$baseUrl/auth/profile';
  static const String getMyPost = '$baseUrl/post/get-my-posts';
  static const String postComment = '$baseUrl/comments';
  static const String postLike = '$baseUrl/like';
  static const String sendFriendRequest = '$baseUrl/follow/request';
  static const String getPendingRequest = '$baseUrl/follow/requests/pending';
  static const String acceptRequest = '$baseUrl/follow/accept';
  static const String rejectRequest = '$baseUrl/follow/decline';
  static const String getMyFriends = '$baseUrl/follow/friends';
  static const String getGlobalRanking = '$baseUrl/users?page=1&limit=20';
  static const String getChallenges = '$baseUrl/challenges';
  static const String getUserChallenges = '$baseUrl/user-challenges';
  static const String joinChallenge = '$baseUrl/user-challenges';

  static const String getUserCardData = '$baseUrl/users/categoryBase';

  static const String getAllChallenges = '$baseUrl/challenges';

  static const String getAnalytics = '$baseUrl/deposit/analytics';
  static const String getProperties = '$baseUrl/properties';
  static const String getDeposit = '$baseUrl/deposit';
  static const String getActivities = '$baseUrl/activity';
  static const String getNotification = '$baseUrl/notifications/get';
  static const String getDeposite = '$baseUrl/deposit/user';
  static const String notification = '$baseUrl/notify/my';
  static const String singleNotification = '$baseUrl/notify';

  //-----------------Auth------------------------------------

  static const String login = '$baseUrl/auth/login';
  static const String signUp = '$baseUrl/auth/register';
  static const String verifyOTP = '$baseUrl/auth/verify-email-with-otp';
  static const String forgotPassword = '$baseUrl/auth/forget-password';
  static const String resetPassword = '$baseUrl/auth/reset-password';
  static const String changePassword = '$baseUrl/auth/change-password';
  static const String deleteUser = '$baseUrl/user'; //delete userID

  //-----------------------admin ---------------------------
  static const String adminHome = "$baseUrl/meta/admin"; //GET
  static const String allUser = "$baseUrl/user"; //GET
  static const String singleUser = "$baseUrl/user"; //GET ID
  static const String userStatus = "$baseUrl/user/user-status"; //PUT User id
  static const String userDelete = "$baseUrl/user/user-status"; //PUT User id
  static const String allSubscription = "$baseUrl/subscription"; //GET ALL
  static const String createSubscription = "$baseUrl/subscription"; //Create
  static const String updateSubscription = "$baseUrl/subscription"; //UPDATE ID
  static const String deleteSubscription = "$baseUrl/subscription"; //DELETE
  static const String createBanner = "$baseUrl/banner"; //POST
  static const String getBanner = "$baseUrl/banner"; //POST
  static const String deleteBanner = "$baseUrl/banner"; //POST

//-----------------------seeder----------------------------------
  static const String seederReward = "$baseUrl/seeder/my-rewards"; //GET
  static const String allChallenges = "$baseUrl/challenge"; //GET
  static const String seederRanking = "$baseUrl/seeder"; //GET
  static const String mySeeder = "$baseUrl/seeder/my-seed"; //GET
  static const String seederTalents = "$baseUrl/seeder"; //GET
  static const String singleSeeder = "$baseUrl/seeder"; //GET

  //-----------------------founder--------------------------
  static const String completeChallenges = "$baseUrl/challenge/my?status=FINISHED"; //GET
  static  String allCommenter(challengeId) => "$baseUrl/comment/challenge/$challengeId/commenters"; //GET
  static  String pointCommenter(challengeId) => "$baseUrl/challenge/$challengeId/awarded"; //GET
  static  String updateChallengeStatus= "$baseUrl/challenge/update-status"; //PUT challenge id
  static  String deleteChallenge= "$baseUrl/challenge/soft"; //Delete challenge id



//------------------comment--------------------------------------
  static const String getCommentByPostId = "$baseUrl/comment/challenge"; //GET By challenge id
  static const String createComment = "$baseUrl/comment"; //Send Comment
  static  String commentReply(commentId) => "$baseUrl/comment/$commentId/reply"; //Send reply
  static const String react = "$baseUrl/react/toggle"; 

}
