import 'package:flutter/material.dart';

import '../../controllers/task_controller.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../models/task.dart';
import '../widgets/task_card.dart';
import 'task_detail_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  late Future<List<Task>> tasks;
  String selectedFilter = "SEMUA";

  @override
  void initState() {
    super.initState();
    tasks = TaskController.fetchTasks();
  }

  List<Task> _applyFilter(List<Task> all) {
    switch (selectedFilter) {
      case "BERJALAN":
        return all.where((t) => t.status == "BERJALAN").toList();
      case "SELESAI":
        return all.where((t) => t.status == "SELESAI").toList();
      case "TERLAMBAT":
        return all.where((t) => t.status == "TERLAMBAT").toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        title: const Text("Daftar Tugas", style: AppText.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // =======================
            // SEARCH (OPSIONAL UI)
            // =======================
            TextField(
              decoration: InputDecoration(
                hintText: "Cari tugas atau mata kuliah...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // =======================
            // FILTER CHIP
            // =======================
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _filterChip("SEMUA"),
                  _filterChip("BERJALAN"),
                  _filterChip("SELESAI"),
                  _filterChip("TERLAMBAT"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // =======================
            // TASK LIST
            // =======================
            Expanded(
              child: FutureBuilder<List<Task>>(
                future: tasks,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final filtered = _applyFilter(snapshot.data!);

                  if (filtered.isEmpty) {
                    return const Center(
                      child: Text("Tidak ada tugas"),
                    );
                  }

                  return ListView(
                    children: filtered.map((task) {
                      return TaskCard(
                        task: task,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TaskDetailPage(task: task),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =======================
  // FILTER CHIP WIDGET
  // =======================
  Widget _filterChip(String label) {
    final bool isActive = selectedFilter == label;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isActive,
        onSelected: (_) {
          setState(() {
            selectedFilter = label;
          });
        },
        selectedColor: AppColors.primary.withOpacity(0.15),
        labelStyle: TextStyle(
          color: isActive ? AppColors.primary : AppColors.muted,
          fontWeight: FontWeight.w600,
        ),
        backgroundColor: AppColors.surface,
        shape: StadiumBorder(
          side: BorderSide(color: AppColors.border),
        ),
      ),
    );
  }
}