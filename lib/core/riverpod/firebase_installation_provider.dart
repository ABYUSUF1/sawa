import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseInstallationIdProvider = FutureProvider<String>((ref) async {
  return await FirebaseInstallations.instance.getId();
});
