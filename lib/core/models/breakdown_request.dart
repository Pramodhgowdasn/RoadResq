class BreakdownRequest {
  final String id;
  final String category;
  final String description;
  final String userId;
  final String status;
  final DateTime timestamp;

  BreakdownRequest({
    required this.id,
    required this.category,
    required this.description,
    required this.userId,
    required this.status,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'description': description,
      'userId': userId,
      'status': status,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory BreakdownRequest.fromMap(Map<String, dynamic> map) {
    return BreakdownRequest(
      id: map['id'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      userId: map['userId'] ?? '',
      status: map['status'] ?? 'Pending',
      timestamp: DateTime.parse(map['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }
}
