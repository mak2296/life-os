import 'package:flutter/material.dart';
import '../../core/widgets/feature_page.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});
  @override
  Widget build(BuildContext context) => const FeaturePage(
    title: 'Stats',
    icon: Icons.bar_chart_outlined,
    message: 'Your real activity will appear here after you begin completing daily quests.',
  );
}

