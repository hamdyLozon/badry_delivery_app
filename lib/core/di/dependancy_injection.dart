import 'package:badry_flutter_app/core/helper/connectivity_service.dart';
import 'package:badry_flutter_app/core/helper/firebase_real_time_helper.dart';
import 'package:badry_flutter_app/core/helper/geolocation_service.dart';
import 'package:badry_flutter_app/core/helper/icon_loader.dart';
import 'package:badry_flutter_app/core/helper/location_service.dart';
import 'package:badry_flutter_app/core/helper/marker_builder.dart';
import 'package:badry_flutter_app/core/networking/api_service.dart';
import 'package:badry_flutter_app/core/networking/dio_factory.dart';
import 'package:badry_flutter_app/core/shared/data/repo/activation_user_repo.dart';
import 'package:badry_flutter_app/core/shared/data/repo/address_name_repo.dart';
import 'package:badry_flutter_app/core/shared/logic/activation_user_cubit.dart';
import 'package:badry_flutter_app/features/account_statement/data/repo/admin_trainer_reservation_repo.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_cubit.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_cubit.dart';
import 'package:badry_flutter_app/features/admin_view_users/data/repo/admin_view_users_repo.dart';
import 'package:badry_flutter_app/features/admin_view_users/logic/admin_view_users_cubit.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/data/repo/admin_view_users_reservations_repo.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/logic/admin_view_users_reservations_cubit.dart';
import 'package:badry_flutter_app/features/auth/data/repo/auth_repo.dart';
import 'package:badry_flutter_app/features/auth/logic/register_cubit.dart';
import 'package:badry_flutter_app/features/auth/logic/sign_in_cubit.dart';
import 'package:badry_flutter_app/features/auth/logic/verification_code_cubit.dart';
import 'package:badry_flutter_app/features/booking/data/repo/trainer_repo.dart';
import 'package:badry_flutter_app/features/booking/logic/trainer_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/data/repo/driver_client_reservations_repo.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/logic/driver_client_reservation_cubit.dart';
import 'package:badry_flutter_app/features/driver_details/data/driver_details_repo.dart';
import 'package:badry_flutter_app/features/driver_details/logic/driver_details_cubit.dart';
import 'package:badry_flutter_app/features/driver_map/data/repo/trip_repository.dart';
import 'package:badry_flutter_app/features/driver_map/logic/trip_cubit.dart';
import 'package:badry_flutter_app/features/driver_reservation/data/repo/driver_reservation_repo.dart';
import 'package:badry_flutter_app/features/driver_reservation/logic/driver_reservation_cubit.dart';
import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/identification_papers/data/identification_papers_repo.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_cubit.dart';
import 'package:badry_flutter_app/features/location_map/data/repo/location_repo.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/data/repo/reservations_repo.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/notifications/data/repo/notification_repo.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/other_trainer_date/data/other_trainer_data_repo.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_cubit.dart';
import 'package:badry_flutter_app/features/profile/data/repo/profile_repo.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/client_driver_location_repo.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/directions_repository.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/location_repository.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/places_repository.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/repo/trainer_reservation_repo.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/repo/trainer_schedules_repo.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_cubit.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/data/repo/trainer_selection_schedule_repo.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/logic/trainer_selection_schedule_cubit.dart';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Dio & ApiService
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(
      () => ApiService(dio, baseUrl: dotenv.env['BASE_URL']!));

  //connectivity_plus 
  getIt.registerLazySingleton(() => ConnectivityService());

  // Auth
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepo(getIt()));
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(getIt()));
  getIt.registerFactory<SignInCubit>(() => SignInCubit(getIt()));
  getIt.registerFactory<VerificationCodeCubit>(
      () => VerificationCodeCubit(getIt()));

  // Firebase Real Time
  getIt.registerLazySingleton<FirebaseRealTimeHelper>(() => FirebaseRealTimeHelper());

  // Home
  getIt.registerFactory<HomeCubit>(() => HomeCubit());

  // Address Name Repo
  getIt.registerLazySingleton<AddressNameRepo>(() => AddressNameRepo(getIt()));

  //Location
  getIt.registerLazySingleton<LocationRepo>(() => LocationRepo(getIt()));
  getIt.registerFactory<LocationMapCubit>(() => LocationMapCubit(getIt(),getIt()));

  // profile
  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(getIt()));
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt()));

  // Trainer data from trainee
  getIt.registerLazySingleton<TrainerRepo>(() => TrainerRepo(getIt()));
  getIt.registerFactory<TrainerCubit>(() => TrainerCubit(getIt()));

  // client reservations
  getIt
      .registerLazySingleton<ReservationsRepo>(() => ReservationsRepo(getIt()));
  getIt.registerFactory<ReservationCubit>(() => ReservationCubit(getIt()));

  // Notificationa
  getIt
      .registerLazySingleton<NotificationRepo>(() => NotificationRepo(getIt()));
  getIt.registerFactory<NotificationCubit>(() => NotificationCubit(getIt()));

  //  Identification Papers
  getIt.registerLazySingleton<IdentificationPapersRepo>(
      () => IdentificationPapersRepo(getIt()));
  getIt.registerFactory<IdentificationPapersCubit>(
      () => IdentificationPapersCubit(getIt()));

  //  Other Trainer Data
  getIt.registerLazySingleton<OtherTrainerDataRepo>(
      () => OtherTrainerDataRepo(getIt()));
  getIt.registerFactory<OtherTrainerDataCubit>(
      () => OtherTrainerDataCubit(getIt()));

  //  driver data
  getIt.registerLazySingleton<DriverDetailsRepo>(
      () => DriverDetailsRepo(getIt()));
  getIt.registerFactory<DriverDetailsCubit>(() => DriverDetailsCubit(getIt()));

  //  Trainer Selection Schedule
  getIt.registerLazySingleton<TrainerSelectionScheduleRepo>(
      () => TrainerSelectionScheduleRepo(getIt()));
  getIt.registerFactory<TrainerSelectionScheduleCubit>(
      () => TrainerSelectionScheduleCubit(getIt()));

  //  Trainer Own Schedule
  getIt.registerLazySingleton<TrainerSchedulesRepo>(
      () => TrainerSchedulesRepo(getIt()));
  getIt.registerFactory<TrainerSchedulesCubit>(
      () => TrainerSchedulesCubit(getIt()));

  //  Trainer Reservation
  getIt.registerLazySingleton<TrainerReservationRepo>(
      () => TrainerReservationRepo(getIt()));
  getIt.registerFactory<TrainerReservationCubit>(
      () => TrainerReservationCubit(getIt()));

  //  Admin View Users
  getIt.registerLazySingleton<AdminViewUsersRepo>(
      () => AdminViewUsersRepo(getIt()));
  getIt
      .registerFactory<AdminViewUsersCubit>(() => AdminViewUsersCubit(getIt()));

  //  Account Statement
  getIt.registerLazySingleton<AccountStatementRepo>(
      () => AccountStatementRepo(getIt()));
  getIt.registerFactory<AccountStatementCubit>(
      () => AccountStatementCubit(getIt()));

  //  Admin View Users Reservations
  getIt.registerLazySingleton<AdminViewUsersReservationsRepo>(
      () => AdminViewUsersReservationsRepo(getIt()));
  getIt.registerFactory<AdminViewUsersReservationsCubit>(
      () => AdminViewUsersReservationsCubit(getIt()));

  //  Activation User
  getIt.registerLazySingleton<ActivationUserRepo>(
      () => ActivationUserRepo(getIt()));
  getIt
      .registerFactory<ActivationUserCubit>(() => ActivationUserCubit(getIt(), getIt()));

  // Driver Client Map
  getIt.registerLazySingleton<LocationRepository>(() => LocationRepository());
  getIt.registerLazySingleton<PlacesRepository>(
    () => PlacesRepository(getIt()),
  );
  getIt.registerLazySingleton<DirectionsRepository>(
    () => DirectionsRepository(getIt()),
  );
  getIt.registerLazySingleton<ClientDriverLocationRepo>(
    () => ClientDriverLocationRepo(getIt()),
  );
  getIt.registerFactory<MapCubit>(
      () => MapCubit(getIt(), getIt(), getIt(), getIt(),getIt()));

  //Driver
  getIt.registerLazySingleton<TripRepository>(() => TripRepository(getIt()));
  getIt.registerFactory<TripCubit>(() => TripCubit(getIt(),getIt()));

  //driver reservation
  getIt.registerLazySingleton<DriverReservationRepo>(
      () => DriverReservationRepo(getIt()));
  getIt.registerFactory<DriverReservationCubit>(
      () => DriverReservationCubit(getIt()));

      //driver client reservation
  getIt.registerLazySingleton<DriverClientReservationsRepo>(
      () => DriverClientReservationsRepo(getIt()));
  getIt.registerFactory<DriverClientReservationCubit>(
      () => DriverClientReservationCubit(getIt()));


  // Register IconLoader (no context needed)
  getIt.registerLazySingleton<IconLoader>(() => IconLoader());

  // Register GeolocationService
  getIt.registerLazySingleton<GeolocationService>(() => GeolocationService());

  // Register LocationService WITHOUT MarkerBuilder, because it needs context-dependent callback
  // Instead, we'll provide MarkerBuilder in UI code
  getIt.registerFactory<LocationService>(() {
    final locationsRef = FirebaseDatabase.instance.ref('locations');
    // Create LocationService with dummy MarkerBuilder or inject MarkerBuilder later
    return LocationService(
      locationsRef: locationsRef,
      markerBuilder: MarkerBuilder(
        iconLoader: getIt(),
        //onMarkerTap: (_) {}, // noop, real one injected in widget
      ),
    );
  });

  //AdminMapCubit
  getIt.registerFactory<AdminMapCubit>(() => AdminMapCubit(getIt(),getIt(),getIt()));
}
