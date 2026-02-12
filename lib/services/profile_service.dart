import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/app_user.dart';

class ProfileService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<AppUser?> getCurrentUserProfile() async {
    final authUser = _client.auth.currentUser;
    if (authUser == null) return null;

    final response = await _client
        .from('profiles')
        .select('id,email,first_name,last_name')
        .eq('id', authUser.id)
        .maybeSingle();

    if (response == null) {
      final metadata = authUser.userMetadata ?? <String, dynamic>{};
      return AppUser(
        id: authUser.id,
        email: authUser.email ?? '',
        firstName: (metadata['given_name'] as String?) ?? '',
        lastName: (metadata['family_name'] as String?) ?? '',
      );
    }

    return AppUser.fromMap(response);
  }
}
