import 'package:flutter/material.dart';
import '../../models/task.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const TaskCard({super.key, required this.task, required this.onTap});

  Color statusColor() {
    if (task.status == "SELESAI") return AppColors.success;
    if (task.status == "TERLAMBAT") return AppColors.danger;
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: statusColor(),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: AppText.body),
                  const SizedBox(height: 4),
                  Text(task.course,
                      style: AppText.caption
                          .copyWith(color: AppColors.muted)),
                ],
              ),
            ),
            Text(task.deadline,
                style:
                    AppText.caption.copyWith(color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}