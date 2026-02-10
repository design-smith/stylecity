import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/menu_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Bottom navigation menu — Figma node 263:289.
/// Five items: Home, Location, Calendar, Chat, Profile.
/// Uses custom SVG icons from Figma design (MenuIcons).
/// Active = dark (#191632 = text900), inactive = light grey (#C6C5CD = text200).
/// Selected tab uses solid icon variant. Chat can show optional red notification badge.
/// Bar has subtle shadow.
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

  /// Figma: active icon color (#191632 = text900)
  static const Color _activeColor = Color(0xFF191632);
  /// Figma: inactive icon color (#C6C5CD = text200)
  static const Color _inactiveColor = Color(0xFFC6C5CD);

  static const int _itemCount = 5;
  static const double _iconSize = 20;
  static const double _barHeight = 70; // 23px top + 20px icon + 27px bottom

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(30, 23, 30, 27),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_itemCount, (index) {
              final isSelected = currentIndex == index;
              return _MenuItem(
                iconWidget: _iconWidgetFor(index, isSelected),
                color: isSelected ? _activeColor : _inactiveColor,
                showBadge: index == 3 && showChatBadge,
                onTap: () => onTap(index),
              );
            }),
          ),
        ),
      ),
    );
  }

  static Widget _iconWidgetFor(int index, bool isSelected) {
    final color = isSelected ? _activeColor : _inactiveColor;

    switch (index) {
      case 0:
        return MenuIcons.homeSolid(size: _iconSize, color: color);
      case 1:
        return MenuIcons.locationSolid(size: _iconSize, color: color);
      case 2:
        return MenuIcons.calendarSolid(size: _iconSize, color: color);
      case 3:
        return MenuIcons.chatSolid(size: _iconSize, color: color);
      case 4:
        return MenuIcons.personSolid(size: _iconSize, color: color);
      default:
        return MenuIcons.homeSolid(size: _iconSize, color: color);
    }
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.iconWidget,
    required this.color,
    required this.showBadge,
    required this.onTap,
  });

  final Widget iconWidget;
  final Color color;
  final bool showBadge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: AppMenu._iconSize,
          height: AppMenu._iconSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              iconWidget,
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
    );
  }
}
