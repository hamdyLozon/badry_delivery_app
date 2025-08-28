import 'package:badry_flutter_app/features/trip_tracking/ui/widgets/back_button_widget.dart';
import 'package:badry_flutter_app/features/trip_tracking/ui/widgets/bottom_card_widget.dart';
import 'package:badry_flutter_app/features/trip_tracking/ui/widgets/trip_tracking_bloc_builder.dart';
import 'package:flutter/material.dart';

class TripTrackingScreen extends StatelessWidget {
  const TripTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          TripTrackingBlocBuilder(),
          BackButtonWidget(),
          BottomCardWidget(),
        ],
      ),
    );
  }
}
