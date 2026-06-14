import 'package:firebase_messaging/firebase_messaging.dart';

class MessagingService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<String?> requestPermission() async {
    NotificationSettings settings = await _messaging.requestPermission();
    return settings.authorizationStatus.name;
  }

  Future<String?> getToken() async {
    return await _messaging.getToken();
  }
}
