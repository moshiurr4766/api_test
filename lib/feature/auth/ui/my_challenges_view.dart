import 'package:api_test/core/const/app_colors.dart';
import 'package:api_test/core/global_widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'my_challenges_controller.dart';

class MyChallengesView extends GetView<MyChallengesController> {
  const MyChallengesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Obx(
          () => Column(
            children: [
              // HEADER TITLE
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: CustomText(
                  text: 'My Challenges',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textColor,
                  textAlign: TextAlign.left,
                ),
              ),

              // TAB BAR
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Column(
                  children: [
                    // Tabs Row
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          _buildTab(
                            label: 'On Going',
                            isSelected: controller.selectedTabIndex.value == 0,
                            onTap: () => controller.setSelectedTab(0),
                          ),
                          const SizedBox(width: 40),
                          _buildTab(
                            label: 'Finished',
                            isSelected: controller.selectedTabIndex.value == 1,
                            onTap: () => controller.setSelectedTab(1),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Divider line
                    Container(
                      height: 1,
                      color: AppColors.accentColor.withOpacity(0.2),
                    ),
                  ],
                ),
              ),

              // CONTENT LIST
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  itemCount: controller.displayedChallenges.length,
                  itemBuilder: (context, index) {
                    final challenge = controller.displayedChallenges[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildChallengeCard(
                        challenge: challenge,
                        isOnGoing: controller.selectedTabIndex.value == 0,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      // BOTTOM NAVIGATION BAR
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
              icon: Icon(Icons.people_outlined),
              selectedIcon: Icon(Icons.people),
              label: 'People',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_outlined),
              selectedIcon: Icon(Icons.chat),
              label: 'Chat',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab({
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
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.textColor : AppColors.accentColor,
          ),
          const SizedBox(height: 8),
          if (isSelected)
            Container(height: 2, width: 30, color: AppColors.textColor),
        ],
      ),
    );
  }

  Widget _buildChallengeCard({
    required ChallengeItem challenge,
    required bool isOnGoing,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Avatar | Name/Role | Time/Menu or Menu
            Row(
              children: [
                // Avatar
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.primaryColor.withOpacity(0.1),
                  child: Icon(
                    Icons.person,
                    color: AppColors.primaryColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),

                // Name and Role
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: challenge.challengerName,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                      const SizedBox(height: 2),
                      CustomText(
                        text: 'Challenger',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.accentColor,
                      ),
                    ],
                  ),
                ),

                // Right side: Time left (if On Going) or Awarded badge
                if (isOnGoing)
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: AppColors.accentColor,
                      ),
                      const SizedBox(width: 4),
                      CustomText(
                        text: '${challenge.timeLeftDays}d left',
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

                const SizedBox(width: 12),

                // Menu icon
                Icon(Icons.more_vert, size: 20, color: AppColors.accentColor),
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

            // Preview + See More
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: challenge.preview,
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
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),

            // Tags + Seed Points Row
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
                  children: [
                    Icon(Icons.favorite, size: 18, color: Colors.red),
                    const SizedBox(width: 6),
                    CustomText(
                      text: challenge.likes.toString(),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ],
                ),
                const SizedBox(width: 16),

                // Comments
                Row(
                  children: [
                    Icon(
                      Icons.chat_bubble_outline,
                      size: 18,
                      color: AppColors.accentColor,
                    ),
                    const SizedBox(width: 6),
                    CustomText(
                      text: challenge.comments.toString(),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ],
                ),
                const Spacer(),

                // Share or Award Button
                if (isOnGoing)
                  Icon(
                    Icons.share_outlined,
                    size: 18,
                    color: AppColors.accentColor,
                  )
                else if (!challenge.isAwarded)
                  GestureDetector(
                    onTap: () {
                      controller.toggleAwardSeedPoint(challenge.id);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.eco, size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                          CustomText(
                            text: 'Award Seed Point',
                            fontSize: 11,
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
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: CustomText(
                      text: 'Seed Point Awarded',
                      fontSize: 11,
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
