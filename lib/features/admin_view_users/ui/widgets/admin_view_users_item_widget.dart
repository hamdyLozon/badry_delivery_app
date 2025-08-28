import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/shared/widgets/activation_user_change_bloc_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/trainer_name_and_rate.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/widgets/trainer_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminViewUsersItemWidget extends StatelessWidget {
  final UserRole userRole;
  final UserData trainerResponse;
  const AdminViewUsersItemWidget({super.key, required this.trainerResponse,required this.userRole});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (trainerResponse.trainerSchedules != null) {
          context.pushNamed(
            Routes.bookingScreen,
            arguments: {ConstantString.nearestTrainers: trainerResponse.id},
          );
        } else {
          context.pushNamed(
            Routes.driverDetailsScreen,
            arguments: {ConstantString.nearestTrainers: trainerResponse.id},
          );
        }
      },
      child: Container(
        alignment: AlignmentDirectional.topCenter,
        margin: EdgeInsetsDirectional.only(
          start: 28.w,
          end: 28.w,
          bottom: 8.h,
          top: 4.h,
        ),
        padding: EdgeInsetsDirectional.only(
          start: 20.w,
          end: 35.w,
          top: 20.h,
        ),
        decoration: BoxDecoration(
          color: ColorsManager.ironGray,
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TrainerImageWidget(
                  image: trainerResponse.image!,
                ),
                horizontalSpace(10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TrainerNameAndRate(
                        trainerResponse: trainerResponse,
                      ),
                      verticalSpace(17),
                      Text(
                        '${trainerResponse.noReservation} حجز',
                        style: TextStyles.font14OfLightSilverMedium,
                      ),
                    ],
                  ),
                ),
                Center(
                  child: ActivationUserChangeBlocBuilder(
                    userRole: userRole,
                    trainerResponse: trainerResponse,
                  ),
                )
              ],
            ),
            verticalSpace(8),
          ],
        ),
      ),
    );
  }
}
