import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Bottom navigation menu — Figma node 263:289.
/// Five items: Home, Location, Calendar, Chat, Profile.
/// Active = dark (#181829), inactive = light grey (#D9D9D9). Selected tab uses solid icon, others use outline.
/// Chat can show optional red notification badge. Bar has subtle shadow.
class AppMenu extends StatelessWidget {
  const AppMenu({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.showChatBadge = false,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool showChatBadge;

  /// Figma: active icon color
  static const Color _activeColor = Color(0xFF181829);
  /// Figma: inactive icon color
  static const Color _inactiveColor = Color(0xFFD9D9D9);

  static const int _itemCount = 5;
  static const double _iconSize = 24;
  static const double _barHeight = 56;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _barHeight + MediaQuery.paddingOf(context).bottom,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.softDropShadowColor,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_itemCount, (index) {
            final isSelected = currentIndex == index;
            return Expanded(
              child: _MenuItem(
                icon: isSelected ? _solidIconFor(index) : _strokeIconFor(index),
                color: isSelected ? _activeColor : _inactiveColor,
                showBadge: index == 3 && showChatBadge,
                onTap: () => onTap(index),
              ),
            );
          }),
        ),
      ),
    );
  }

  static IconData _strokeIconFor(int index) {
    switch (index) {
      case 0:
        return AppIcons.strokeHome;
      case 1:
        return AppIcons.strokeLocation;
      case 2:
        return AppIcons.strokeCalendar;
      case 3:
        return AppIcons.strokeChat;
      case 4:
        return AppIcons.strokePerson;
      default:
        return AppIcons.strokeHome;
    }
  }

  static IconData _solidIconFor(int index) {
    switch (index) {
      case 0:
        return AppIcons.solidHome;
      case 1:
        return AppIcons.solidLocation;
      case 2:
        return AppIcons.solidCalendar;
      case 3:
        return AppIcons.solidChat;
      case 4:
        return AppIcons.solidPerson;
      default:
        return AppIcons.solidHome;
    }
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.color,
    required this.showBadge,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final bool showBadge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppMenu._barHeight,
          child: Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, size: AppMenu._iconSize, color: color),
                if (showBadge)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.red500,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
