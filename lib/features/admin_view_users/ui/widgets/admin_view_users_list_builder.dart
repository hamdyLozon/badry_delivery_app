import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_users_item_widget.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:flutter/material.dart';

class AdminViewTrainerListBuilder extends StatelessWidget {
  final UserRole userRole;
  final List<UserData> trainers;
  const AdminViewTrainerListBuilder({super.key, required this.trainers, required this.userRole});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: trainers.length,
      itemBuilder: (context, index) {
        return AdminViewUsersItemWidget(
          trainerResponse: trainers[index],
          userRole : userRole,
        );
      },
    );
  }
}
