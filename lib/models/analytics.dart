class Analytics {
  final int sessionCount;
  final String functionUsed;

  Analytics({required this.sessionCount, required this.functionUsed});

  factory Analytics.fromMap(Map<String, dynamic> map) {
    return Analytics(
      sessionCount: map['session_count'],
      functionUsed: map['function_used'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'session_count': sessionCount,
      'function_used': functionUsed,
    };
  }
}
