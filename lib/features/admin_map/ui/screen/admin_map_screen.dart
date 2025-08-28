import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/features/admin_map/ui/widget/admin_map_bloc_consumer.dart';
import 'package:badry_flutter_app/features/admin_map/ui/widget/admin_map_bloc_listener.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:flutter/material.dart';

class AdminMapScreen extends StatelessWidget {
  final UserData userData;
  const AdminMapScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: customAppBar(context, backgroundColor: Colors.transparent),
      body: AdminMapBlocBuilder(
        userData: userData,
        child: AdminMapBlocConsumer(),
      ),
    );
  }
}
