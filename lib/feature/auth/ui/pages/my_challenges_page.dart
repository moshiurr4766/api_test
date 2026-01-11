import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/global_widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:api_test/feature/auth/controller/challenge_controller.dart';
import 'package:api_test/feature/auth/model/challenge_model.dart';

class MyChallengesPage extends GetView<ChallengeController> {
  const MyChallengesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.error.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Error: ${controller.error.value}',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.fetchChallenges,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Header Title
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: CustomText(
                    text: 'My Challenges',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textColor,
                  ),
                ),
              ),

              // Tab Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildTabButton(
                          label: 'On Going',
                          isSelected: controller.selectedTabIndex.value == 0,
                          onTap: () => controller.selectTab(0),
                        ),
                        const SizedBox(width: 40),
                        _buildTabButton(
                          label: 'Finished',
                          isSelected: controller.selectedTabIndex.value == 1,
                          onTap: () => controller.selectTab(1),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(height: 1, color: const Color(0xFFE0E0E0)),
                  ],
                ),
              ),

              // Challenges List
              Expanded(
                child: controller.displayedChallenges.isEmpty
                    ? Center(
                        child: CustomText(
                          text: 'No challenges found',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.accentColor,
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                        itemCount: controller.displayedChallenges.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final challenge =
                              controller.displayedChallenges[index];
                          return _buildChallengeCard(
                            challenge: challenge,
                            isOnGoing: controller.selectedTabIndex.value == 0,
                            onAward: () =>
                                controller.awardSeedPoint(challenge.id),
                          );
                        },
                      ),
              ),
            ],
          );
        }),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.selectedBottomNavIndex.value,
          onDestinationSelected: (int index) {
            controller.setSelectedBottomNav(index);
          },
          backgroundColor: Colors.white,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield),
              label: 'Challenges',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people),
              label: 'People',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              selectedIcon: Icon(Icons.chat_bubble),
              label: 'Chat',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(
            text: label,
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? AppColors.textColor : AppColors.accentColor,
          ),
          const SizedBox(height: 8),
          if (isSelected)
            Container(height: 3, width: 24, color: AppColors.textColor),
        ],
      ),
    );
  }

  Widget _buildChallengeCard({
    required ChallengeModel challenge,
    required bool isOnGoing,
    required VoidCallback onAward,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.primaryColor.withOpacity(0.1),
                  child: challenge.userAvatarUrl.isEmpty
                      ? Icon(
                          Icons.person,
                          color: AppColors.primaryColor,
                          size: 28,
                        )
                      : null,
                ),
                const SizedBox(width: 12),

                // Name and Role
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: challenge.userName,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                      const SizedBox(height: 4),
                      CustomText(
                        text: challenge.userRole,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.accentColor,
                      ),
                    ],
                  ),
                ),

                // Right side
                if (isOnGoing)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: AppColors.accentColor,
                      ),
                      const SizedBox(width: 4),
                      CustomText(
                        text: '${challenge.daysLeft}d left',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.accentColor,
                      ),
                    ],
                  )
                else if (challenge.isAwarded)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: CustomText(
                      text: 'Awarded',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFFFD700),
                    ),
                  ),

                const SizedBox(width: 8),
                Icon(Icons.more_vert, size: 18, color: AppColors.accentColor),
              ],
            ),
            const SizedBox(height: 12),

            // Title
            CustomText(
              text: challenge.title,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textColor,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),

            // Description with "See More"
            RichText(
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: challenge.description,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textColor,
                      height: 1.4,
                    ),
                  ),
                  TextSpan(
                    text: 'See More',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Tags and Seed Points
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomText(
                    text: challenge.tags.join(' '),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.accentColor,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.eco, size: 14, color: AppColors.primaryColor),
                    const SizedBox(width: 4),
                    CustomText(
                      text: '${challenge.seedPoints} SP',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Divider
            Container(height: 1, color: AppColors.accentColor.withOpacity(0.1)),
            const SizedBox(height: 12),

            // Bottom Action Row
            Row(
              children: [
                // Likes
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite, size: 16, color: Colors.red),
                    const SizedBox(width: 6),
                    CustomText(
                      text: challenge.likeCount.toString(),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ],
                ),
                const SizedBox(width: 16),

                // Comments
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.chat_bubble_outline,
                      size: 16,
                      color: AppColors.accentColor,
                    ),
                    const SizedBox(width: 6),
                    CustomText(
                      text: challenge.commentCount.toString(),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ],
                ),
                const Spacer(),

                // Right action
                if (isOnGoing)
                  Icon(
                    Icons.share_outlined,
                    size: 16,
                    color: AppColors.accentColor,
                  )
                else if (challenge.canAward)
                  GestureDetector(
                    onTap: onAward,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.eco, size: 12, color: Colors.white),
                          const SizedBox(width: 4),
                          CustomText(
                            text: 'Award Seed Point',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: CustomText(
                      text: 'Seed Point Awarded',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accentColor,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
