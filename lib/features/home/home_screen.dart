import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/components/menu/app_menu.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Home screen — Salon booking app home page (Figma: Home v.1)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentMenuIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _buildHeader(),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _buildGreeting(),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _buildAppointmentPreview(),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _buildVoucherBanner(),
                    ),
                    const SizedBox(height: 16),
                    // Service categories with left padding only for horizontal scroll
                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: _buildServiceCategories(),
                    ),
                    const SizedBox(height: 16),
                    // Nearest salons with left padding only for horizontal scroll
                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: _buildNearestSalons(),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            AppMenu(
              currentIndex: _currentMenuIndex,
              onTap: (index) => setState(() => _currentMenuIndex = index),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Avatar
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: const DecorationImage(
              image: AssetImage('assets/images/avatar.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Action buttons
        Row(
          children: [
            _buildIconButton(AppIcons.strokeHeart),
            const SizedBox(width: 10),
            _buildIconButton(AppIcons.strokeSearch),
          ],
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.text100),
      ),
      child: Icon(icon, size: 18, color: AppColors.text900),
    );
  }

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hi, Zara Rehman',
          style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(height: 7),
        Row(
          children: [
            Icon(
              AppIcons.strokeLocation,
              size: 15,
              color: AppColors.text300,
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                '6391 Elgin St. Celina, Delaware 10299',
                style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text300),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAppointmentPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'View All',
            style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text300),
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 21),
          decoration: BoxDecoration(
            color: AppColors.primary500,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primary500),
          ),
          child: Row(
            children: [
              Icon(
                AppIcons.solidCalendar,
                size: 22,
                color: AppColors.white,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  'At The Galleria Hair Salon',
                  style: AppTextStyles.textT3Medium.copyWith(color: AppColors.white),
                ),
              ),
              const SizedBox(width: 15),
              Text(
                '9:00 AM',
                style: AppTextStyles.textT3Regular.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVoucherBanner() {
    return Container(
      height: 217,
      decoration: BoxDecoration(
        color: AppColors.light300,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Text content on the left
          Positioned(
            left: 20,
            top: 32,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '-40%',
                  style: AppTextStyles.headingH2SemiBold.copyWith(
                    color: AppColors.text900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Voucher for you next\nhaircut service',
                  style: AppTextStyles.textT3Regular.copyWith(
                    color: AppColors.text900,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
                  decoration: BoxDecoration(
                    color: AppColors.primary500,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Book now',
                    style: AppTextStyles.textT3SemiBold.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Image on the right
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.asset(
                'assets/images/promo.jpg',
                width: 215,
                height: 217,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCategories() {
    final services = [
      _ServiceCategory('Haircuts', 'assets/images/barber (1).jpg'),
      _ServiceCategory('Make up', 'assets/images/makeup-g.jpg'),
      _ServiceCategory('Manicure', 'assets/images/manicure.jpg'),
      _ServiceCategory('Massage', 'assets/images/massage-pic.jpg'),
    ];

    return SizedBox(
      height: 133,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(right: 24),
        itemCount: services.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final service = services[index];
          return _buildServiceCard(service.name, service.imageUrl);
        },
      ),
    );
  }

  Widget _buildServiceCard(String name, String imageUrl) {
    return SizedBox(
      width: 96,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imageUrl,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 17),
          Text(
            name,
            style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text700),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNearestSalons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nearest salon',
          style: AppTextStyles.headingH5SemiBold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 209,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(right: 24),
            itemCount: 2,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildSalonCard(
                  name: 'Jawed Habib',
                  address: '8502 Preston Rd. Inglewood, M...',
                  distance: '5 km',
                  imageUrl: 'assets/images/salon1.jpg',
                  rating: 5.0,
                );
              } else {
                return _buildSalonCard(
                  name: 'Gorgeous Beauty Salon',
                  address: '6391 Elgin St. Celina, Delaware 1...',
                  distance: '5 km',
                  imageUrl: 'assets/images/salon2.jpg',
                  rating: 5.0,
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSalonCard({
    required String name,
    required String address,
    required String distance,
    required String imageUrl,
    required double rating,
  }) {
    return Container(
      width: 318,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imageUrl,
              width: 318,
              height: 112,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 15),
                    _buildStars(rating),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        address,
                        style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text300),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Row(
                      children: [
                        Icon(
                          AppIcons.strokeLocation,
                          size: 13,
                          color: AppColors.text900,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          distance,
                          style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStars(double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          AppIcons.solidStar,
          size: 12,
          color: AppColors.yellow500,
        );
      }),
    );
  }
}

class _ServiceCategory {
  final String name;
  final String imageUrl;

  _ServiceCategory(this.name, this.imageUrl);
}
