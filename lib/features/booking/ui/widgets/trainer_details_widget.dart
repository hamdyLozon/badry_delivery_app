import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/shared/widgets/activation_user_change_bloc_builder.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/booking_details.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/two_text_with_row_widget.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/user_document_grid_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerDetailsWidget extends StatelessWidget {
  final AuthResponse authResponse;
  const TrainerDetailsWidget({super.key, required this.authResponse});

  @override
  Widget build(BuildContext context) {
    final trainerCubit = context.read<TrainerCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            margin: EdgeInsetsDirectional.only(
              start: 28.w,
              end: 28.w,
              top: 20.h,
            ),
            child: Column(
              children: [
                TwoTextWithRowWidget(
                  whiteText: 'اسم السيارة',
                  amberText: authResponse.data.user!.careName ?? '',
                ),
                verticalSpace(28),
                TwoTextWithRowWidget(
                  whiteText: 'عدد سنوات القيادة',
                  amberText: '${authResponse.data.user!.experience!} سنوات',
                ),
                verticalSpace(28),
                // TwoTextWithRowWidget(
                //   whiteText: 'نوع الرخصة',
                //   amberText: 'أوتوماتيك',
                // ),
                TwoTextWithRowWidget(
                  whiteText: 'الحي',
                  amberText: authResponse.data.user!.region!,
                ),
              ],
            )),
        FutureBuilder(
          future: trainerCubit.getUserRole(),
          builder: (context, snapshot) {
            if (snapshot.data == null) {
              return const SizedBox.shrink();
            }

            if (snapshot.data == UserRole.admin) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: 28.w,
                      end: 28.w,
                      top: 20.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'تفعيل الحساب',
                              style: TextStyles.font16WhiteBold,
                            ),
                            ActivationUserChangeBlocBuilder(
                              userRole: UserRole.trainer,
                              trainerResponse: authResponse.data.user!,
                            ),
                          ],
                        ),
                        if (double.parse(authResponse.data.user!.latitude!) !=
                                0 &&
                            double.parse(authResponse.data.user!.longitude!) !=
                                0)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'موقع الأن',
                                style: TextStyles.font16WhiteBold,
                              ),
                              FloatingActionButton(
                                backgroundColor: ColorsManager.amber,
                                shape: CircleBorder(),
                                elevation: 0.0,
                                onPressed: () {
                                  authResponse.data.user!.setIdForFirebase =
                                      'trainer_${authResponse.data.user!.id}';
                                  context.pushNamed(
                                    Routes.adminMapScreen,
                                    arguments: {
                                      ConstantString.trainerOrDriverData:
                                          authResponse.data.user!
                                    },
                                  );
                                },
                                child: const Icon(
                                  Icons.map_outlined,
                                  color: ColorsManager.offWhite,
                                ),
                              ),
                            ],
                          ),
                        if (snapshot.data == UserRole.admin &&
                            trainerCubit.isTrainerHasDocument(
                                authResponse.data.user!)) ...[
                          verticalSpace(28),
                          Text(
                            'وثائق الحساب',
                            style: TextStyles.font16WhiteBold,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (snapshot.data == UserRole.admin &&
                      trainerCubit
                          .isTrainerHasDocument(authResponse.data.user!)) ...[
                    verticalSpace(12),
                    UserDocumentGridBuilder(userData: authResponse.data.user!),
                  ],
                ],
              );
            }

            return Column(
              children: [
                verticalSpace(30),
                if (authResponse.data.user!.trainerSchedules!.isNotEmpty)
                  BookingDetails(
                    userRole: snapshot.data!,
                    trainerSchedulesList:
                        authResponse.data.user!.trainerSchedules!,
                  )
              ],
            );
          },
        ),
      ],
    );
  }
}
