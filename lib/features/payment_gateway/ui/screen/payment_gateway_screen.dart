import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/payment_gateway/ui/widgets/visa_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentGatewayScreen extends StatelessWidget {
  const PaymentGatewayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        suffixIconColor: ColorsManager.cloudGray,
        backgroundColor: ColorsManager.darkerGray,
        centerTitle: true,
        textWidget: Text(
          'الدفع',
          style: TextStyles.font18CloudGrayBold,
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsetsDirectional.only(
            start: 28.w,
            end: 28.w,
            top: 20.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/images/ic_payment_gateway.svg'),
              verticalSpace(50),
              VisaCardWidget(
                firstText: 'رقم البطاقة',
                firstHine: '059000000',
                scoundText: 'تاريخ الانتهاء',
                scoundHint: 'xx/xx',
                suffixIcon: SvgPicture.asset(
                  'assets/images/ic_visa.svg',
                ),
              ),
              verticalSpace(24),
              VisaCardWidget(
                firstText: 'حامل البطاقة',
                firstHine: 'حامل البطاقة',
                scoundText: 'CVV',
                scoundHint: 'CVV',
              ),
              verticalSpace(28),
              CustomButton(
                minWidth: double.infinity,
                onPressed: () {},
                child: Text(
                  'ادفع',
                  style: TextStyles.font17DarkGrayBold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
