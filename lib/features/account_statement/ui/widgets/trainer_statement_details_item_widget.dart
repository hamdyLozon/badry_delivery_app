import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_statment_account_response.dart';
import 'package:flutter/material.dart';

class TrainerStatementDetailsItemWidget extends StatelessWidget {
  final TrainerStatmentAccountData trainerStatmentAccountData;

  const TrainerStatementDetailsItemWidget({
    super.key,
    required this.trainerStatmentAccountData,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
            width: 55,
            child: _buildCell(trainerStatmentAccountData.clientName!)),
        _buildCell(trainerStatmentAccountData.time!),
        _buildCell(trainerStatmentAccountData.date!),
        _buildCell('${trainerStatmentAccountData.endPrice} ريال'),
      ],
    );
  }

  Widget _buildCell(String text) {
    return Text(
      text,
      style: TextStyles.font14OfLightSilverMedium,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }
}
