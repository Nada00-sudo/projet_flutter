// ============================================================
// VIEW : StatsView
// Écran statistiques
// ============================================================

import 'package:flutter/material.dart';
import '../models/task.dart';
import '../controllers/task_controller.dart';

class StatsView extends StatelessWidget {
  final List<Task> tasks;

  const StatsView({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final stats = TaskController.getStats(tasks);
    final total = stats['total']!;
    final done = stats['done']!;
    final percent = total == 0 ? 0.0 : done / total;

    final haute = tasks.where((t) => t.priority == 'Haute').length;
    final moyenne = tasks.where((t) => t.priority == 'Moyenne').length;
    final basse = tasks.where((t) => t.priority == 'Basse').length;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progression globale
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Progression globale',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: percent,
                        minHeight: 14,
                        backgroundColor: Colors.grey.shade200,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$done / $total tâches terminées (${(percent * 100).toStringAsFixed(0)}%)',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Compteurs
            Row(
              children: [
                _StatCard(
                    label: 'Total', value: '$total', color: Colors.blue),
                const SizedBox(width: 12),
                _StatCard(
                    label: 'En cours',
                    value: '${stats['pending']}',
                    color: Colors.orange),
                const SizedBox(width: 12),
                _StatCard(
                    label: 'Terminées',
                    value: '$done',
                    color: Colors.green),
              ],
            ),
            const SizedBox(height: 24),

            // Par priorité
            const Text('Par priorité',
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _PriorityBar(label: 'Haute', count: haute, total: total, color: Colors.red),
            const SizedBox(height: 8),
            _PriorityBar(label: 'Moyenne', count: moyenne, total: total, color: Colors.orange),
            const SizedBox(height: 8),
            _PriorityBar(label: 'Basse', count: basse, total: total, color: Colors.green),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Text(value,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: color)),
              const SizedBox(height: 4),
              Text(label,
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriorityBar extends StatelessWidget {
  final String label;
  final int count;
  final int total;
  final Color color;

  const _PriorityBar(
      {required this.label,
      required this.count,
      required this.total,
      required this.color});

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : count / total;
    return Row(
      children: [
        SizedBox(
            width: 60,
            child:
                Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w500))),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 10,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
