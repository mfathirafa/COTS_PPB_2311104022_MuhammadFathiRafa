import 'package:flutter/material.dart';

import '../../controllers/task_controller.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../models/task.dart';
import '../widgets/primary_button.dart';
import '../widgets/task_card.dart';
import 'task_add_page.dart';
import 'task_list_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<List<Task>> tasks;

  @override
  void initState() {
    super.initState();
    tasks = TaskController.fetchTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        title: const Text("Tugas Besar", style: AppText.title),
        actions: [
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TaskListPage()),
            ),
            child: const Text(
              "Daftar Tugas",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<Task>>(
          future: tasks,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final allTasks = snapshot.data!;
            final selesaiCount =
                allTasks.where((t) => t.status == "SELESAI").length;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // STAT CARD
                Row(
                  children: [
                    _statCard(
                      title: "Total Tugas",
                      value: allTasks.length.toString(),
                    ),
                    const SizedBox(width: 12),
                    _statCard(
                      title: "Selesai",
                      value: selesaiCount.toString(),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // TUGAS TERDEKAT
                const Text("Tugas Terdekat", style: AppText.section),
                const SizedBox(height: 12),
                ..._nearestTasks(allTasks),

                const Spacer(),

                // TAMBAH TUGAS BUTTON
                PrimaryButton(
                  label: "Tambah Tugas",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TaskAddPage()),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // =======================
  // WIDGET STAT CARD
  // =======================
  Widget _statCard({
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppText.caption.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            Text(value, style: AppText.title),
          ],
        ),
      ),
    );
  }

  // =======================
  // TUGAS TERDEKAT (MAX 3)
  // =======================
  List<Widget> _nearestTasks(List<Task> tasks) {
    final sorted = [...tasks];
    sorted.sort((a, b) => a.deadline.compareTo(b.deadline));

    return sorted.take(3).map((task) {
      return TaskCard(
        task: task,
        onTap: () {},
      );
    }).toList();
  }
}