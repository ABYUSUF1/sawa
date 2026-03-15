import 'package:flutter/material.dart';

class Destinations {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  final IconData? floatingIcon;
  final void Function()? onFloatTapped;

  final IconData? upperFloatIcon;
  final void Function()? onUpperFloatTapped;

  final Widget defaultTabletPanel;

  const Destinations({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.defaultTabletPanel,
    this.floatingIcon,
    this.onFloatTapped,
    this.upperFloatIcon,
    this.onUpperFloatTapped,
  });
}
