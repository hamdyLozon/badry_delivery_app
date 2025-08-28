import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/icon_loader.dart';
import 'package:badry_flutter_app/core/helper/location_service.dart';
import 'package:badry_flutter_app/core/helper/marker_builder.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/shared/logic/activation_user_cubit.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_cubit.dart';
import 'package:badry_flutter_app/features/admin_map/ui/screen/admin_map_screen.dart';
import 'package:badry_flutter_app/features/admin_view_users/logic/admin_view_users_cubit.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/screen/admin_view_users_screen.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:badry_flutter_app/features/auth/logic/sign_in_cubit.dart';
import 'package:badry_flutter_app/features/auth/logic/verification_code_cubit.dart';
import 'package:badry_flutter_app/features/auth/ui/screen/auth_screen.dart';
import 'package:badry_flutter_app/features/auth/ui/screen/sign_in_tab_bar_Screen.dart';
import 'package:badry_flutter_app/features/auth/ui/screen/verify_otp_screen.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/booking/ui/screen/booking_screen.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_cubit.dart';
import 'package:badry_flutter_app/features/driver_details/ui/screen/driver_details_screen.dart';
import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/home/ui/screen/home_screen.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_cubit.dart';
import 'package:badry_flutter_app/features/identification_papers/ui/screen/identification_papers_screen.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/location_map/ui/screen/location_map_screen.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/ui/screen/my_journey_screen.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/screen/names_of_closest_trainers_screen.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/ui/screen/notifications_screen.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_cubit.dart';
import 'package:badry_flutter_app/features/other_trainer_date/ui/screen/other_trainer_data_screen.dart';
import 'package:badry_flutter_app/features/payment_gateway/ui/screen/payment_gateway_screen.dart';
import 'package:badry_flutter_app/features/privacy_policy/ui/screen/privacy_policy_screen.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/ui/screen/profile_screen.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_cubit.dart';
import 'package:badry_flutter_app/features/trainer_schedules/ui/screen/trainer_schedules_screen.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/ui/screen/trainer_selection_schedule_screen.dart';
import 'package:badry_flutter_app/features/trip_tracking/logic/trip_tracking_cubit.dart';
import 'package:badry_flutter_app/features/trip_tracking/ui/screen/trip_tracking_screen.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    //this arguments to be passed in any screen like this ( arguments as ClassName )
    final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.authScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(providers: [
            BlocProvider(
              create: (context) => getIt<RegisterCubit>(),
            ),
            BlocProvider(
              create: (context) => getIt<SignInCubit>(),
            ),
          ], child: AuthScreen()),
        );
      case Routes.signInScreen:
        if (arguments is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (context) => getIt<SignInCubit>(),
              child: SignInTabBarScreen(
                roles: arguments[ConstantString.rolesNumber],
              ),
            ),
          );
        }

      case Routes.verifyOtp:
        if (arguments is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (context) => getIt<VerificationCodeCubit>(),
              child: VerifyOtpScreen(
                userId: arguments[ConstantString.userId]!,
                screenType: arguments[ConstantString.screenType]!,
              ),
            ),
          );
        }
      case Routes.homeScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) => getIt<HomeCubit>(),
              child: HomeScreen(
                isFromNotification: false,
              )),
        );
      case Routes.namesOfClosestCoachesScreen:
        if (arguments is Map<String, NearestTrainersResponse>) {
          return MaterialPageRoute(
            builder: (_) => NamesOfClosestTrainersScreen(
              nearestTrainersResponse:
                  arguments[ConstantString.nearestTrainers]!,
            ),
          );
        }

      case Routes.bookingScreen:
        if (arguments is Map<String, int>) {
          return MaterialPageRoute(
            builder: (_) => MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => getIt<TrainerCubit>()
                    ..emitTrainerDataStates(
                        arguments[ConstantString.nearestTrainers]!),
                ),
                BlocProvider(
                  create: (context) => getIt<ActivationUserCubit>(),
                ),
              ],
              child: BookingScreen(),
            ),
          );
        }
      case Routes.driverDetailsScreen:
        if (arguments is Map<String, int>) {
          return MaterialPageRoute(
            builder: (_) => MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => getIt<DriverDetailsCubit>()
                    ..emitDriverDataStates(
                        arguments[ConstantString.nearestTrainers]!),
                ),
                BlocProvider(
                  create: (context) => getIt<ActivationUserCubit>(),
                ),
              ],
              child: DriverDetailsScreen(),
            ),
          );
        }
      case Routes.profileScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) => getIt<ProfileCubit>()..emitUserDataStates(),
              child: ProfileScreen()),
        );
      case Routes.myJourneyScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) =>
                  getIt<ReservationCubit>()..emitAllReservationsStates(),
              child: MyJourneyScreen()),
        );
      case Routes.notificationsScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) =>
                  getIt<NotificationCubit>()..emitNotificationsStates(),
              child: NotificationsScreen()),
        );
      case Routes.paymentGatewayScreen:
        return MaterialPageRoute(
          builder: (_) => PaymentGatewayScreen(),
        );
      case Routes.identificationPapersScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) => getIt<IdentificationPapersCubit>(),
              child: IdentificationPapersScreen()),
        );
      case Routes.otherTrainerDataScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) => getIt<OtherTrainerDataCubit>(),
              child: OtherTrainerDataScreen()),
        );
      case Routes.trainerSelectionScheduleScreen:
        if (arguments is Map<String, TrainerScheduleReponse?>) {
          return MaterialPageRoute(
            builder: (_) => BlocProvider(
                create: (context) =>
                    getIt<TrainerSelectionScheduleCubit>()..emitAllDaysStates(),
                child: TrainerSelectionScheduleScreen(
                  trainerScheduleReponse:
                      arguments[ConstantString.trainerSchedule],
                )),
          );
        }

      case Routes.trainerSchedulesScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) => getIt<TrainerSchedulesCubit>()
                ..emitGetTrainerScheduleStates(),
              child: TrainerSchedulesScreen()),
        );
      case Routes.privacyPolicyScreen:
        return MaterialPageRoute(
          builder: (context) => const PrivacyPolicyScreen(),
        );
      case Routes.adminViewUsersScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) => getIt<AdminViewUsersCubit>()
                ..emitAdminViewTrainersStates()
                ..emitAdminViewDriversStates(),
              child: AdminViewUsersScreen()),
        );
      case Routes.driverClientMapScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) =>
                  TripTrackingCubit(isTestMode: true)..initializeMap(),
              child: TripTrackingScreen()),
        );

      case Routes.mapScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
              create: (context) =>
                  getIt<LocationMapCubit>()..checkInitialStatus(),
              child: LocationMapScreen()),
        );
      case Routes.adminMapScreen:
        if (arguments is Map<String, UserData>) {
          return MaterialPageRoute(
            builder: (context) {
              final markerBuilder = MarkerBuilder(
                iconLoader: getIt<IconLoader>(),
                // onMarkerTap: (key) {
                //   final id = int.tryParse(key.split('_').last);
                //   if (id == null) return;

                //   if (key.startsWith('trainer_')) {
                //     context.pushNamed(Routes.bookingScreen, arguments: {
                //       ConstantString.nearestTrainers: id,
                //     });
                //   } else if (key.startsWith('driver_')) {
                //     context.pushNamed(Routes.driverDetailsScreen, arguments: {
                //       ConstantString.nearestTrainers: id,
                //     });
                //   }
                // },
              );

              // Create context-safe LocationService
              final locationService = LocationService(
                locationsRef: FirebaseDatabase.instance.ref('locations'),
                markerBuilder: markerBuilder,
              );

              final cubit = AdminMapCubit(locationService, getIt(), getIt());

              cubit.loadMap(arguments[ConstantString.trainerOrDriverData]!);
              return BlocProvider(
                  create: (context) => cubit,
                  child: AdminMapScreen(
                    userData: arguments[ConstantString.trainerOrDriverData]!,
                  ));
            },
          );
        }

      default:
        return null;
    }
    return null;
  }
}
