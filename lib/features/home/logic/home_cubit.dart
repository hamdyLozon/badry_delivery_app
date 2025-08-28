import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/account_statement/ui/screen/account_statement_screen.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/screen/admin_view_users_screen.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/ui/screen/admin_view_users_reservations_screen.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/logic/driver_client_reservation_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/ui/screen/driver_client_reservations_screen.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/driver_map/ui/screen/trip_screen.dart';
import 'package:badry_flutter_app/features/driver_reservation/logic/driver_reservation_cubit.dart';
import 'package:badry_flutter_app/features/driver_reservation/ui/screen/driver_reservation_screen.dart';
import 'package:badry_flutter_app/features/home/logic/home_state.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/location_map/ui/screen/location_map_screen.dart';
import 'package:badry_flutter_app/features/my_journey/ui/screen/reservations_screen.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/ui/screen/notifications_screen.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/screen/profile_screen.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/screens/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  int selectedIndex = 0;
  HomeCubit() : super(const HomeState.initial());

  List<Widget> screens = [
    BlocProvider(
      create: (context) => getIt<LocationMapCubit>()..checkInitialStatus(),
      child: const LocationMapScreen(),
    ),
    ReservationsScreen(),
    BlocProvider(
        create: (context) =>
            getIt<NotificationCubit>()..emitNotificationsStates(),
        child: NotificationsScreen()),
    BlocProvider(
        create: (context) => getIt<ProfileCubit>()..emitUserDataStates(),
        child: ProfileScreen()),
  ];

  List<dynamic> listOfIcons = [
    ConstantImages.locationSvg,
    ConstantImages.carSvg,
    ConstantImages.notificationSvg,
    ConstantImages.profileSvg,
  ];
  //for admin
  List<Widget> adminScreens = [
    BlocProvider(
      create: (context) => getIt<LocationMapCubit>()..checkInitialStatus(),
      child: const AdminViewUsersScreen(),
    ),
    AdminViewUsersReservationsScreen(),
    BlocProvider(
        create: (context) =>
            getIt<NotificationCubit>()..emitNotificationsStates(),
        child: NotificationsScreen()),
    AccountStatementScreen(),
    BlocProvider(
        create: (context) => getIt<ProfileCubit>()..emitUserDataStates(),
        child: ProfileScreen()),
  ];
  //for admin
  List<dynamic> listOfIconsForAdmin = [
    ConstantImages.locationSvg,
    ConstantImages.carSvg,
    ConstantImages.notificationSvg,
    ConstantImages.accountStatmentSvg,
    ConstantImages.profileSvg,
  ];

  //for driver client
  List<Widget> driverClientScreens = [
    BlocProvider(
      create: (context) => getIt<MapCubit>()..checkInitialStatus(),
      child: const MapScreen(),
    ),
    BlocProvider(
      create: (context) =>  getIt<DriverClientReservationCubit>()
        ..emitAllReservationsStates(),
      child: DriverClientReservationsScreen()),
    BlocProvider(
        create: (context) =>
            getIt<NotificationCubit>()..emitNotificationsStates(),
        child: NotificationsScreen()),
    BlocProvider(
        create: (context) => getIt<ProfileCubit>()..emitUserDataStates(),
        child: ProfileScreen()),
  ];

  //for driver
  List<Widget> driverScreens = [
    BlocProvider(
      create: (context) => getIt<TripCubit>()..checkInitialStatus(),
      child: const TripScreen(),
    ),
    BlocProvider(
      create: (context) => getIt<DriverReservationCubit>()
        ..emitAllDriverReservationsStates(),
      child: DriverReservationScreen()),
    BlocProvider(
        create: (context) =>
            getIt<NotificationCubit>()..emitNotificationsStates(),
        child: NotificationsScreen()),
    BlocProvider(
        create: (context) => getIt<ProfileCubit>()..emitUserDataStates(),
        child: ProfileScreen()),
  ];

  void changeNavBarItem(int index) {
    selectedIndex = index;
    emit(HomeState.changeNavBarItem(index));
  }

  Future<UserRole> getUserRole() async {
    final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(roleNumber);
  }

  Future<int> getNavBarIconCount() async {
    if (await getUserRole() == UserRole.admin) {
      return listOfIconsForAdmin.length;
    } else {
      return listOfIcons.length;
    }
  }

  Future<List<Widget>> getScreens() async {
    if (await getUserRole() == UserRole.admin) {
      return adminScreens;
    } else if (await getUserRole() == UserRole.driverClient) {
      return driverClientScreens;
    } else if (await getUserRole() == UserRole.driver) {
      return driverScreens;
    } else {
      return screens;
    }
  }
}
