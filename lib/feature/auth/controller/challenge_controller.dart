import 'dart:convert';
import 'package:api_test/core/network_caller/endpoints.dart';
import 'package:api_test/core/network_caller/network_config.dart';
import 'package:get/get.dart';
import 'package:api_test/feature/auth/model/challenge_model.dart';

class ChallengeController extends GetxController {
  final isLoading = RxBool(false);
  final error = RxString('');
  final selectedTabIndex = RxInt(0);
  final selectedBottomNavIndex = RxInt(1);
  final allChallenges = RxList<ChallengeModel>();

  late NetworkConfig _networkConfig;

  // Computed getters for filtered lists
  List<ChallengeModel> get ongoingList =>
      allChallenges.where((c) => c.status == 'ongoing').toList();

  List<ChallengeModel> get finishedList =>
      allChallenges.where((c) => c.status == 'finished').toList();

  List<ChallengeModel> get displayedChallenges =>
      selectedTabIndex.value == 0 ? ongoingList : finishedList;

  @override
  void onInit() {
    super.onInit();
    _networkConfig = NetworkConfig();
    fetchChallenges();
  }

  Future<void> fetchChallenges() async {
    try {
      isLoading.value = true;
      error.value = '';

      // API call using NetworkConfig
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        Urls.getUserChallenges,
        null,
        is_auth: true,
      );

      if (response != null) {
        // Parse response - adjust based on actual API response structure
        if (response is Map<String, dynamic> && response.containsKey('data')) {
          final List<dynamic> data = response['data'] as List;
          allChallenges.value = data
              .map((e) => ChallengeModel.fromJson(e as Map<String, dynamic>))
              .toList();
        } else if (response is List) {
          allChallenges.value = (response)
              .map((e) => ChallengeModel.fromJson(e as Map<String, dynamic>))
              .toList();
        } else {
          // Fallback to mock data if response format is unexpected
          allChallenges.value = _generateMockChallenges();
        }
      } else {
        error.value = 'Failed to fetch challenges';
        // Use mock data as fallback
        allChallenges.value = _generateMockChallenges();
      }
    } catch (e) {
      error.value = 'Error: ${e.toString()}';
      // Use mock data as fallback
      allChallenges.value = _generateMockChallenges();
    } finally {
      isLoading.value = false;
    }
  }

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  void setSelectedBottomNav(int index) {
    selectedBottomNavIndex.value = index;
  }

  Future<void> awardSeedPoint(String challengeId) async {
    try {
      isLoading.value = true;

      // API call to award seed point
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.PUT,
        '${Urls.pointCommenter(challengeId)}',
        jsonEncode({'awardedTo': challengeId}),
        is_auth: true,
      );

      if (response != null) {
        // Update local state
        final index = allChallenges.indexWhere((c) => c.id == challengeId);
        if (index != -1) {
          final challenge = allChallenges[index];
          final updated = ChallengeModel(
            id: challenge.id,
            userName: challenge.userName,
            userRole: challenge.userRole,
            userAvatarUrl: challenge.userAvatarUrl,
            title: challenge.title,
            description: challenge.description,
            tags: challenge.tags,
            seedPoints: challenge.seedPoints,
            likeCount: challenge.likeCount,
            commentCount: challenge.commentCount,
            status: challenge.status,
            daysLeft: challenge.daysLeft,
            isAwarded: true,
            awardStatusText: 'Awarded',
            canAward: false,
          );
          allChallenges[index] = updated;
          allChallenges.refresh();
        }
      } else {
        error.value = 'Failed to award seed point';
      }
    } catch (e) {
      error.value = 'Error awarding seed point: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  List<ChallengeModel> _generateMockChallenges() {
    return [
      ChallengeModel(
        id: '1',
        userName: 'Jenny Wilson',
        userRole: 'Challenger',
        userAvatarUrl: '',
        title: 'My Business Problem & Need Solution',
        description:
            'My company sells down. Give some me suggestions to increase sales. It\'s help me increase ',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likeCount: 10,
        commentCount: 7,
        status: 'ongoing',
        daysLeft: 7,
        canAward: false,
      ),
      ChallengeModel(
        id: '2',
        userName: 'Jenny Wilson',
        userRole: 'Challenger',
        userAvatarUrl: '',
        title: 'My Shop Sells Problem & Need Solution',
        description:
            'My Personal Shop sells down. Give some me suggestions to increase sales. It\'s the biggest problem for me.',
        tags: ['#Growth', '#Selldown'],
        seedPoints: 500,
        likeCount: 123,
        commentCount: 72,
        status: 'ongoing',
        daysLeft: 6,
        canAward: false,
      ),
      ChallengeModel(
        id: '3',
        userName: 'Jenny Wilson',
        userRole: 'Challenger',
        userAvatarUrl: '',
        title: 'Personal Life Problem & Need Solution',
        description:
            'Recently, I\'ve been feeling really overwhelmed with my personal life. Work has been demand a lot of my time, and even after coming home late,I struggle to switch off and ',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likeCount: 50,
        commentCount: 214,
        status: 'ongoing',
        daysLeft: 3,
        canAward: false,
      ),
      ChallengeModel(
        id: '4',
        userName: 'Shamiul Limon',
        userRole: 'Challenger',
        userAvatarUrl: '',
        title: 'Problem With Office Colleagues & Solutions',
        description:
            'Lately, I\'ve been having a tough time with one of my office colleagues. We work in the same team, and we\'re supposed to collaborate on several projects, but this person constantly takes credit for my ideas and hard work.',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likeCount: 20,
        commentCount: 14,
        status: 'finished',
        isAwarded: false,
        awardStatusText: null,
        canAward: true,
      ),
      ChallengeModel(
        id: '5',
        userName: 'Shamiul Limon',
        userRole: 'Challenger',
        userAvatarUrl: '',
        title: 'Dealing with toxic work culture',
        description:
            'Lately, I\'ve been really struggling with the toxic work culture in my office, and it\'s starting to take a serious toll on my mental health. The environment feels constantly negative—there\'s a lot of backstabbing, and positive-aggressive comments flying around.',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likeCount: 12,
        commentCount: 4,
        status: 'finished',
        isAwarded: true,
        awardStatusText: 'Awarded',
        canAward: false,
      ),
      ChallengeModel(
        id: '6',
        userName: 'Shamiul Limon',
        userRole: 'Challenger',
        userAvatarUrl: '',
        title: 'Problem With Office Boss & Need Solution',
        description:
            'Lately, I\'ve been dealing with frustrating issue with my office boss. He\'s micromanaging every small task or decision I make, he wants',
        tags: ['#Marketing', '#Growth', '#Sujj'],
        seedPoints: 500,
        likeCount: 0,
        commentCount: 0,
        status: 'finished',
        isAwarded: false,
        awardStatusText: null,
        canAward: true,
      ),
    ];
  }
}
