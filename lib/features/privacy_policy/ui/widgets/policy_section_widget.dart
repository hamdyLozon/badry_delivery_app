import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class PolicySectionWidget extends StatelessWidget {
  final String title;
  final String content;
  const PolicySectionWidget({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 24,
                width: 4,
                decoration: BoxDecoration(
                  color: ColorsManager.amber,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              horizontalSpace(8),
              Text(
                title,
                style: TextStyles.font18VeryDarkGrayBold,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyles.font14VeryDarkGrayMedium,
          ),
        ],
      ),
    );
  }
}