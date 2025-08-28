import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/success_and_error_alert_dialog.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_cubit.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_state.dart';
import 'package:badry_flutter_app/features/admin_map/ui/widget/admin_user_bottom_sheet.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminMapBlocBuilder extends StatelessWidget {
  final Widget child;
  final UserData userData;
  const AdminMapBlocBuilder({
    super.key,
    required this.child,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminMapCubit, AdminMapState>(
      buildWhen: (previous, current) => 
          current is LocationNameLoading ||
          current is LocationNameSuccess ||
          current is LocationNameError,
      builder: (context, state) {
        Widget overlay = const SizedBox();

        if (state is LocationNameLoading) {
          overlay = const Center(
            child: CircularProgressIndicator(
              color: ColorsManager.appPrimaryColor,
            ),
          );
        } else if (state is LocationNameSuccess) {
          overlay = Align(
            alignment: Alignment.bottomCenter,
            child: AdminUserBottomSheet(
              address: state.locationName,
              userData: userData,
            ),
          );
        } else if (state is LocationNameError) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showErrorDialog(context, state.apiErrorModel.getAllErrorMessages());
          });
        }

        return Stack(
          children: [
            child,
            overlay,
          ],
        );
      },
    );
  }
}
