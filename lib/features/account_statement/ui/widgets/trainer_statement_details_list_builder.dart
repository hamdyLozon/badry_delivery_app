import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_statment_account_response.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainer_statement_details_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerStatementDetailsListBuilder extends StatelessWidget {
  final List<TrainerStatmentAccountData> trainerStatmentAccountDataList;

  const TrainerStatementDetailsListBuilder({
    super.key,
    required this.trainerStatmentAccountDataList,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: Column(
        children: [
          // Header row moved here
          _buildHeaderRow(),
          const SizedBox(height: 10),
          // Data items
          ...trainerStatmentAccountDataList
              .map((data) => TrainerStatementDetailsItemWidget(
                    trainerStatmentAccountData: data,
                  )),
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHeaderText(''),
        _buildHeaderText('الوقت'),
        _buildHeaderText('اليوم'),
        _buildHeaderText(''),
      ],
    );
  }

  Widget _buildHeaderText(String text) {
    return Text(
      text,
      textAlign: TextAlign.right,
      style: TextStyles.font16AmberMedium,
    );
  }
}
