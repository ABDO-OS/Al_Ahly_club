import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/colors/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/fonts/app_fonts.dart';
import '../../core/routs/app_routes.dart';
import '../../network/al_ahly_repository.dart';
import 'models/achievement_model.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  final AlAhlyRepository _repository = AlAhlyRepository();
  List<AchievementModel> _achievements = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadAchievements();
  }

  Future<void> _loadAchievements() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final achievements = await _repository.getAchievements();
      setState(() {
        _achievements = achievements;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  int get _totalTrophies {
    return _achievements.fold(0, (sum, a) => sum + a.count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppConstants.backgroundPath),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              AppColors.black.withOpacity(0.9),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: _isLoading
                    ? _buildLoading()
                    : _error != null
                    ? _buildError()
                    : _buildAchievementsList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => AppRouter.goBack(context),
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.gold),
          ),
          Expanded(
            child: Text(
              'البطولات',
              style: AppTextStyles.heading2.copyWith(color: AppColors.gold),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            onPressed: _loadAchievements,
            icon: const Icon(Icons.refresh, color: AppColors.gold),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.gold),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 60, color: AppColors.darkRed),
          const SizedBox(height: 16),
          Text(
            'حدث خطأ في تحميل البيانات',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadAchievements,
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.darkRed),
            child: Text('إعادة المحاولة', style: AppTextStyles.buttonText),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsList() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTotalTrophiesCard(),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemCount: _achievements.length,
            itemBuilder: (context, index) {
              return _buildAchievementCard(_achievements[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTotalTrophiesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.gold.withOpacity(0.3),
            AppColors.darkRed.withOpacity(0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(Icons.emoji_events, color: AppColors.gold, size: 60),
          const SizedBox(height: 12),
          Text(
            'إجمالي البطولات',
            style: AppTextStyles.heading3.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: 8),
          Text(
            '$_totalTrophies',
            style: AppTextStyles.heading1.copyWith(
              color: AppColors.gold,
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'بطولة',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(AchievementModel achievement) {
    return GestureDetector(
      onTap: () => _showAchievementDetails(achievement),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.backgroundLight,
              AppColors.black.withOpacity(0.8),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gold.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkRed.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Trophy Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: achievement.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: achievement.imageUrl!,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => _buildTrophyPlaceholder(),
                      errorWidget: (context, url, error) =>
                          _buildTrophyPlaceholder(),
                    )
                  : _buildTrophyPlaceholder(),
            ),
            const SizedBox(height: 12),
            // Count
            Text(
              '${achievement.count}',
              style: AppTextStyles.heading1.copyWith(
                color: AppColors.white,
                fontSize: 32,
              ),
            ),
            const SizedBox(height: 4),
            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                achievement.title,
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.gold),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrophyPlaceholder() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [AppColors.gold, AppColors.gold.withOpacity(0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Icon(Icons.emoji_events, color: AppColors.black, size: 45),
    );
  }

  void _showAchievementDetails(AchievementModel achievement) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.backgroundLight, AppColors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.textSecondary,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            // Trophy Image
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withOpacity(0.5),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: achievement.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: achievement.imageUrl!,
                      fit: BoxFit.contain,
                      placeholder: (context, url) =>
                          _buildLargeTrophyPlaceholder(),
                      errorWidget: (context, url, error) =>
                          _buildLargeTrophyPlaceholder(),
                    )
                  : _buildLargeTrophyPlaceholder(),
            ),
            const SizedBox(height: 20),
            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                achievement.title,
                style: AppTextStyles.heading2.copyWith(color: AppColors.white),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            // Count
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${achievement.count}',
                  style: AppTextStyles.heading1.copyWith(
                    color: AppColors.gold,
                    fontSize: 50,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'مرة',
                  style: AppTextStyles.heading3.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Years
            if (achievement.years != null && achievement.years!.isNotEmpty) ...[
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: achievement.years!.map((year) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.darkRed.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.gold.withOpacity(0.5),
                          ),
                        ),
                        child: Text(
                          year,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
            // Close Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.darkRed,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    'إغلاق',
                    style: AppTextStyles.buttonText.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLargeTrophyPlaceholder() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [AppColors.gold, AppColors.gold.withOpacity(0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Icon(Icons.emoji_events, color: AppColors.black, size: 70),
    );
  }
}
