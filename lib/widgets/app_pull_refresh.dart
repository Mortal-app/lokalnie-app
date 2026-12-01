import 'package:flutter/material.dart';

import '../theme/widzew_ui.dart';
import '../utils/flutter_runtime.dart';

/// Pull-to-refresh z fizyką, która działa też na krótkich / pustych listach.
class AppPullRefresh extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final Key? indicatorKey;

  const AppPullRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
    this.indicatorKey,
  });

  static Future<void> settle() async {
    if (isFlutterWidgetTest) return;
    await Future<void>.delayed(const Duration(milliseconds: 280));
  }

  static ScrollPhysics get physics => WidzewUi.listPhysics;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: indicatorKey,
      displacement: 28,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
