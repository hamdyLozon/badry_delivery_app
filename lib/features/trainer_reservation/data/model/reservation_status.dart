enum ReservationStatus {
  all(-1),
  accept(1),
  expired(4);

  final int value;

  const ReservationStatus(this.value);

  static ReservationStatus fromInt(int role) {
    switch (role) {
      case -1:
        return ReservationStatus.all;
      case 1:
        return ReservationStatus.accept;
      case 4:
        return ReservationStatus.expired;
      default:
        throw Exception('Unknown role ID: $role');
    }
  }

  static int fromReservationStatus(ReservationStatus reservationStatus) {
    switch (reservationStatus) {
      case ReservationStatus.accept:
        return 1;
      case ReservationStatus.expired:
        return 4;
      default:
        throw Exception('Unknown role ID: $reservationStatus');
    }
  }
}
