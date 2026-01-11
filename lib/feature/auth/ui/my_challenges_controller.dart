import 'package:get/get.dart';

class ChallengeItem {
  final String id;
  final String challengerName;
  final String title;
  final String preview;
  final List<String> tags;
  final int seedPoints;
  final int likes;
  final int comments;
  final int timeLeftDays;
  bool isAwarded;

  ChallengeItem({
    required this.id,
    required this.challengerName,
    required this.title,
    required this.preview,
    required this.tags,
    required this.seedPoints,
    required this.likes,
    required this.comments,
    required this.timeLeftDays,
    this.isAwarded = false,
  });
}

class MyChallengesController extends GetxController {
  final selectedTabIndex = RxInt(0);
  final selectedBottomNavIndex = RxInt(1);
  final awardedItems = RxSet<String>();

  late final List<ChallengeItem> onGoingChallenges;
  late final List<ChallengeItem> finishedChallenges;

  @override
  void onInit() {
    super.onInit();
    _initializeMockData();
  }

  void _initializeMockData() {
    onGoingChallenges = [
      ChallengeItem(
        id: '1',
        challengerName: 'Jenny Wilson',
        title: 'My Business Problem & Need Solution',
        preview:
            'My company sells down. Give some me suggestions to increase sales. It\'s help me increase',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likes: 10,
        comments: 7,
        timeLeftDays: 7,
      ),
      ChallengeItem(
        id: '2',
        challengerName: 'Jenny Wilson',
        title: 'My Shop Sells Problem & Need Solution',
        preview:
            'My Personal Shop sells down. Give some me suggestions to increase sales. It\'s the biggest problem for me.',
        tags: ['#Growth', '#Selldown'],
        seedPoints: 500,
        likes: 123,
        comments: 72,
        timeLeftDays: 6,
      ),
      ChallengeItem(
        id: '3',
        challengerName: 'Jenny Wilson',
        title: 'Personal Life Problem & Need Solution',
        preview:
            'Recently, I\'ve been feeling really overwhelmed with my personal life. Work has been demand a lot of my time, and even after coming home late,I struggle to switch off and',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likes: 50,
        comments: 214,
        timeLeftDays: 3,
      ),
    ];

    finishedChallenges = [
      ChallengeItem(
        id: '4',
        challengerName: 'Shamiul Limon',
        title: 'Problem With Office Colleagues & Solutions',
        preview:
            'Lately, I\'ve been having a tough time with one of my office colleagues. We work in the same team, and we\'re supposed to collaborate on several projects, but this person constantly takes credit for my ideas and hard work.',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likes: 20,
        comments: 14,
        timeLeftDays: 0,
        isAwarded: false,
      ),
      ChallengeItem(
        id: '5',
        challengerName: 'Shamiul Limon',
        title: 'Dealing with toxic work culture',
        preview:
            'Lately, I\'ve been really struggling with the toxic work culture in my office, and it\'s starting to take a serious toll on my mental health. The environment feels constantly negative—there\'s a lot of backstabbing, and positive-aggressive comments flying around.',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likes: 12,
        comments: 4,
        timeLeftDays: 0,
        isAwarded: true,
      ),
      ChallengeItem(
        id: '6',
        challengerName: 'Shamiul Limon',
        title: 'Problem With Office Boss & Need Solution',
        preview:
            'Lately, I\'ve been dealing with frustrating issue with my office boss. He\'s micromanaging every small task or decision I make, he wants',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likes: 0,
        comments: 0,
        timeLeftDays: 0,
        isAwarded: false,
      ),
    ];
  }

  void setSelectedTab(int index) {
    selectedTabIndex.value = index;
  }

  void setSelectedBottomNav(int index) {
    selectedBottomNavIndex.value = index;
  }

  void toggleAwardSeedPoint(String itemId) {
    if (awardedItems.contains(itemId)) {
      awardedItems.remove(itemId);
    } else {
      awardedItems.add(itemId);
    }
    // Also update the challenge item itself
    final challenge = finishedChallenges.firstWhereOrNull(
      (c) => c.id == itemId,
    );
    if (challenge != null) {
      challenge.isAwarded = !challenge.isAwarded;
    }
  }

  List<ChallengeItem> get displayedChallenges =>
      selectedTabIndex.value == 0 ? onGoingChallenges : finishedChallenges;
}
