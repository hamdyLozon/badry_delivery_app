import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/screen/admin_view_users_screen.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/location_map/ui/widgets/floation_action_button_bloc_builder.dart';
import 'package:badry_flutter_app/features/location_map/ui/widgets/google_map_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationMapScreen extends StatelessWidget {
  const LocationMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: context.read<LocationMapCubit>().getUserRole(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return Center(
                child: CircularProgressIndicator(
              color: ColorsManager.appPrimaryColor,
            ));
          }
          return snapshot.data != UserRole.admin
              ? Scaffold(
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.endFloat,
                  floatingActionButton: FloationActionButtonBlocBuilder(),
                  body: GoogleMapBlocConsumer(userRole: snapshot.data!,),
                )
              : AdminViewUsersScreen();
        });
  }
}
