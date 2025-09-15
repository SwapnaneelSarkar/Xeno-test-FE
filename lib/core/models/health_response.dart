class HealthResponse {
  final double uptime;
  final String message;
  final String timestamp;
  final Map<String, dynamic> checks;
  
  HealthResponse({
    required this.uptime,
    required this.message,
    required this.timestamp,
    required this.checks,
  });
  
  factory HealthResponse.fromJson(Map<String, dynamic> json) {
    return HealthResponse(
      uptime: json['uptime']?.toDouble() ?? 0.0,
      message: json['message'] ?? '',
      timestamp: json['timestamp'] ?? '',
      checks: json['checks'] ?? {},
    );
  }
}
