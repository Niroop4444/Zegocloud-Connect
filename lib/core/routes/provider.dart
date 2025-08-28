import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zegocloud_connect/core/storage/secure_storage.dart';

final authTokenProvider = FutureProvider<String?>((ref) async {
  return await SecureStorage.getToken();
});