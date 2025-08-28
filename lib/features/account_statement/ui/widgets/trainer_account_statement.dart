import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/account_statement_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerAccountStatement extends StatelessWidget {
  final bool isTrainer;
  const TrainerAccountStatement({super.key, required this.isTrainer});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'اسم',
                  style: TextStyles.font16AmberMedium,
                ),
                Text(
                  'السعر',
                  style: TextStyles.font16AmberMedium,
                ),
              ],
            ),
          ),
          Container(
            color: ColorsManager.cloudGray,
            width: double.infinity,
            height: 1,
          ),
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: AccountStatementBlocBuilder(isTrainer:isTrainer ,),
          ),
        ],
      ),
    );
  }
}
