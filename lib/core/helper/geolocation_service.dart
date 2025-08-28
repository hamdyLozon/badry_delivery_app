import 'package:geolocator/geolocator.dart';

class GeolocationService {

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('تم تعطيل خدمات الموقع.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('تم رفض أذونات الموقع');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'تم رفض أذونات الموقع بشكل دائم، ولا يمكننا طلب الأذونات.');
    }

    return await Geolocator.getCurrentPosition();
  }
}

