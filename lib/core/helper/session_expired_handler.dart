
class SessionExpiredHandler {
  static void Function()? onSessionExpiredCallback;

  static void onSessionExpired() {
    if (onSessionExpiredCallback != null) {
      onSessionExpiredCallback!();
    }
  }
}
