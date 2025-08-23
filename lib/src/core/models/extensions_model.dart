class Extensions {
  final String? code;
  final OriginalError? originalError;

  Extensions({
    this.code,
    this.originalError,
  });

  Extensions copyWith({
    String? code,
    OriginalError? originalError,
  }) =>
      Extensions(
        code: code ?? this.code,
        originalError: originalError ?? this.originalError,
      );

  factory Extensions.fromJson(Map<String, dynamic> json) => Extensions(
        code: json["code"],
        originalError: json["originalError"] == null ? null : OriginalError.fromJson(json["originalError"]),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "originalError": originalError?.toJson(),
      };
}

class OriginalError {
  final String? message;
  final int? statusCode;

  OriginalError({
    this.message,
    this.statusCode,
  });

  OriginalError copyWith({
    String? message,
    int? statusCode,
  }) =>
      OriginalError(
        message: message ?? this.message,
        statusCode: statusCode ?? this.statusCode,
      );

  factory OriginalError.fromJson(Map<String, dynamic> json) => OriginalError(
        message: json["message"],
        statusCode: json["statusCode"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "statusCode": statusCode,
      };
}
