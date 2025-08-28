import 'dart:async';
import 'dart:math';
import 'package:google_maps_flutter/google_maps_flutter.dart'; // Assuming LatLng is needed

class MockLocationService {
  final _locationController = StreamController<LatLng>.broadcast();
  Timer? _timer;
  LatLng _currentLocation = const LatLng(34.0522, -118.2437); // Start in LA
  final _random = Random();
  bool _isSimulating = false;

  Stream<LatLng> get locationStream => _locationController.stream;

  void startSimulation() {
    if (_isSimulating) return; // Prevent multiple timers
    _isSimulating = true;
    print('Starting driver location simulation...');

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      // Simulate movement (e.g., move slightly northeast with some randomness)
      double latChange = (0.0001 + _random.nextDouble() * 0.0002) * (_random.nextBool() ? 1 : 0.8); // Bias movement slightly
      double lngChange = (0.0001 + _random.nextDouble() * 0.0002) * (_random.nextBool() ? 1 : 0.8);

      _currentLocation = LatLng(
        _currentLocation.latitude + latChange,
        _currentLocation.longitude + lngChange,
      );

      // Emit the new location
      _locationController.add(_currentLocation);
      // print(\'Simulated Location: ${_currentLocation.latitude}, ${_currentLocation.longitude}\');
    });
  }

  void stopSimulation() {
    _timer?.cancel();
    _isSimulating = false;
    print('Stopped driver location simulation.');
  }

  // Close the stream controller when the service is disposed
  void dispose() {
    _timer?.cancel();
    _locationController.close();
    print('MockLocationService disposed.');
  }
}

