import 'package:badry_flutter_app/features/auth/data/model/screens_state_enum.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/delivery_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/gender_selection_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/role_selection_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/sign_up_form_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/test_drive_widget.dart';
import 'package:flutter/material.dart';

class SignUpTabBarWidget extends StatefulWidget {
  const SignUpTabBarWidget({super.key});

  @override
  State<SignUpTabBarWidget> createState() => _SignUpTabBarWidgetState();
}

class _SignUpTabBarWidgetState extends State<SignUpTabBarWidget> {
  List<ScreenStateEnum> rouleStateStake = [ScreenStateEnum.initial];

  Future<bool> _onPop() async {
    if (rouleStateStake.length > 1) {
      setState(() {
        rouleStateStake.removeLast();
      });
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        final shouldPop = await _onPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Builder(
        builder: (context) {
          switch (rouleStateStake.last) {
            case ScreenStateEnum.initial:
              return RoleSelectionWidget(
                onNext: () {
                  setState(() {
                    rouleStateStake.add(ScreenStateEnum.testDriv);
                  });
                },
                onNextDelivery: () {
                  setState(() {
                    rouleStateStake.add(ScreenStateEnum.delivery);
                  });
                },
              );
            case ScreenStateEnum.testDriv:
              return TestDriveWidget(
                onNext: () {
                  setState(() {
                    rouleStateStake.add(ScreenStateEnum.gender);
                  });
                },
              );
            case ScreenStateEnum.delivery:
              return DeliveryWidget(
                onNext: () {
                  setState(() {
                    rouleStateStake.add(ScreenStateEnum.gender);
                  });
                },
              );
            case ScreenStateEnum.gender:
              return GenderSelectionWidget(
                onNext: () {
                  setState(() {
                    rouleStateStake.add(ScreenStateEnum.signUpFrom);
                  });
                },
              );
            // case ScreenStateEnum.abilityStatus:
            //   return AbilityStatusWidget(
            //     onNext: () {
            //       setState(() {
            //         rouleStateStake.add(ScreenStateEnum.signUpFrom);
            //       });
            //     },
            //   );
            case ScreenStateEnum.signUpFrom:
              return SignUpFormWidget();
          }
        },
      ),
    );
  }
}
