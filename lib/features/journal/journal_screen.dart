import 'package:flutter/material.dart';
import '../../core/widgets/feature_page.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});
  @override
  Widget build(BuildContext context) => const FeaturePage(
    title: 'Journal',
    icon: Icons.menu_book_outlined,
    message: 'Make space to notice what worked, what did not, and what matters tomorrow.',
  );
}

