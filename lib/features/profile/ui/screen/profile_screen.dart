import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/logout_widget.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/contact_us_widget.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/identification_papers_bloc_builder.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/logout_bloc_listener.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/profile_editing_bloc_lisetener.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/profile_getting_bloc_listener.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/header_profile_data_bloc_builder.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/my_reviews_transition_widget.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/profile_bottom_sheet_bloc_builder.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/row_with_text_and_arrow_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    return FutureBuilder(
      future: cubit.getUserRole(),
      builder: (context, snapshot) {
        final userRole = snapshot.data;
        if (userRole == null) {
          return Container();
        }
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Text(
              'الحساب الشخصي',
              style: TextStyles.font18DarkerGrayBold,
            ),
            backgroundColor: ColorsManager.amber,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                HeaderProfileDataBlocBuilder(
                  userRole: userRole,
                ),
                Container(
                  margin: EdgeInsetsDirectional.only(
                    start: 28.w,
                    end: 28.w,
                    top: 20.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          showBottomSheetDialog(
                            context,
                            userRole,
                            ProfileBottomSheetBlocBuilder(
                              profileCubit: cubit,
                              userRole: userRole,
                            ),
                          );
                        },
                        child: RowWithTextAndArrowIconWidget(
                          text: 'تعديل الحساب',
                        ),
                      ),
                      userRole == UserRole.trainer ||
                              userRole == UserRole.driver
                          // My Reviews
                          ? Column(
                              children: [
                                verticalSpace(34),
                                GestureDetector(
                                  onTap: () {
                                    showBottomSheetDialog(
                                      context,
                                      userRole,
                                      IdentificationPapersBlocBuilder(
                                        profileCubit: cubit,
                                      ),
                                    );
                                  },
                                  child: RowWithTextAndArrowIconWidget(
                                    text: 'تعديل أوراق الثبوت',
                                  ),
                                ),
                                verticalSpace(34),
                                MyReviewsTransitionWidget(
                                  userRole: userRole,
                                ),
                              ],
                            )
                          : SizedBox.shrink(),

                      //verticalSpace(34),
                      //VisaCardTransitionWidget(),
                      userRole == UserRole.trainer
                          ? Column(
                              children: [
                                verticalSpace(34),
                                GestureDetector(
                                  onTap: () {
                                    context.pushNamed(
                                        Routes.trainerSchedulesScreen);
                                  },
                                  child: RowWithTextAndArrowIconWidget(
                                    text: 'مواعيدي',
                                  ),
                                ),
                              ],
                            )
                          : SizedBox.shrink(),
                      verticalSpace(34),
                      ContactUsWidget(),
                      verticalSpace(34),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(Routes.privacyPolicyScreen);
                        },
                        child: RowWithTextAndArrowIconWidget(
                          text: 'الشروط و الأحكام',
                          icon: Icon(null),
                        ),
                      ),

                      verticalSpace(34),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => LogoutWidget(
                              logoutButtonPressed: () {
                                context.read<ProfileCubit>().emitLogoutStates();
                              },
                            ),
                          );
                        },
                        child: Text(
                          'تسجيل الخروج',
                          style: TextStyles.font16MmberRegular,
                        ),
                      ),
                      LogoutBlocListener(),
                      ProfileGettingBlocListener(
                        bottomSheetContext: context,
                      ),
                      ProfileEditingBlocLisetener()
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showBottomSheetDialog(
    BuildContext context,
    UserRole userRole,
    Widget child,
  ) {
    final profileCubit = context.read<ProfileCubit>();
    showModalBottomSheet(
      backgroundColor: ColorsManager.lightGrayish,
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return BlocProvider.value(
          value: profileCubit,
          child: child,
        );
      },
    );
  }
}
