import 'package:flutter/material.dart';
import '../../core/widgets/feature_page.dart';

class MissionScreen extends StatelessWidget {
  const MissionScreen({super.key});
  @override
  Widget build(BuildContext context) => const FeaturePage(
    title: 'Mission',
    icon: Icons.flag_outlined,
    message: 'Choose one meaningful, measurable outcome for the next 30 calendar days.',
  );
}

