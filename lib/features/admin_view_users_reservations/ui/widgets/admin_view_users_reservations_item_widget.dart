import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/logic/admin_view_users_reservations_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminViewUsersReservationsItemWidget extends StatelessWidget {
  final Reservation reservation;
  final Color textColor = Colors.white;

  const AdminViewUsersReservationsItemWidget({
    super.key,
    required this.reservation,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminViewUsersReservationsCubit>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildText(reservation.client!.name!),
          _buildText(reservation.person!.name!),
          _buildText(reservation.time != null
              ? reservation.time!.time!
              : cubit.extractTime(reservation.createdAt!)),
          _buildText(reservation.day != null
              ? reservation.day!.day!
              : cubit.extractDate(reservation.createdAt!)),
          _buildText('${reservation.endPrice} ريال'),
        ],
      ),
    );
  }

  Widget _buildText(String text) {
    return SizedBox(
      width: 55.w,
      child: Text(
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        text,
        style: TextStyles.font14OfLightSilverMedium,
      ),
    );
  }
}
