import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/scoring/quest.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('Today'),
            actions: [
              IconButton(
                tooltip: 'Settings',
                onPressed: () => context.push('/settings'),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            sliver: SliverList.list(
              children: [
                Text('Build the day you want to repeat.', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 24),
                const _XpCard(),
                const SizedBox(height: 28),
                Text('Daily quests', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...defaultQuests.map((quest) => _QuestPreview(quest: quest)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _XpCard extends StatelessWidget {
  const _XpCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Daily XP', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text('0 / 100', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  const Text('Target: 70 XP'),
                ],
              ),
            ),
            const Semantics(label: 'Current streak: 0 days', child: Chip(label: Text('0 day streak'))),
          ],
        ),
      ),
    );
  }
}

class _QuestPreview extends StatelessWidget {
  const _QuestPreview({required this.quest});

  final Quest quest;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        minTileHeight: 64,
        leading: const Icon(Icons.radio_button_unchecked),
        title: Text(quest.title),
        trailing: Text('+${quest.xp} XP'),
        subtitle: const Text('Persistence arrives in the next data slice'),
      ),
    );
  }
}

