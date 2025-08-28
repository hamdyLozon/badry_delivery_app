import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/user_header_widget.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/header_shimmer.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_cubit.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DriverHeaderWidget extends StatelessWidget {
  const DriverHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<DriverDetailsCubit, DriverDetailsState>(
          buildWhen: (previous, current) => current is DriverDataSuccess,
          builder: (context, state) {
            return state.maybeWhen(
              getDriverDataLoading: () => UserHeaderShimmer(),
              getDriverDataSuccess: (authResponse) {
                return Column(
                  children: [
                    UserHeaderWidget(
                      netowkImage: authResponse.data.user!.image!,
                      textStartAboveContainer: Container(
                        margin: EdgeInsetsDirectional.only(
                          start: 28.w,
                          bottom: 10.h,
                        ),
                      ),
                    ),
                    Text(
                      authResponse.data.user!.name!,
                      style: TextStyles.font16CloudGrayMedium,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        authResponse.data.user!.evaluation!,
                        (index) {
                          return SvgPicture.asset(
                            height: 30,
                            width: 30,
                            index < 3
                                ? ConstantImages.fillStareSvg
                                : ConstantImages.darkStarSvg,
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
        SizedBox(
          height: 22.h,
        ),
        Container(
          color: Colors.white.withValues(alpha: 0.4),
          width: double.infinity,
          height: 1,
        ),
      ],
    );
  }
}
