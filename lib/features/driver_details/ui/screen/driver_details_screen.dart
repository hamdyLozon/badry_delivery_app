import 'package:badry_flutter_app/core/shared/widgets/admin_user_activation_listener.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/features/driver_details/ui/widgets/driver_data_bloc_builder.dart';
import 'package:badry_flutter_app/features/driver_details/ui/widgets/driver_header_widget.dart';
import 'package:flutter/material.dart';

class DriverDetailsScreen extends StatelessWidget {
  const DriverDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, backgroundColor: ColorsManager.amber),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DriverHeaderWidget(),
            Column(
              children: [
                DriverDataBlocBuilder(),
                AdminUserActivationListener(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
