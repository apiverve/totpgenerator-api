/// Response models for the TOTP Generator API.

/// API Response wrapper.
class TotpgeneratorResponse {
  final String status;
  final dynamic error;
  final TotpgeneratorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TotpgeneratorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TotpgeneratorResponse.fromJson(Map<String, dynamic> json) => TotpgeneratorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TotpgeneratorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the TOTP Generator API.

class TotpgeneratorData {
  String? token;
  num? digits;
  num? period;
  num? timeRemaining;
  String? expiresAt;
  String? algorithm;

  TotpgeneratorData({
    this.token,
    this.digits,
    this.period,
    this.timeRemaining,
    this.expiresAt,
    this.algorithm,
  });

  factory TotpgeneratorData.fromJson(Map<String, dynamic> json) => TotpgeneratorData(
      token: json['token'],
      digits: json['digits'],
      period: json['period'],
      timeRemaining: json['timeRemaining'],
      expiresAt: json['expiresAt'],
      algorithm: json['algorithm'],
    );
}

class TotpgeneratorRequest {
  String secret;
  num? digits;
  num? period;

  TotpgeneratorRequest({
    required this.secret,
    this.digits,
    this.period,
  });

  Map<String, dynamic> toJson() => {
      'secret': secret,
      if (digits != null) 'digits': digits,
      if (period != null) 'period': period,
    };
}
