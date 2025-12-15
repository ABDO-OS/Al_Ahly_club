import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/colors/app_colors.dart';
import '../../core/fonts/app_fonts.dart';
import '../../core/routs/app_routes.dart';
import '../../network/al_ahly_repository.dart';
import 'models/player_model.dart';

class PlayersListScreen extends StatefulWidget {
  const PlayersListScreen({super.key});

  @override
  State<PlayersListScreen> createState() => _PlayersListScreenState();
}

class _PlayersListScreenState extends State<PlayersListScreen> {
  final AlAhlyRepository _repository = AlAhlyRepository();
  List<PlayerModel> _players = [];
  bool _isLoading = true;
  String? _error;
  int _currentIndex = 0;
  final PageController _pageController = PageController(viewportFraction: 0.85);

  @override
  void initState() {
    super.initState();
    _loadPlayers();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadPlayers() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final players = await _repository.getPlayers();
      setState(() {
        _players = players;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  void _goToPrevious() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToNext() {
    if (_currentIndex < _players.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _showPlayerDetails(PlayerModel player) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildPlayerDetailsSheet(player),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.black,
              AppColors.darkRed.withOpacity(0.3),
              AppColors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? _buildLoading()
              : _error != null
              ? _buildError()
              : _buildPlayersCarousel(),
        ),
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
            onPressed: _loadPlayers,
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.darkRed),
            child: Text('إعادة المحاولة', style: AppTextStyles.buttonText),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayersCarousel() {
    return Column(
      children: [
        // Back Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              IconButton(
                onPressed: () => AppRouter.goBack(context),
                icon: const Icon(Icons.arrow_back_ios, color: AppColors.gold),
              ),
              const Spacer(),
              Text(
                'قائمة اللاعبين',
                style: AppTextStyles.heading3.copyWith(color: AppColors.gold),
              ),
              const Spacer(),
              const SizedBox(width: 48),
            ],
          ),
        ),

        // Player Counter
        Text(
          '${_currentIndex + 1} / ${_players.length}',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10),

        // Player Image Carousel
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // PageView for Players
              PageView.builder(
                controller: _pageController,
                itemCount: _players.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPlayerCard(_players[index], index);
                },
              ),

              // Left Arrow
              Positioned(
                left: 0,
                child: _buildArrowButton(
                  icon: Icons.chevron_left,
                  onTap: _goToPrevious,
                  isEnabled: _currentIndex > 0,
                ),
              ),

              // Right Arrow
              Positioned(
                right: 0,
                child: _buildArrowButton(
                  icon: Icons.chevron_right,
                  onTap: _goToNext,
                  isEnabled: _currentIndex < _players.length - 1,
                ),
              ),
            ],
          ),
        ),

        // Player Name & Position
        if (_players.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(
            _players[_currentIndex].name,
            style: AppTextStyles.heading1.copyWith(
              color: AppColors.white,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: _getPositionColor(_players[_currentIndex].positionArabic),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _players[_currentIndex].positionArabic,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (_players[_currentIndex].number != null) ...[
            const SizedBox(height: 12),
            Text(
              '#${_players[_currentIndex].number}',
              style: AppTextStyles.heading2.copyWith(color: AppColors.gold),
            ),
          ],
          const SizedBox(height: 20),
          // View Details Button
          GestureDetector(
            onTap: () => _showPlayerDetails(_players[_currentIndex]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.gold, width: 2),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'عرض التفاصيل',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.gold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward,
                    color: AppColors.gold,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ],
    );
  }

  Widget _buildPlayerCard(PlayerModel player, int index) {
    final bool isActive = index == _currentIndex;

    return GestureDetector(
      onTap: () => _showPlayerDetails(player),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: isActive ? 0 : 30,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(isActive ? 30 : 20),
          child: player.imageUrl != null && player.imageUrl!.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: player.imageUrl!,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: AppColors.backgroundLight,
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.gold,
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                      _buildPlayerPlaceholder(player),
                )
              : _buildPlayerPlaceholder(player),
        ),
      ),
    );
  }

  Widget _buildPlayerPlaceholder(PlayerModel player) {
    return Container(
      decoration: BoxDecoration(gradient: AppColors.primaryGradient),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              player.name.isNotEmpty ? player.name[0] : '?',
              style: AppTextStyles.heading1.copyWith(
                color: AppColors.white,
                fontSize: 80,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              player.name,
              style: AppTextStyles.heading3.copyWith(color: AppColors.gold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArrowButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool isEnabled,
  }) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: isEnabled
              ? AppColors.darkRed.withOpacity(0.8)
              : AppColors.backgroundLight.withOpacity(0.3),
          shape: BoxShape.circle,
          boxShadow: isEnabled
              ? [
                  BoxShadow(
                    color: AppColors.darkRed.withOpacity(0.5),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          color: isEnabled ? AppColors.white : AppColors.textSecondary,
          size: 30,
        ),
      ),
    );
  }

  Widget _buildPlayerDetailsSheet(PlayerModel player) {
    return Container(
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

          // Player Image
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold, width: 3),
              boxShadow: [
                BoxShadow(
                  color: AppColors.gold.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipOval(
              child: player.imageUrl != null && player.imageUrl!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: player.imageUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) =>
                          _buildSmallPlaceholder(player),
                    )
                  : _buildSmallPlaceholder(player),
            ),
          ),
          const SizedBox(height: 20),

          // Player Name
          Text(
            player.name,
            style: AppTextStyles.heading1.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: 30),

          // Details Grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                _buildDetailRow('المركز', player.positionArabic),
                const Divider(color: AppColors.backgroundLight, height: 30),
                if (player.number != null) ...[
                  _buildDetailRow('رقم القميص', '#${player.number}'),
                  const Divider(color: AppColors.backgroundLight, height: 30),
                ],
                if (player.nationality != null) ...[
                  _buildDetailRow('الجنسية', player.nationality!),
                  const Divider(color: AppColors.backgroundLight, height: 30),
                ],
                _buildDetailRow('النادي', 'النادي الأهلي'),
              ],
            ),
          ),
          const Spacer(),

          // Close Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              margin: const EdgeInsets.only(bottom: 30),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.darkRed,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.darkRed.withOpacity(0.5),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(
                'إغلاق',
                style: AppTextStyles.buttonText.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallPlaceholder(PlayerModel player) {
    return Container(
      decoration: BoxDecoration(gradient: AppColors.primaryGradient),
      child: Center(
        child: Text(
          player.name.isNotEmpty ? player.name[0] : '?',
          style: AppTextStyles.heading1.copyWith(
            color: AppColors.white,
            fontSize: 50,
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Color _getPositionColor(String position) {
    switch (position) {
      case 'حارس مرمى':
        return Colors.orange;
      case 'مدافع':
        return Colors.blue;
      case 'وسط':
        return Colors.green;
      case 'مهاجم':
        return AppColors.darkRed;
      default:
        return AppColors.textSecondary;
    }
  }
}
