import 'package:supabase_flutter/supabase_flutter.dart';

import './supabase_service.dart';

class SilverCareDatabaseService {
  final SupabaseClient _client = SupabaseService.instance.client;

  // Authentication Methods
  Future<AuthResponse> signUp(
      String email, String password, String fullName) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );
      return response;
    } catch (error) {
      throw Exception('Sign-up failed: $error');
    }
  }

  Future<AuthResponse> signIn(String email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response;
    } catch (error) {
      throw Exception('Sign-in failed: $error');
    }
  }

  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } catch (error) {
      throw Exception('Sign-out failed: $error');
    }
  }

  // Push Token Management
  Future<void> registerPushToken(
      String deviceId, String token, String platform) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      await _client.from('push_tokens').upsert({
        'user_id': userId,
        'device_id': deviceId,
        'token': token,
        'platform': platform,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (error) {
      throw Exception('Push token registration failed: $error');
    }
  }

  // Reminders Management
  Future<List<dynamic>> getReminders() async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      final response = await _client
          .from('reminders')
          .select('*, reminder_events(*)')
          .eq('user_id', userId)
          .order('next_at', ascending: true);

      return response;
    } catch (error) {
      throw Exception('Failed to fetch reminders: $error');
    }
  }

  Future<void> createReminder({
    required String label,
    required String type,
    required String scheduleRrule,
    String? dose,
    String timezone = 'UTC',
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      await _client.from('reminders').insert({
        'user_id': userId,
        'label': label,
        'type': type,
        'dose': dose,
        'schedule_rrule': scheduleRrule,
        'timezone': timezone,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (error) {
      throw Exception('Failed to create reminder: $error');
    }
  }

  Future<void> markReminderEvent(String reminderId, String status,
      {String? note}) async {
    try {
      await _client.from('reminder_events').insert({
        'reminder_id': reminderId,
        'status': status,
        'note': note,
        'occurred_at': DateTime.now().toIso8601String(),
      });
    } catch (error) {
      throw Exception('Failed to mark reminder event: $error');
    }
  }

  // SOS Management
  Future<void> createSOSIncident({
    double? lat,
    double? lng,
    String? message,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      await _client.from('sos_incidents').insert({
        'user_id': userId,
        'lat': lat,
        'lng': lng,
        'message': message ?? 'Emergency assistance requested',
        'started_at': DateTime.now().toIso8601String(),
      });
    } catch (error) {
      throw Exception('Failed to create SOS incident: $error');
    }
  }

  Future<List<dynamic>> getSOSIncidents() async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      final response = await _client
          .from('sos_incidents')
          .select()
          .eq('user_id', userId)
          .order('started_at', ascending: false);

      return response;
    } catch (error) {
      throw Exception('Failed to fetch SOS incidents: $error');
    }
  }

  // Health Metrics
  Future<void> addHealthMetric({
    required String metricType,
    required double value,
    required DateTime metricDate,
    String? source,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      await _client.from('health_metrics').insert({
        'user_id': userId,
        'metric_type': metricType,
        'value': value,
        'metric_date': metricDate.toIso8601String().split('T')[0],
        'source': source,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (error) {
      throw Exception('Failed to add health metric: $error');
    }
  }

  Future<List<dynamic>> getHealthMetrics({
    String? metricType,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      var query = _client.from('health_metrics').select().eq('user_id', userId);

      if (metricType != null) {
        query = query.eq('metric_type', metricType);
      }

      if (startDate != null) {
        query =
            query.gte('metric_date', startDate.toIso8601String().split('T')[0]);
      }

      if (endDate != null) {
        query =
            query.lte('metric_date', endDate.toIso8601String().split('T')[0]);
      }

      final response = await query.order('metric_date', ascending: false);
      return response;
    } catch (error) {
      throw Exception('Failed to fetch health metrics: $error');
    }
  }

  // Caregiver Management
  Future<void> addCaregiver({
    required String name,
    required String email,
    String? phone,
    String? relation,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      await _client.from('caregivers').insert({
        'owner_id': userId,
        'name': name,
        'email': email,
        'phone': phone,
        'relation': relation,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (error) {
      throw Exception('Failed to add caregiver: $error');
    }
  }

  Future<List<dynamic>> getCaregivers() async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      final response = await _client
          .from('caregivers')
          .select()
          .eq('owner_id', userId)
          .order('name', ascending: true);

      return response;
    } catch (error) {
      throw Exception('Failed to fetch caregivers: $error');
    }
  }

  // Consent Management
  Future<void> updateConsent({
    bool? shareWithCaregiver,
    bool? shareLocation,
    bool? healthRead,
    bool? marketing,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      final data = <String, dynamic>{
        'user_id': userId,
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (shareWithCaregiver != null) {
        data['share_with_caregiver'] = shareWithCaregiver;
      }
      if (shareLocation != null) data['share_location'] = shareLocation;
      if (healthRead != null) data['health_read'] = healthRead;
      if (marketing != null) data['marketing'] = marketing;

      await _client.from('consent_flags').upsert(data);
    } catch (error) {
      throw Exception('Failed to update consent: $error');
    }
  }

  Future<Map<String, dynamic>?> getConsent() async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) throw Exception('User not authenticated');

      final response = await _client
          .from('consent_flags')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      return response;
    } catch (error) {
      throw Exception('Failed to fetch consent: $error');
    }
  }

  // Real-time Subscriptions
  RealtimeChannel subscribeToReminders(
      Function(Map<String, dynamic>) onUpdate) {
    final userId = SupabaseService.instance.currentUserId;
    if (userId == null) throw Exception('User not authenticated');

    return _client
        .channel('reminder-events')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'reminder_events',
          callback: (payload) => onUpdate(payload.newRecord),
        )
        .subscribe();
  }

  RealtimeChannel subscribeToSOSIncidents(
      Function(Map<String, dynamic>) onUpdate) {
    final userId = SupabaseService.instance.currentUserId;
    if (userId == null) throw Exception('User not authenticated');

    return _client
        .channel('sos-incidents')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'sos_incidents',
          callback: (payload) => onUpdate(payload.newRecord),
        )
        .subscribe();
  }
}
