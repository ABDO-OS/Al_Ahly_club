import 'package:flutter/material.dart';
import '../../core/colors/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/fonts/app_fonts.dart';
import '../../core/routs/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppConstants.backgroundPath),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              AppColors.black.withOpacity(0.7),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Header with Logo
              ClipOval(
                child: Image.asset(
                  AppConstants.logoPath,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'النادي الأهلي',
                style: AppTextStyles.heading1.copyWith(
                  color: AppColors.gold,
                  shadows: [
                    Shadow(
                      color: AppColors.black.withOpacity(0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'نادي القرن الأفريقي',
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.white),
              ),
              const Spacer(),
              // Navigation Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildNavigationButton(
                      context,
                      title: 'أحدث النتائج',
                      icon: Icons.sports_soccer,
                      route: AppRoutes.latestResults,
                    ),
                    const SizedBox(height: 16),
                    _buildNavigationButton(
                      context,
                      title: 'قائمة اللاعبين',
                      icon: Icons.people,
                      route: AppRoutes.playersList,
                    ),
                    const SizedBox(height: 16),
                    _buildNavigationButton(
                      context,
                      title: 'البطولات',
                      icon: Icons.emoji_events,
                      route: AppRoutes.achievements,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String route,
  }) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkRed, AppColors.darkRed.withOpacity(0.8)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(color: AppColors.gold.withOpacity(0.5), width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkRed.withOpacity(0.4),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => AppRouter.navigateTo(context, route),
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(icon, color: AppColors.gold, size: 28),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.heading3.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: AppColors.gold, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
