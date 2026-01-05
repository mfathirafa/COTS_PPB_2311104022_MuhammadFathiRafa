import 'package:flutter/material.dart';

import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../services/task_service.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';

class TaskAddPage extends StatefulWidget {
  const TaskAddPage({super.key});

  @override
  State<TaskAddPage> createState() => _TaskAddPageState();
}

class _TaskAddPageState extends State<TaskAddPage> {
  final titleController = TextEditingController();
  final courseController = TextEditingController();
  final noteController = TextEditingController();

  DateTime? selectedDeadline;

  // =======================
  // PICK DATE
  // =======================
  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDeadline = picked;
      });
    }
  }

  // =======================
  // SUBMIT FORM
  // =======================
  Future<void> _submit() async {
    if (titleController.text.isEmpty ||
        courseController.text.isEmpty ||
        selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Judul, mata kuliah, dan deadline wajib diisi"),
        ),
      );
      return;
    }

    await TaskService.addTask({
      "title": titleController.text,
      "course": courseController.text,
      "deadline": selectedDeadline!.toIso8601String().split("T").first,
      "status": "BERJALAN",
      "note": noteController.text,
      "is_done": false,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        title: const Text("Tambah Tugas", style: AppText.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =======================
            // JUDUL TUGAS
            // =======================
            const Text("Judul Tugas", style: AppText.section),
            const SizedBox(height: 8),
            InputField(
              controller: titleController,
              hint: "Masukkan judul tugas",
            ),

            const SizedBox(height: 16),

            // =======================
            // MATA KULIAH
            // =======================
            const Text("Mata Kuliah", style: AppText.section),
            const SizedBox(height: 8),
            InputField(
              controller: courseController,
              hint: "Masukkan mata kuliah",
            ),

            const SizedBox(height: 16),

            // =======================
            // DEADLINE
            // =======================
            const Text("Deadline", style: AppText.section),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickDeadline,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        selectedDeadline == null
                            ? "Pilih tanggal"
                            : selectedDeadline!
                                .toIso8601String()
                                .split("T")
                                .first,
                        style: AppText.body.copyWith(
                          color: selectedDeadline == null
                              ? AppColors.muted
                              : AppColors.text,
                        ),
                      ),
                    ),
                    const Icon(Icons.calendar_today,
                        size: 18, color: AppColors.muted),
                  ],
                ),
              ),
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
                hintText: "Catatan tambahan (opsional)",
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
            // SUBMIT BUTTON
            // =======================
            PrimaryButton(
              label: "Simpan",
              onTap: _submit,
            ),
          ],
        ),
      ),
    );
  }
}