import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/capter_image_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final UserData userData;
  final UserRole userRole;
  const ProfileHeaderWidget({
    super.key,
    required this.userData,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    bool isTrainerOrDriver =
        userRole == UserRole.trainer || userRole == UserRole.driver;

    return Column(
      children: [
        CapterImageBlocBuilder(
          netowrkImage: userData.image!,
        ),
        Text(
          userData.name!,
          style: TextStyles.font16CloudGrayMedium,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            isTrainerOrDriver ? 5 : 0,
            (index) {
              return SvgPicture.asset(
                height: 30,
                width: 30,
                index < userData.evaluation!
                    ? ConstantImages.fillStareSvg
                    : ConstantImages.darkStarSvg,
              );
            },
          ),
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
