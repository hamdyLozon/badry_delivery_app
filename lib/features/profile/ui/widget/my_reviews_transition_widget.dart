import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/row_with_text_and_arrow_icon_widget.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/trainer_rating_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyReviewsTransitionWidget extends StatefulWidget {
  final UserRole userRole;
  const MyReviewsTransitionWidget({super.key, required this.userRole});

  @override
  State<MyReviewsTransitionWidget> createState() =>
      _MyReviewsTransitionWidgetState();
}

class _MyReviewsTransitionWidgetState extends State<MyReviewsTransitionWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _sizeAnimation;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _sizeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  void _toggleExpansion() {
    setState(() {
      if (widget.userRole == UserRole.trainer) {
        context.read<ProfileCubit>().emitGetTrainerRating();
      } else {
        context.read<ProfileCubit>().emitGetDriverRating();
      }
      isExpanded = !isExpanded;
      isExpanded ? _controller.forward() : _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          GestureDetector(
            onTap: _toggleExpansion,
            child: RowWithTextAndArrowIconWidget(
              text: 'تقييماتي',
            ),
          ),
          SizeTransition(
            sizeFactor: _sizeAnimation,
            axis: Axis.vertical,
            axisAlignment: -1.0,
            child: Padding(
              padding: EdgeInsetsDirectional.only(top: 28.h),
              child: TrainerRatingBlocBuilder(),
            ),
          ),
        ],
      ),
    );
  }
}
