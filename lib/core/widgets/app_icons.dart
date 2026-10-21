import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:lucide_icons_flutter/lucide_icons_600.dart';
import 'package:material_ui/material_ui.dart';

/// Single source for iconography (Lucide, regular stroke; a heavier 600
/// stroke marks active states) so the whole app keeps one consistent style.
abstract final class AppIcons {
  // Navigation
  static const IconData scan = LucideIcons.map;
  static const IconData scanActive = LucideIcons600.map;
  static const IconData search = LucideIcons.search;
  static const IconData searchActive = LucideIcons600.search;
  static const IconData watchlist = LucideIcons.bookmark;
  static const IconData watchlistActive = LucideIcons600.bookmark;
  static const IconData settings = LucideIcons.settings;
  static const IconData settingsActive = LucideIcons600.settings;

  // Actions
  static const IconData back = LucideIcons.chevronLeft;
  static const IconData forward = LucideIcons.chevronRight;
  static const IconData close = LucideIcons.x;
  static const IconData nearMe = LucideIcons.locateFixed;
  static const IconData drive = LucideIcons.car;
  static const IconData driveActive = LucideIcons600.car;
  static const IconData filters = LucideIcons.slidersHorizontal;
  static const IconData sort = LucideIcons.arrowUpDown;
  static const IconData save = LucideIcons.bookmark;
  static const IconData saved = LucideIcons600.bookmarkCheck;
  static const IconData saveSearch = LucideIcons.bellPlus;
  static const IconData note = LucideIcons.notebookPen;
  static const IconData share = LucideIcons.share2;
  static const IconData directions = LucideIcons.navigation;
  static const IconData refresh = LucideIcons.refreshCw;
  static const IconData add = LucideIcons.plus;
  static const IconData check = LucideIcons.check;
  static const IconData delete = LucideIcons.trash2;
  static const IconData tag = LucideIcons.tag;
  static const IconData more = LucideIcons.ellipsis;
  static const IconData scanArea = LucideIcons.scanSearch;

  // Status
  static const IconData bell = LucideIcons.bell;
  static const IconData bellActive = LucideIcons600.bellRing;
  static const IconData error = LucideIcons.circleAlert;
  static const IconData offline = LucideIcons.wifiOff;
  static const IconData empty = LucideIcons.house;
  static const IconData info = LucideIcons.info;
  static const IconData clock = LucideIcons.clock;
  static const IconData sparkle = LucideIcons.sparkles;
  static const IconData trendUp = LucideIcons.trendingUp;
  static const IconData trendDown = LucideIcons.trendingDown;
  static const IconData shield = LucideIcons.shieldCheck;
  static const IconData lightning = LucideIcons.zap;

  // Property facts
  static const IconData house = LucideIcons.house;
  static const IconData bed = LucideIcons.bed;
  static const IconData bath = LucideIcons.bath;
  static const IconData sqft = LucideIcons.ruler;
  static const IconData lot = LucideIcons.trees;
  static const IconData yearBuilt = LucideIcons.hammer;
  static const IconData propertyType = LucideIcons.building2;
  static const IconData apn = LucideIcons.fileText;
  static const IconData lender = LucideIcons.landmark;
  static const IconData trustee = LucideIcons.scale;
  static const IconData caseNumber = LucideIcons.hash;
  static const IconData auction = LucideIcons.gavel;
  static const IconData calendar = LucideIcons.calendar;
  static const IconData calculator = LucideIcons.calculator;
  static const IconData pin = LucideIcons.mapPin;

  // Settings
  static const IconData theme = LucideIcons.palette;
  static const IconData units = LucideIcons.moveHorizontal;
  static const IconData sun = LucideIcons.sun;
  static const IconData moon = LucideIcons.moon;
  static const IconData system = LucideIcons.smartphone;
  static const IconData dev = LucideIcons.code;
}
