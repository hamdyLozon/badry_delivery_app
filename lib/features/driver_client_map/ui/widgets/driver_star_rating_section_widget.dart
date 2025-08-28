import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DriverStarRatingSectionWidget extends StatefulWidget {
  const DriverStarRatingSectionWidget({super.key});

  @override
  State<DriverStarRatingSectionWidget> createState() => _StarRatingSectionWidgetState();
}

class _StarRatingSectionWidgetState extends State<DriverStarRatingSectionWidget> with SingleTickerProviderStateMixin{

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

   @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  void _handleRatingChange(int rating) {
    setState(() {
      context.read<MapCubit>().starsNumber = rating;
    });

    // Play animation for the selected star
    _animationController.reset();
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        return GestureDetector(
          onTap: () => _handleRatingChange(starIndex),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                // Apply scale animation only to the selected star
                final scale =
                    starIndex == context.read<MapCubit>().starsNumber ? _scaleAnimation.value : 1.0;
                return Transform.scale(
                  scale: scale,
                  child: starIndex <= context.read<MapCubit>().starsNumber
                      ? SvgPicture.asset(
                          'assets/images/ic_fill_stars.svg',
                          height: 30.h,
                          width: 30.w,
                        )
                      : SvgPicture.asset(
                          'assets/images/ic_empty_star.svg',
                          height: 34.h,
                          width: 34.w,
                        ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
