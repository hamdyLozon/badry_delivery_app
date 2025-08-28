import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CoachNameAndRate extends StatelessWidget {
  final TrainerResponse trainerResponse;
  const CoachNameAndRate({super.key, required this.trainerResponse});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          trainerResponse.name!,
          style: TextStyles.font14OffWhiteMedium,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            5,
            (index) {
              return SvgPicture.asset(
                index < trainerResponse.evaluation!
                    ? ConstantImages.fillStareSvg
                    : ConstantImages.darkStarSvg,
              );
            },
          ),
        ),
      ],
    );
  }
}
