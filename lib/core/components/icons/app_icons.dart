import 'package:flutter/material.dart';

/// Icon catalog — aligned with StyleCity Figma Icons (node 42-303).
/// Stroke = outline style; Solid = filled. Swap to custom SVGs when exported from Figma.
class AppIcons {
  AppIcons._();

  // ——— Stroke (outline) icons ———
  static const IconData strokeHome = Icons.home_outlined;
  static const IconData strokeSearch = Icons.search;
  static const IconData strokeArrowDown = Icons.keyboard_arrow_down;
  static const IconData strokeMic = Icons.mic_none_outlined;
  static const IconData strokeLock = Icons.lock_outline;
  static const IconData strokeMenu = Icons.menu;
  static const IconData strokeImage = Icons.image_outlined;
  static const IconData strokeCircle = Icons.circle_outlined;
  static const IconData strokeCreditCard = Icons.credit_card;
  static const IconData strokePeople = Icons.people_outline;
  static const IconData strokePersonSearch = Icons.person_search_outlined;
  static const IconData strokeLocation = Icons.location_on_outlined;
  static const IconData strokeFilter = Icons.filter_list;
  static const IconData strokeSend = Icons.send_outlined;
  static const IconData strokeCamera = Icons.camera_alt_outlined;
  static const IconData strokeSettings = Icons.settings_outlined;
  static const IconData strokeGrid = Icons.grid_view_outlined;
  static const IconData strokeDocument = Icons.description_outlined;
  static const IconData strokeChevronLeft = Icons.chevron_left;
  static const IconData strokeUndo = Icons.undo;
  static const IconData strokeEdit = Icons.edit_outlined;
  static const IconData strokeVolume = Icons.volume_up_outlined;
  static const IconData strokeCalendar = Icons.calendar_today_outlined;
  static const IconData strokeClose = Icons.close;
  static const IconData strokeMore = Icons.more_horiz;
  static const IconData strokeVolumeOff = Icons.volume_off_outlined;
  static const IconData strokeLayers = Icons.layers_outlined;
  static const IconData strokeChevronRight = Icons.chevron_right;
  static const IconData strokeHelp = Icons.help_outline;
  static const IconData strokeTrash = Icons.delete_outline;
  static const IconData strokeChat = Icons.chat_bubble_outline;
  static const IconData strokeArrowBack = Icons.arrow_back;
  static const IconData strokePlus = Icons.add;
  static const IconData strokeHeart = Icons.favorite_border;
  static const IconData strokePhone = Icons.phone_outlined;
  static const IconData strokeRefresh = Icons.refresh;
  static const IconData strokeBookmark = Icons.bookmark_border;
  static const IconData strokeCloseCircle = Icons.cancel;
  static const IconData strokePerson = Icons.person_outline;
  static const IconData strokeCheck = Icons.check;
  static const IconData strokeMinus = Icons.remove;
  static const IconData strokeMail = Icons.mail_outline;
  static const IconData strokeBell = Icons.notifications_outlined;
  static const IconData strokeBellActive = Icons.notifications_active_outlined;
  static const IconData strokeSync = Icons.sync;
  static const IconData strokeMobile = Icons.phone_android_outlined;
  static const IconData strokeHelpCircle = Icons.help_outline;
  static const IconData strokeBook = Icons.menu_book_outlined;

  /// All stroke icons in display order (Figma grid).
  static const List<IconData> strokeAll = [
    strokeHome,
    strokeLocation,
    strokeCalendar,
    strokeChat,
    strokePerson,
    strokeSearch,
    strokeFilter,
    strokeClose,
    strokeArrowBack,
    strokeCheck,
    strokeArrowDown,
    strokeSend,
    strokeMore,
    strokePlus,
    strokeMinus,
    strokeMic,
    strokeCamera,
    strokeVolume,
    strokeCloseCircle,
    strokeMail,
    strokeLock,
    strokeGrid,
    strokeLayers,
    strokeHeart,
    strokeBell,
    strokeMenu,
    strokeDocument,
    strokeChevronRight,
    strokePhone,
    strokeImage,
    strokeChevronLeft,
    strokeHelp,
    strokeTrash,
    strokeRefresh,
    strokeCircle,
    strokeUndo,
    strokeBookmark,
    strokeBellActive,
    strokeCreditCard,
    strokeEdit,
    strokeSync,
    strokePeople,
    strokeVolumeOff,
    strokeHelpCircle,
    strokePersonSearch,
    strokeMobile,
    strokeBook,
  ];

  // ——— Solid (filled) icons ———
  static const IconData solidHome = Icons.home;
  static const IconData solidPerson = Icons.person;
  static const IconData solidHeart = Icons.favorite;
  static const IconData solidLocation = Icons.location_on;
  static const IconData solidStar = Icons.star;
  static const IconData solidDollar = Icons.attach_money;
  static const IconData solidCalendar = Icons.calendar_today;
  static const IconData solidImage = Icons.image;
  static const IconData solidChat = Icons.chat_bubble;
  static const IconData solidBookmark = Icons.bookmark;
  static const IconData solidChatActive = Icons.mark_chat_unread;
  static const IconData solidPhone = Icons.phone;

  static const List<IconData> solidAll = [
    solidHome,
    solidLocation,
    solidCalendar,
    solidChat,
    solidChatActive,
    solidPerson,
    solidStar,
    solidImage,
    solidBookmark,
    solidPhone,
    solidHeart,
    solidDollar,
  ];
}
