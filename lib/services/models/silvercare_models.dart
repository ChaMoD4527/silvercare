
// User Profile Model
class UserProfile {
  final String id;
  final String? fullName;
  final DateTime? dob;
  final String locale;
  final DateTime createdAt;

  UserProfile({
    required this.id,
    this.fullName,
    this.dob,
    this.locale = 'en',
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      fullName: json['full_name'] as String?,
      dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
      locale: json['locale'] as String? ?? 'en',
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'dob': dob?.toIso8601String().split('T')[0],
      'locale': locale,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

// Reminder Model
class Reminder {
  final String id;
  final String userId;
  final String type; // MEDICATION, APPOINTMENT, CUSTOM
  final String label;
  final String? dose;
  final String scheduleRrule;
  final String timezone;
  final DateTime? nextAt;
  final DateTime createdAt;
  final List<ReminderEvent>? events;

  Reminder({
    required this.id,
    required this.userId,
    required this.type,
    required this.label,
    this.dose,
    required this.scheduleRrule,
    this.timezone = 'UTC',
    this.nextAt,
    required this.createdAt,
    this.events,
  });

  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: json['type'] as String,
      label: json['label'] as String,
      dose: json['dose'] as String?,
      scheduleRrule: json['schedule_rrule'] as String,
      timezone: json['timezone'] as String? ?? 'UTC',
      nextAt: json['next_at'] != null ? DateTime.parse(json['next_at']) : null,
      createdAt: DateTime.parse(json['created_at']),
      events: json['reminder_events'] != null
          ? (json['reminder_events'] as List)
              .map((e) => ReminderEvent.fromJson(e))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type,
      'label': label,
      'dose': dose,
      'schedule_rrule': scheduleRrule,
      'timezone': timezone,
      'next_at': nextAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  bool get isOverdue {
    if (nextAt == null) return false;
    return DateTime.now().isAfter(nextAt!);
  }

  String get displayDose => dose ?? 'As prescribed';
}

// Reminder Event Model
class ReminderEvent {
  final String id;
  final String reminderId;
  final String status; // TAKEN, SKIPPED, MISSED
  final String? note;
  final DateTime occurredAt;

  ReminderEvent({
    required this.id,
    required this.reminderId,
    required this.status,
    this.note,
    required this.occurredAt,
  });

  factory ReminderEvent.fromJson(Map<String, dynamic> json) {
    return ReminderEvent(
      id: json['id'] as String,
      reminderId: json['reminder_id'] as String,
      status: json['status'] as String,
      note: json['note'] as String?,
      occurredAt: DateTime.parse(json['occurred_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reminder_id': reminderId,
      'status': status,
      'note': note,
      'occurred_at': occurredAt.toIso8601String(),
    };
  }

  bool get isTaken => status == 'TAKEN';
  bool get isMissed => status == 'MISSED';
  bool get isSkipped => status == 'SKIPPED';
}

// SOS Incident Model
class SOSIncident {
  final String id;
  final String userId;
  final double? lat;
  final double? lng;
  final String? message;
  final DateTime startedAt;
  final DateTime? resolvedAt;

  SOSIncident({
    required this.id,
    required this.userId,
    this.lat,
    this.lng,
    this.message,
    required this.startedAt,
    this.resolvedAt,
  });

  factory SOSIncident.fromJson(Map<String, dynamic> json) {
    return SOSIncident(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      lat: json['lat'] as double?,
      lng: json['lng'] as double?,
      message: json['message'] as String?,
      startedAt: DateTime.parse(json['started_at']),
      resolvedAt: json['resolved_at'] != null
          ? DateTime.parse(json['resolved_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'lat': lat,
      'lng': lng,
      'message': message,
      'started_at': startedAt.toIso8601String(),
      'resolved_at': resolvedAt?.toIso8601String(),
    };
  }

  bool get isResolved => resolvedAt != null;
  bool get hasLocation => lat != null && lng != null;
  String get displayMessage => message ?? 'Emergency assistance requested';
}

// Health Metric Model
class HealthMetric {
  final String id;
  final String userId;
  final String metricType;
  final double value;
  final DateTime metricDate;
  final String? source;
  final DateTime createdAt;

  HealthMetric({
    required this.id,
    required this.userId,
    required this.metricType,
    required this.value,
    required this.metricDate,
    this.source,
    required this.createdAt,
  });

  factory HealthMetric.fromJson(Map<String, dynamic> json) {
    return HealthMetric(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      metricType: json['metric_type'] as String,
      value: (json['value'] as num).toDouble(),
      metricDate: DateTime.parse(json['metric_date']),
      source: json['source'] as String?,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'metric_type': metricType,
      'value': value,
      'metric_date': metricDate.toIso8601String().split('T')[0],
      'source': source,
      'created_at': createdAt.toIso8601String(),
    };
  }

  String get displayValue {
    switch (metricType.toLowerCase()) {
      case 'blood_pressure_systolic':
      case 'blood_pressure_diastolic':
        return '${value.toInt()} mmHg';
      case 'heart_rate':
        return '${value.toInt()} bpm';
      case 'weight':
        return '${value.toStringAsFixed(1)} kg';
      case 'temperature':
        return '${value.toStringAsFixed(1)}°C';
      case 'blood_glucose':
        return '${value.toInt()} mg/dL';
      default:
        return value.toString();
    }
  }
}

// Caregiver Model
class Caregiver {
  final String id;
  final String ownerId;
  final String name;
  final String? email;
  final String? phone;
  final String? relation;
  final DateTime createdAt;

  Caregiver({
    required this.id,
    required this.ownerId,
    required this.name,
    this.email,
    this.phone,
    this.relation,
    required this.createdAt,
  });

  factory Caregiver.fromJson(Map<String, dynamic> json) {
    return Caregiver(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      relation: json['relation'] as String?,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'owner_id': ownerId,
      'name': name,
      'email': email,
      'phone': phone,
      'relation': relation,
      'created_at': createdAt.toIso8601String(),
    };
  }

  String get displayRelation => relation ?? 'Family member';
  bool get hasContact => email != null || phone != null;
}

// Consent Flags Model
class ConsentFlags {
  final String userId;
  final bool shareWithCaregiver;
  final bool shareLocation;
  final bool healthRead;
  final bool marketing;
  final DateTime updatedAt;

  ConsentFlags({
    required this.userId,
    this.shareWithCaregiver = false,
    this.shareLocation = false,
    this.healthRead = false,
    this.marketing = false,
    required this.updatedAt,
  });

  factory ConsentFlags.fromJson(Map<String, dynamic> json) {
    return ConsentFlags(
      userId: json['user_id'] as String,
      shareWithCaregiver: json['share_with_caregiver'] as bool? ?? false,
      shareLocation: json['share_location'] as bool? ?? false,
      healthRead: json['health_read'] as bool? ?? false,
      marketing: json['marketing'] as bool? ?? false,
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'share_with_caregiver': shareWithCaregiver,
      'share_location': shareLocation,
      'health_read': healthRead,
      'marketing': marketing,
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ConsentFlags copyWith({
    bool? shareWithCaregiver,
    bool? shareLocation,
    bool? healthRead,
    bool? marketing,
  }) {
    return ConsentFlags(
      userId: userId,
      shareWithCaregiver: shareWithCaregiver ?? this.shareWithCaregiver,
      shareLocation: shareLocation ?? this.shareLocation,
      healthRead: healthRead ?? this.healthRead,
      marketing: marketing ?? this.marketing,
      updatedAt: DateTime.now(),
    );
  }
}

// Push Token Model
class PushToken {
  final String userId;
  final String deviceId;
  final String token;
  final String platform;
  final DateTime updatedAt;

  PushToken({
    required this.userId,
    required this.deviceId,
    required this.token,
    required this.platform,
    required this.updatedAt,
  });

  factory PushToken.fromJson(Map<String, dynamic> json) {
    return PushToken(
      userId: json['user_id'] as String,
      deviceId: json['device_id'] as String,
      token: json['token'] as String,
      platform: json['platform'] as String,
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'device_id': deviceId,
      'token': token,
      'platform': platform,
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
