import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/widgets/closest_rainer_item_widget.dart';
import 'package:flutter/material.dart';

class ClosestTrainersListBuilder extends StatelessWidget {
  final NearestTrainersResponse nearestTrainersResponse;
  const ClosestTrainersListBuilder(
      {super.key, required this.nearestTrainersResponse});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: nearestTrainersResponse.trainerData.length,
      itemBuilder: (context, index) {
        if (nearestTrainersResponse.trainerData.isNotEmpty) {
          return ClosestRainerItemWidget(
              trainerResponse: nearestTrainersResponse.trainerData[index]);
        } else {
          return Center(
            child: Text(nearestTrainersResponse.message!),
          );
        }
      },
    );
  }
}
