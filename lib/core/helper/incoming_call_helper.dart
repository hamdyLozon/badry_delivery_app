// import 'dart:collection';

// import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
// import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
// import 'package:badry_flutter_app/core/helper/toast_helper.dart';
// import 'package:badry_flutter_app/features/driver_map/data/repo/trip_repository.dart';
// import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
// import 'package:badry_flutter_app/features/home/ui/screen/home_screen.dart';
// import 'package:badry_flutter_app/features/notifications/data/repo/notification_repo.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_callkit_incoming/entities/android_params.dart';
// import 'package:flutter_callkit_incoming/entities/call_event.dart';
// import 'package:flutter_callkit_incoming/entities/call_kit_params.dart';
// import 'package:flutter_callkit_incoming/entities/ios_params.dart';
// import 'package:flutter_callkit_incoming/entities/notification_params.dart';
// import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';

// class IncomingCallHelper {
//   final NotificationRepo notificationRepo;
//   final TripRepository tripRepository;

//   IncomingCallHelper(
//     this.notificationRepo,
//     this.tripRepository,
//   );

//   final Queue<RemoteMessage> _callQueue = Queue();
//   bool _isCallShowing = false;

//   void handleIncomingCall(RemoteMessage message) {
//     _callQueue.add(message);
//     _tryShowNextCall();
//   }

//   void _tryShowNextCall() async {
//     if (_isCallShowing || _callQueue.isEmpty) return;

//     final message = _callQueue.first;

//     final pickupTimeStr = message.data['pickup_time'];
//     if (pickupTimeStr != null) {
//       final pickupTime = DateTime.tryParse(pickupTimeStr);
//       if (pickupTime != null &&
//           DateTime.now().difference(pickupTime).inMinutes >= 1) {
//         _callQueue.removeFirst();
//         _tryShowNextCall();
//         return;
//       }
//     }

//     _isCallShowing = true;
//     await showIncomingCall(message);

//     Future.delayed(const Duration(seconds: 30), () {
//       _isCallShowing = false;
//       _callQueue.removeFirst();
//       _tryShowNextCall();
//     });
//   }

//   static Future<void> showIncomingCall(RemoteMessage message) async {
//     int currentUuid = DateTime.now().millisecondsSinceEpoch.remainder(100000);
//     String? handle;

//     if (message.data['type'] != null) {
//       handle =
//           '🕒 ${message.data['pickup_time']} - 📍 ${message.data['client_address']}';
//     } else {
//       handle = '📍 From ${message.data['from']} - 📍To ${message.data['to']}';
//     }

//     CallKitParams params = CallKitParams(
//       id: currentUuid.toString(),
//       nameCaller: message.notification?.body,
//       appName: 'BadryApp',
//       type: 0,
//       duration: 30000,
//       handle: handle,
//       textAccept: 'قبول',
//       textDecline: 'رفض',
//       extra: {
//         'booking_id': message.data['booking_id'],
//         'notificationId': message.data['notificationId'],
//         'type': message.data['type'],
//         'request_id': message.data['request_id'],
//       },
//       missedCallNotification: NotificationParams(
//         showNotification: true,
//         isShowCallback: false,
//         subtitle: message.notification?.title,
//       ),
//       android: const AndroidParams(
//         isCustomNotification: true,
//         isShowLogo: false,
//         ringtonePath: 'system_ringtone_default',
//         backgroundColor: '#0955fa',
//         actionColor: '#4CAF50',
//         textColor: '#ffffff',
//         incomingCallNotificationChannelName: "Incoming Call",
//         missedCallNotificationChannelName: "Missed Call",
//         isShowCallID: false,
//       ),
//       ios: const IOSParams(
//         iconName: 'CallKitLogo',
//         handleType: 'generic',
//         supportsVideo: true,
//         maximumCallGroups: 2,
//         maximumCallsPerCallGroup: 1,
//         audioSessionMode: 'default',
//         audioSessionActive: true,
//         audioSessionPreferredSampleRate: 44100.0,
//         audioSessionPreferredIOBufferDuration: 0.005,
//         supportsDTMF: true,
//         supportsHolding: true,
//         supportsGrouping: false,
//         supportsUngrouping: false,
//         ringtonePath: 'system_ringtone_default',
//       ),
//     );

//     await FlutterCallkitIncoming.showCallkitIncoming(params);
//   }

//   void listCallKitEvents(GlobalKey<NavigatorState> navigatorKey) {
//     FlutterCallkitIncoming.onEvent.listen((event) async {
//       final extras = event?.body['extra'];
//       if (extras == null) return;

//       switch (event!.event) {
//         case Event.actionCallAccept:
//           await _handleAccept(extras, navigatorKey);
//           break;

//         case Event.actionCallDecline:
//           await _handleDecline(extras);
//           break;

//         default:
//           break;
//       }
//     });
//   }

//   Future<void> _handleAccept(
//       Map<String, dynamic> extras, GlobalKey<NavigatorState> navigatorKey) async {
//     final type = extras['type'];

//     if (type != null) {
//       await _handleTripRequest(extras, navigatorKey);
//     } else {
//       await _handleTrainerBooking(extras, navigatorKey);
//     }
//   }

//   Future<void> _handleTrainerBooking(
//       Map<String, dynamic> extras, GlobalKey<NavigatorState> navigatorKey) async {
//     final bookingId = extras['booking_id'];
//     final notificationId = extras['notificationId'];

//     final response = await notificationRepo.acceptBookingTrainerClient(
//       int.parse(bookingId),
//       notificationId,
//     );

//     _navigateWithResponse(
//       response,
//       navigatorKey,
//       indexFromNotification: 2,
//     );
//   }

//   Future<void> _handleTripRequest(
//       Map<String, dynamic> extras, GlobalKey<NavigatorState> navigatorKey) async {
//     final requestId = extras['request_id'];
//     final userData = await SharedPrefHelper.getUser();

//     final response =
//         await tripRepository.acceptTrip(requestId, userData!.user!.id);

//     _navigateWithResponse(
//       response,
//       navigatorKey,
//       indexFromNotification: 0,
//     );
//   }

//   Future<void> _handleDecline(Map<String, dynamic> extras) async {
//     final bookingId = extras['booking_id'];
//     final notificationId = extras['notificationId'];

//     final response = await notificationRepo.unacceptBookingTrainerClient(
//       int.parse(bookingId),
//       notificationId,
//     );

//     response.when(
//       success: (data) => ToastHelper.showSuccess(data.message!),
//       failure: (e) => ToastHelper.showError(e.getAllErrorMessages()),
//     );
//   }

//   void _navigateWithResponse(
//     var response,
//     GlobalKey<NavigatorState> navigatorKey, {
//     required int indexFromNotification,
//   }) {
//     response.when(
//       success: (data) {
//         ToastHelper.showSuccess(data.message!);
//         navigatorKey.currentState!.push(MaterialPageRoute(
//           builder: (_) => BlocProvider.value(
//             value: getIt<HomeCubit>(),
//             child: HomeScreen(
//               isFromNotification: true,
//               indexFromNotification: indexFromNotification,
//             ),
//           ),
//         ));
//       },
//       failure: (error) {
//         navigatorKey.currentState!.push(MaterialPageRoute(
//           builder: (_) => BlocProvider.value(
//             value: getIt<HomeCubit>(),
//             child: HomeScreen(
//               isFromNotification: true,
//               indexFromNotification: indexFromNotification,
//             ),
//           ),
//         ));
//         ToastHelper.showError(error.getAllErrorMessages());
//       },
//     );
//   }
// }
