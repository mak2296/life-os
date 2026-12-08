class Quest {
  const Quest({
    required this.id,
    required this.title,
    required this.xp,
    required this.sortOrder,
  });

  final String id;
  final String title;
  final int xp;
  final int sortOrder;
}

const defaultQuests = [
  Quest(id: 'focused_work', title: '60 minutes focused work', xp: 30, sortOrder: 0),
  Quest(id: 'physical_activity', title: '30 minutes physical activity', xp: 20, sortOrder: 1),
  Quest(id: 'learn_apply', title: 'Learn and apply something useful', xp: 20, sortOrder: 2),
  Quest(id: 'uncomfortable_task', title: 'Complete one uncomfortable task', xp: 15, sortOrder: 3),
  Quest(id: 'nightly_reflection', title: 'Nightly reflection', xp: 10, sortOrder: 4),
  Quest(id: 'avoid_scrolling', title: 'Avoid unnecessary scrolling', xp: 5, sortOrder: 5),
];

int dailyXp(Iterable<String> completedQuestIds) {
  final completed = completedQuestIds.toSet();
  return defaultQuests
      .where((quest) => completed.contains(quest.id))
      .fold(0, (total, quest) => total + quest.xp);
}

