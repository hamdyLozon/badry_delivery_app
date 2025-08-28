import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_constants.dart';
import 'package:badry_flutter_app/core/shared/data/model/geocoding_response.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_reservation_response.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_statment_account_response.dart';
import 'package:badry_flutter_app/features/admin_view_users/data/model/trainer_for_admin_response.dart';
import 'package:badry_flutter_app/features/admin_view_users_reservations/data/model/admin_trainer_reservations_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/register_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/role_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/sign_in_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/verification_code_body_request.dart';
import 'package:badry_flutter_app/features/booking/data/model/day_and_time_request.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/client_request_order_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_drivers_body_request.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/place_autocomplete_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/place_details_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/location_map/data/model/save_location_body_request.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_body_request.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_trainer_client_response.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';
import 'package:badry_flutter_app/features/profile/data/model/rating_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/directions_response.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/trainer_finish_reservation_body_request.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_selection_schedule/data/model/trainer_schedule_body_request.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.register)
  Future<AuthResponse> register(
      @Body() RegisterBodyRequest registerBodyRequest);

  @POST(ApiConstants.login)
  Future<AuthResponse> signIn(@Body() SignInBodyRequest signInBodyRequest);

  @POST(ApiConstants.setRole)
  Future<BaseResponse> setRole(@Body() RoleBodyRequest roleBodyRequest);

  @POST('${ApiConstants.verificationCode}/{userId}')
  Future<AuthResponse> sendVerificationCode(
      @Body() VerificationCodeBodyRequest verificationCodeBodyRequest,
      @Path("userId") int userId);

  @POST('${ApiConstants.saveLocation}/{userId}')
  Future<NearestTrainersResponse> saveocation(
      @Body() SaveLocationBodyRequest saveLocationBodyRequest,
      @Path("userId") int userId);

  @GET('${ApiConstants.trainer}/{userId}')
  Future<AuthResponse> getTrainerData(@Path("userId") int userId);

  @GET('${ApiConstants.deriver}/{userId}')
  Future<AuthResponse> getDriverData(@Path("userId") int userId);

  @GET(ApiConstants.allDays)
  Future<DaysAndTimeResponse> getAllDayes();

  @GET(ApiConstants.allTime)
  Future<DaysAndTimeResponse> getAllTime();

  @POST(ApiConstants.bookingClientTrainer)
  Future<BaseResponse> bookingClientTrainer(
      @Body() DayAndTimeRequest dayAndTimeRequest);

  @GET('${ApiConstants.userId}/{userId}')
  Future<AuthResponse> getUserData(@Path("userId") int userId);

  @GET('${ApiConstants.allReservation}/{userId}')
  Future<ReservationsResponse> getallReservations(@Path("userId") int userId);

  @GET('${ApiConstants.viewAllNotification}/{userId}')
  Future<NotificationsResponse> getAllNotifications(@Path("userId") int userId);

  @POST('${ApiConstants.reviewTrainerClient}/{reservationId}')
  Future<ReviewTrainerClientResponse> reviewTrainerClient(
      @Path("reservationId") int reservationId,
      @Body() ReviewBodyRequest reviewTrainerClientBodyRequest);

  @POST('${ApiConstants.cancellBookingTrainerClient}/{reservationId}')
  Future<ReservationResponse> cancelReservation(
      @Path("reservationId") int reservationId);

  @POST('${ApiConstants.editUserId}/{userId}')
  Future<AuthResponse> editUserData(
      @Path("userId") int userId, @Body() FormData formData);

  @POST('${ApiConstants.adddailyschedualed}/{userId}')
  Future<BaseResponse> saveTrainerSchedule(@Path("userId") int userId,
      @Body() TrainerScheduleBodyRequest trainerScheduleBodyRequest);

  @GET('${ApiConstants.trainersheduals}/{userId}')
  Future<TrainerScheduleReponse> getTrainerSchedule(@Path("userId") int userId);

  @POST('${ApiConstants.trainershedualsdelete}/{scheduleId}')
  Future<BaseResponse> deleteTrainerSchedule(
      @Path("scheduleId") int scheduleId);

  @GET('${ApiConstants.allReviews}/{userId}')
  Future<RatingResponse> getTrainerRating(@Path("userId") int userId);

  @GET('${ApiConstants.allReservationTrainer}/{userId}')
  Future<ReservationsResponse> getAllReservationTrainer(
      @Path("userId") int userId);

  @POST(
      '${ApiConstants.acceptBookingTrainerClient}/{bookingId}/{notificationId}')
  Future<BaseResponse> acceptBookingTrainerClient(
      @Path("bookingId") int bookingId,
      @Path("notificationId") String notificationId);

  @POST(
      '${ApiConstants.unacceptBookingTrainerClient}/{bookingId}/{notificationId}')
  Future<BaseResponse> unacceptBookingTrainerClient(
      @Path("bookingId") int userId,
      @Path("notificationId") String notificationId);

  @POST('${ApiConstants.finishedBookingTrainerClient}/{bookingId}')
  Future<BaseResponse> finishedBookingTrainerClient(
      @Path("bookingId") int userId,
      @Body()
      TrainerFinishReservationBodyRequest trainerFinishReservationBodyRequest);

  @GET('${ApiConstants.allTrainersAdmin}/{userId}')
  Future<TrainerForAdminResponse> getAllTrainersToAdmin(
      @Path("userId") int userId);

  @GET(ApiConstants.allDriversAdmin)
  Future<TrainerForAdminResponse> getAllDriversToAdmin();

  @GET(ApiConstants.allReservationDriverAdmin)
  Future<AdminTrainerReservationsResponse> getallDriverReservationToAdmin();

  @GET('${ApiConstants.activationUser}/{userId}/{roleId}')
  Future<BaseResponse> postActivationUserFromAdmin(
      @Path("userId") int userId, @Path("roleId") int roleId);

  @GET(ApiConstants.statmentTrainersAdmin)
  Future<TrainerReservationResponse> getTrainerReservationToAdmin();

  @GET('${ApiConstants.statmentTrainerIdAdmin}/{userId}')
  Future<TrainerStatmentAccountResponse> getAccountStatmentTrainerToAdmin(
      @Path("userId") int userId);

  @GET(ApiConstants.statmentDriversAdmin)
  Future<TrainerReservationResponse> getExpiredDriverReservationToAdmin();

  @GET('${ApiConstants.statmentDriverIdAdmin}/{userId}')
  Future<TrainerStatmentAccountResponse> getAccountStatmentDriverToAdmin(
      @Path("userId") int userId);

  @GET(ApiConstants.allReservationAdmin)
  Future<AdminTrainerReservationsResponse> getAllTrainerReservationToAdmin();

  @POST('${ApiConstants.requestOrder}/{userId}')
  Future<NearestDriverResponse> requestOrderFromDriverClient(
      @Path("userId") int userId,
      @Body() NearestDriversBodyRequest nearestDriversBodyRequest);

  @GET('${ApiConstants.intripeUser}/{userId}')
  Future<TripStatusResponse> checkTripStatus(
    @Path("userId") int userId,
  );

  @POST('${ApiConstants.acceptRequestOrder}/{requestId}/{trainerId}')
  Future<ClientRequestOrderResponse> acceptRequestOrderFromDriver(
    @Path("requestId") int requestId,
    @Path("trainerId") int trainerId,
  );

  @POST('${ApiConstants.unacceptRequestOrder}/{requestId}')
  Future<BaseResponse> unacceptRequestOrderFromDriver(
    @Path("requestId") int requestId,
  );

  @POST('${ApiConstants.startRequestOrder}/{requestId}')
  Future<BaseResponse> startRequestOrder(
    @Path("requestId") int requestId,
  );

  @POST('${ApiConstants.cancelledRequestOrder}/{requestId}')
  Future<BaseResponse> cancelledRequestOrder(
    @Path("requestId") int requestId,
  );

  @POST('${ApiConstants.endRequestOrder}/{requestId}')
  Future<BaseResponse> endRequestOrder(
      @Path("requestId") int requestId,
      @Body()
      TrainerFinishReservationBodyRequest trainerFinishReservationBodyRequest);

  @GET('${ApiConstants.allReservationDriverClient}/{userId}')
  Future<ReservationsResponse> getAllReservationDriverClient(
    @Path("userId") int requestId,
  );

  @GET('${ApiConstants.allReservationDriver}/{userId}')
  Future<ReservationsResponse> getAllReservationDriver(
    @Path("userId") int requestId,
  );

  @GET('${ApiConstants.allReviewsDrivers}/{userId}')
  Future<RatingResponse> getAllReviewsDrivers(
    @Path("userId") int requestId,
  );

  @POST('${ApiConstants.reviewDriverClient}/{reservationId}')
  Future<ReviewTrainerClientResponse> reviewDriverClient(
      @Path("reservationId") int reservationId,
      @Body() ReviewBodyRequest reviewBodyRequest);

  @POST('${ApiConstants.sendRequestOrder}/{idrequest}/{clientId}/{trainerId}')
  Future<ClientRequestOrderResponse> sendRequestOrderFromDriverClient(
      @Path("idrequest") int idRequest,
      @Path("clientId") int clientId,
      @Path("trainerId") int trainerId);

  @GET('${ApiConstants.apiPlacesUrl}${ApiConstants.autocomplete}')
  Future<PlaceAutocompleteResponse> searchPlaces(
    @Query("input") String input,
    @Query("key") String apiKey,
    @Query("language") String language,
    @Query("components") String components,
  );

  @GET('${ApiConstants.apiPlacesUrl}${ApiConstants.placeDetails}')
  Future<PlaceDetailsResponse> getPlaceDetails(
    @Query("place_id") String placeId,
    @Query("key") String apiKey,
    @Query("language") String language,
  );

  @GET('${ApiConstants.apiPlacesUrl}${ApiConstants.directions}')
  Future<DirectionsResponse> getDirections({
    @Query("origin") required String origin,
    @Query("destination") required String destination,
    @Query("key") required String apiKey,
  });

  @GET('${ApiConstants.apiPlacesUrl}${ApiConstants.geocode}')
  Future<GeocodingResponse> getAddressFromLatLng(
    @Query("latlng")  String latlng,
    @Query("key")  String apiKey,
    @Query("language")  String language,
  );

  @POST(ApiConstants.logout)
  Future<BaseResponse> logout();
}
