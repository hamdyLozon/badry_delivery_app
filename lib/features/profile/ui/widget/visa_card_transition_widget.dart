import 'package:badry_flutter_app/features/profile/ui/widget/row_with_text_and_arrow_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VisaCardTransitionWidget extends StatefulWidget {
  const VisaCardTransitionWidget({super.key});

  @override
  State<VisaCardTransitionWidget> createState() =>
      _VisaCardTransitionWidgettState();
}

class _VisaCardTransitionWidgettState extends State<VisaCardTransitionWidget>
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
            text: 'البطاقة',
          ),
        ),
        SizeTransition(
          sizeFactor: _sizeAnimation,
          axis: Axis.vertical,
          axisAlignment: -1.0,
          child: Padding(
            padding: EdgeInsetsDirectional.only(top: 28.h),
            child: Container()//VisaCardWidget(),
          ),
        ),
      ],
    );
  }
}
