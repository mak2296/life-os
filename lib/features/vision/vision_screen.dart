import 'package:flutter/material.dart';
import '../../core/widgets/feature_page.dart';

class VisionScreen extends StatelessWidget {
  const VisionScreen({super.key});
  @override
  Widget build(BuildContext context) => const FeaturePage(
    title: 'Vision',
    icon: Icons.visibility_outlined,
    message: 'Clarify what you are moving away from and the ordinary life you want to build.',
  );
}

