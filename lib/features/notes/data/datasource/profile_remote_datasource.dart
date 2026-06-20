import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileRemoteDataSource {
  final SupabaseClient _client;
  ProfileRemoteDataSource(this._client);

  String get _userId => _client.auth.currentUser!.id;

  Future<String?> getAvatarUrl() async {
    final data = await _client
        .from('profiles')
        .select('avatar_url')
        .eq('id', _userId)
        .maybeSingle();
    return data?['avatar_url'] as String?;
  }

  Future<String> uploadAvatar(File file) async {
    final ext = file.path.split('.').last.toLowerCase();
    final path = '$_userId/avatar.$ext';

    await _client.storage.from('avatars').upload(
          path,
          file,
          fileOptions: const FileOptions(upsert: true),
        );

    final publicUrl = _client.storage.from('avatars').getPublicUrl(path);

    // حفظ الـ URL في profiles
    await _client.from('profiles').upsert({
      'id': _userId,
      'avatar_url': '$publicUrl?t=${DateTime.now().millisecondsSinceEpoch}',
      'updated_at': DateTime.now().toIso8601String(),
    });

    return publicUrl;
  }
}