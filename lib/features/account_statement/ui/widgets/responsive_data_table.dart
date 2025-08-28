import 'package:badry_flutter_app/features/account_statement/data/model/trainer_statment_account_response.dart';
import 'package:flutter/material.dart';

class ResponsiveDataTable extends StatelessWidget {
  final TrainerStatmentAccountData trainerStatmentAccountData;
  final double? width;

  const ResponsiveDataTable({
    super.key,
    required this.trainerStatmentAccountData,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header row with column titles
          Row(
            children: [
              // Name column header
              Expanded(
                flex: 2,
                child: Container(),
              ),
              // Date column header
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'التاريخ',
                      style: const TextStyle(
                        color: Color(0xFFD4AF37), // Gold color from screenshot
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              // Time column header
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'الوقت',
                      style: const TextStyle(
                        color: Color(0xFFD4AF37), // Gold color from screenshot
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              // Amount column header
              Expanded(
                flex: 2,
                child: Container(),
              ),
            ],
          ),

          // Data rows - dynamically generated from the data list
          _buildDataRow(trainerStatmentAccountData),
        ],
      ),
    );
  }

  Widget _buildDataRow(TrainerStatmentAccountData trainerStatmentAccountData) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Name column
        Text(
          'trainerS',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),

          overflow: TextOverflow.ellipsis, // Handle long text
          maxLines: 1, // Allow up to 2 lines for longer names
        ),
        // Date column with date value displayed directly under the header
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              trainerStatmentAccountData.date!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        // Time column with time value displayed directly under the header
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              trainerStatmentAccountData.time!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        // Amount column
        Text(
          '${trainerStatmentAccountData.endPrice} ريال',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
          overflow: TextOverflow.ellipsis, // Handle long text
        ),
      ],
    );
  }
}
