class ShiftModel {
  final String id;
  final String userId;
  final DateTime startTime;
  final DateTime? endTime;
  final int totalRevenue;

  ShiftModel({
    required this.id,
    required this.userId,
    required this.startTime,
    this.endTime,
    this.totalRevenue = 0,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'startTime': startTime.toIso8601String(),
    'endTime': endTime?.toIso8601String(),
    'totalRevenue': totalRevenue,
  };

  factory ShiftModel.fromJson(Map<String, dynamic> json) => ShiftModel(
    id: json['id'],
    userId: json['userId'],
    startTime: DateTime.parse(json['startTime']),
    endTime: json['endTime'] != null ? DateTime.parse(json['endTime']) : null,
    totalRevenue: json['totalRevenue'] ?? 0,
  );
}
