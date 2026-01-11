import 'package:get/get.dart';

class HomeController extends GetxController {
  // Header
  final userName = 'Jenny Wilson'.obs;

  // Stats
  final totalChallenges = 22.obs;
  final activeChallenges = 13.obs;

  // Bottom navigation
  final selectedNavIndex = 0.obs;

  // Completed challenges (mock/static UI data)
  final completedChallenges = <ChallengeItem>[].obs;

  @override
  void onInit() {
    super.onInit();

    completedChallenges.assignAll([
      ChallengeItem(
        id: 'c1',
        userName: 'Jenny Wilson',
        role: 'Challenger',
        statusText: 'Awarded',
        isAwarded: true,
        title: 'My Business Problem & Need Solution',
        description:
            'My company sells down. Give some me suggestions to increase sales. It’s help me increase to my business ...',
        tags: const ['#Marketing', '#Growth', '#Suji'],
        pointsLabel: '500 SP',
        likes: 24,
        comments: 24,
      ),
      ChallengeItem(
        id: 'c2',
        userName: 'Jenny Wilson',
        role: 'Challenger',
        statusText: 'Awarded',
        isAwarded: true,
        title: 'My Shop Sells Problem & Need Solution',
        description:
            'My Personal Shop sells down. Give some me suggestions to increase sales. It’s the biggest problem for me ...',
        tags: const ['#Growth', '#Suggestion'],
        pointsLabel: '500 SP',
        likes: 24,
        comments: 24,
      ),
    ]);
  }

  void onNavChanged(int index) {
    selectedNavIndex.value = index;
  }
}

class ChallengeItem {
  final String id;
  final String userName;
  final String role;
  final String statusText;
  final bool isAwarded;

  final String title;
  final String description;
  final List<String> tags;
  final String pointsLabel;

  final int likes;
  final int comments;

  const ChallengeItem({
    required this.id,
    required this.userName,
    required this.role,
    required this.statusText,
    required this.isAwarded,
    required this.title,
    required this.description,
    required this.tags,
    required this.pointsLabel,
    required this.likes,
    required this.comments,
  });
}
