import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_reservation_response.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_cubit.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainer_statement_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainersReservationsItemWidget extends StatefulWidget {
  final bool isTrainer;
  final TrainerReservationData trainerReservationData;
  const TrainersReservationsItemWidget(
      {super.key,
      required this.trainerReservationData,
      required this.isTrainer});

  @override
  State<TrainersReservationsItemWidget> createState() =>
      _TrainersReservationsItemWidgetState();
}

class _TrainersReservationsItemWidgetState
    extends State<TrainersReservationsItemWidget> {
  late bool isShownDetails;

  @override
  void initState() {
    isShownDetails = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.trainerReservationData.name,
                style: TextStyles.font14OfLightSilverMedium,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                '${widget.trainerReservationData.totalPrice} ريال',
                style: TextStyles.font14OfLightSilverMedium,
              ),
            ],
          ),
          Visibility(
            visible: isShownDetails,
            child: BlocProvider.value(
              value: context.read<AccountStatementCubit>(),
              child: TrainerStatementBlocBuilder() ,
            ),
          ),
          verticalSpace(16),
          GestureDetector(
            onTap: () {
              setState(() {
                if (widget.isTrainer) {
                  context
                      .read<AccountStatementCubit>()
                      .getTrainerStatementAccount(
                          widget.trainerReservationData.id);
                } else {
                  context
                      .read<AccountStatementCubit>()
                      .getDriverStatementAccount(
                          widget.trainerReservationData.id);
                }
                isShownDetails = !isShownDetails;
              });
            },
            child: !isShownDetails
                ? Text(
                    'تفاصيل الحجز',
                    style: TextStyles.font14AmberMedium,
                  )
                : const Icon(Icons.keyboard_arrow_down_rounded,
                    color: Colors.yellow, size: 32),
          ),
          verticalSpace(14),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 50.w),
            color: ColorsManager.cloudGray,
            width: double.infinity,
            height: 1,
          ),
        ],
      ),
    );
  }
}
