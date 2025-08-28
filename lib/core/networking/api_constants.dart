import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String? apiBaseUrl = dotenv.env['BASE_URL'];
  static const String apiPlacesUrl = "https://maps.googleapis.com/";

  static const String register = "api/register";
  static const String login = "api/login";
  static const String setRole = "api/set-role";
  static const String logout = "api/logout";
  static const String saveLocation = "api/save_location";
  static const String verificationCode = "api/verification-code";
  static const String trainer = "api/trainer";
  static const String deriver = "api/deriver";
  static const String userId = "api/user_id";
  static const String editUserId = "api/edit_user_id";
  static const String allDays = "api/all_days";
  static const String allTime = "api/all_time";
  static const String bookingClientTrainer = "api/booking_client_trainer";
  static const String allReservation = "api/all_reservation";
  static const String viewAllNotification = "api/view_all_notification";
  static const String cancellBookingTrainerClient =
      "api/cancell_booking_trainer_client";
  static const String reviewTrainerClient = "api/review_trainer_client";
  static const String adddailyschedualed = "api/adddailyschedualed";
  static const String trainersheduals = "api/trainersheduals";
  static const String trainershedualsdelete = "api/trainershedualsdelete";
  static const String allReviews = "api/all_reviews";
  static const String allReservationTrainer = "api/all_reservation_trainer";
  static const String acceptBookingTrainerClient =
      "api/accept_booking_trainer_client";
  static const String unacceptBookingTrainerClient =
      "api/unaccept_booking_trainer_client";
  static const String finishedBookingTrainerClient =
      "api/finished_booking_trainer_client";
  static const String allTrainersAdmin = "api/all_trainers_admin";
  static const String allDriversAdmin = "api/all_drivers_admin";
  static const String allReservationDriverAdmin =
      "api/all_reservation_driver_admin";
  static const String activationUser = "api/activation_user";
  static const String statmentTrainersAdmin = "api/statment_trainers_admin";
  static const String statmentTrainerIdAdmin = "api/statment_trainer_id_admin";
  static const String statmentDriversAdmin = "api/statment_drivers_admin";
  static const String statmentDriverIdAdmin = "api/statment_driver_id_admin";
  static const String allReservationAdmin = "api/all_reservation_admin";
  static const String requestOrder = "api/request_order";
  static const String sendRequestOrder = "api/send_request_order";
  static const String intripeUser = "api/intripe_user";
  static const String acceptRequestOrder = "api/accept_request_order";
  static const String unacceptRequestOrder = "api/unaccept_request_order";
  static const String startRequestOrder = "api/start_request_order";
  static const String cancelledRequestOrder = "api/cancelled_request_order";
  static const String endRequestOrder = "api/end_request_order";
  static const String allReservationDriverClient = "api/all_reservation_driver_client";
  static const String allReservationDriver = "api/all_reservation_driver";
  static const String allReviewsDrivers = "api/all_reviews_drivers";
  static const String reviewDriverClient = "api/review_driver_client";
  static const String autocomplete = "maps/api/place/autocomplete/json";
  static const String placeDetails = "maps/api/place/details/json";
  static const String directions = "maps/api/directions/json";
  static const String geocode = "maps/api/geocode/json";
}
