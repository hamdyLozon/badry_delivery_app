
class ReviewBodyRequest {
  final int clientId;
  final int targetId;
  final int starsNumber;
  final String note;
  final String targetKeyName;

  ReviewBodyRequest({
    required this.clientId,
    required this.targetId,
    required this.starsNumber,
    required this.note,
    required this.targetKeyName,
  });

  Map<String, dynamic> toJson() {
    return {
      'client_id': clientId,
      targetKeyName: targetId,
      'stars_no': starsNumber,
      'note': note,
    };
  }
}
