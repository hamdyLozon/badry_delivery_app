import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_cubit.dart';
import 'package:badry_flutter_app/features/trainer_schedules/ui/widget/teainer_schedule_bloc_builder.dart';
import 'package:badry_flutter_app/features/trainer_schedules/ui/widget/trainer_schedule_deletion_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerSchedulesScreen extends StatelessWidget {
  const TrainerSchedulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'عرض المواعيد',
          style: TextStyles.font18CloudGrayBold,
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: ColorsManager.darkerGray,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context
              .pushNamed(Routes.trainerSelectionScheduleScreen, arguments: {
            ConstantString.trainerSchedule:
                context.read<TrainerSchedulesCubit>().trainerScheduleReponse,
          });
          if (result == true) {
            context
                .read<TrainerSchedulesCubit>()
                .emitGetTrainerScheduleStates();
          }
        },
        backgroundColor: ColorsManager.amber,
        shape: const CircleBorder(),
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding:
            EdgeInsetsDirectional.symmetric(horizontal: 20.h, vertical: 10.w),
        child: Column(
          children: [
            Expanded(child: TeainerScheduleBlocBuilder()),
            TrainerScheduleDeletionBlocListener()
          ],
        ),
      ),
    );
  }
}
