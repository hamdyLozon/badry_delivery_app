import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/contact_options_widget.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/row_with_text_and_arrow_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactUsWidget extends StatefulWidget {
  const ContactUsWidget({super.key});

  @override
  State<ContactUsWidget> createState() => _ContactUsWidgetState();
}

class _ContactUsWidgetState extends State<ContactUsWidget>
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
    return Column(
      children: [
        GestureDetector(
          onTap: _toggleExpansion,
          child: RowWithTextAndArrowIconWidget(
            text: 'تواصل معنا',
          ),
        ),
        SizeTransition(
          sizeFactor: _sizeAnimation,
          axis: Axis.vertical,
          axisAlignment: -1.0,
          child: Padding(
            padding: EdgeInsetsDirectional.only(top: 8.h),
            child: ContactOptionsWidget(
              onInstagramTap: () {
                context.read<ProfileCubit>().launchInstagram('badryapp');
              },
              onPhoneTap: () {
                context
                    .read<ProfileCubit>()
                    .makePhoneCall(ConstantString.numberOfCallUs);
              },
              onTwitterTap: () {
                context.read<ProfileCubit>().launchTwitter('badryapp');
              },
            ),
          ),
        ),
      ],
    );
  }
}
