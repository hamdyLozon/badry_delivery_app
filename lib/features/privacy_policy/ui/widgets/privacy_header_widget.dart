import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class PrivacyHeaderWidget extends StatelessWidget {
  const PrivacyHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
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
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ColorsManager.amber.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shield,
                  color: ColorsManager.amber,
                  size: 32,
                ),
              ),
              horizontalSpace(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'سياسة الخصوصية وشروط الاستخدام لتطبيق بدري',
                      style: TextStyles.font18VeryDarkGrayBold,
                    ),
                    verticalSpace( 4),
                    Text(
                      'آخر تحديث: 20 مايو 2025',
                      style: TextStyles.font14VeryDarkGrayMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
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
          child: Text(
            'مرحبًا بكم في تطبيق بدري، والذي يقدم خدمات توصيل الركاب وتدريب القيادة داخل المملكة العربية السعودية. حرصًا منا على خصوصيتكم وامتثالًا للأنظمة واللوائح المعمول بها داخل المملكة، فإننا نوضح لكم فيما يلي سياسة الخصوصية وشروط الاستخدام الخاصة بالتطبيق.',
            style: TextStyles.font14VeryDarkGrayMedium,
          ),
        ),
      ],
    );
  }
}