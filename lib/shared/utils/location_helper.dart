import 'package:location/location.dart';

class LocationHelper {
  static Future<LocationData?> getCurrentLocation() async {
    final location = Location();
    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return null;
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted && permissionGranted != PermissionStatus.grantedLimited) {
        return null;
      }
    }

    return await location.getLocation();
  }
}
