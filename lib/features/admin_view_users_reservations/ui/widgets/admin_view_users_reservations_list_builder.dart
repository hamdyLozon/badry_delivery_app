import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/widgets/admin_view_users_reservations_item_widget.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminViewUsersReservationsListBuilder extends StatelessWidget {
  final List<Reservation> trainerReservationData;

  const AdminViewUsersReservationsListBuilder({
    super.key,
    required this.trainerReservationData,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: trainerReservationData.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return AdminViewUsersReservationsItemWidget(
            reservation: trainerReservationData[index],
          );
        },
      ),
    );
  }
}
