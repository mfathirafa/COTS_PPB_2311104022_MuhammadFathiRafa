import 'package:flutter/material.dart';

import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../models/task.dart';
import '../../services/task_service.dart';
import '../widgets/primary_button.dart';

class TaskDetailPage extends StatefulWidget {
  final Task task;

  const TaskDetailPage({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late bool isDone;
  late TextEditingController noteController;

  @override
  void initState() {
    super.initState();
    isDone = widget.task.isDone;
    noteController = TextEditingController(text: widget.task.note);
  }

  Color _statusColor(String status) {
    switch (status) {
      case "SELESAI":
        return AppColors.success;
      case "TERLAMBAT":
        return AppColors.danger;
      default:
        return AppColors.primary;
    }
  }

  Future<void> _saveChanges() async {
    final newStatus = isDone ? "SELESAI" : "BERJALAN";

    await TaskService.updateTask(widget.task.id, {
      "is_done": isDone,
      "status": newStatus,
      "note": noteController.text,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final statusText = isDone ? "SELESAI" : widget.task.status;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        title: const Text("Detail Tugas", style: AppText.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =======================
            // JUDUL
            // =======================
            Text(widget.task.title, style: AppText.section),
            const SizedBox(height: 4),
            Text(
              widget.task.course,
              style: AppText.caption.copyWith(color: AppColors.muted),
            ),

            const SizedBox(height: 12),

            // =======================
            // STATUS BADGE
            // =======================
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _statusColor(statusText).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                statusText,
                style: AppText.caption.copyWith(
                  color: _statusColor(statusText),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // =======================
            // DEADLINE
            // =======================
            Text("Deadline", style: AppText.caption),
            const SizedBox(height: 4),
            Text(widget.task.deadline, style: AppText.body),

            const SizedBox(height: 24),

            // =======================
            // PENYELESAIAN
            // =======================
            const Text("Penyelesaian", style: AppText.section),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: isDone,
              title: const Text("Tugas sudah selesai"),
              subtitle: const Text("Centang jika tugas sudah final"),
              onChanged: (v) {
                if (v == null) return;
                setState(() {
                  isDone = v;
                });
              },
            ),

            const SizedBox(height: 16),

            // =======================
            // CATATAN
            // =======================
            const Text("Catatan", style: AppText.section),
            const SizedBox(height: 8),
            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Catatan tambahan",
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.border),
                ),
              ),
            ),

            const Spacer(),

            // =======================
            // SIMPAN
            // =======================
            PrimaryButton(
              label: "Simpan Perubahan",
              onTap: _saveChanges,
            ),
          ],
        ),
      ),
    );
  }
}