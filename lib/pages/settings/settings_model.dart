import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsModel extends GetxController {
  final _sb = Supabase.instance.client;

  // account
  final email = ''.obs;
  final firstName = ''.obs;
  final lastName = ''.obs;
  final phone = ''.obs;

  // ui state
  final loading = false.obs;
  final saving = false.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    try {
      final user = _sb.auth.currentUser;
      email.value = user?.email ?? '';

      if (user == null) return;

      final data = await _sb
          .from('profiles')
          .select('first_name,last_name,phone')
          .eq('id', user.id)
          .maybeSingle();

      if (data != null) {
        firstName.value = (data['first_name'] as String?) ?? '';
        lastName.value = (data['last_name'] as String?) ?? '';
        phone.value = (data['phone'] as String?) ?? '';
      }
    } finally {
      loading.value = false;
    }
  }

  Future<void> saveProfile() async {
    final user = _sb.auth.currentUser;
    if (user == null) return;

    saving.value = true;
    try {
      await _sb.from('profiles').update({
        'first_name': firstName.value.trim().isEmpty ? null : firstName.value.trim(),
        'last_name':  lastName.value.trim().isEmpty  ? null : lastName.value.trim(),
        'phone':      phone.value.trim().isEmpty     ? null : phone.value.trim(),
      }).eq('id', user.id);

      Get.snackbar('Saved', 'Your profile has been updated.');
    } on AuthException catch (e) {
      Get.snackbar('Error', e.message);
    } finally {
      saving.value = false;
    }
  }

  Future<void> sendPasswordReset() async {
    final mail = email.value.trim();
    if (mail.isEmpty) {
      Get.snackbar('Error', 'No email on file for this account.');
      return;
    }
    try {
      await _sb.auth.resetPasswordForEmail(mail);
      Get.snackbar('Check your inbox', 'We sent a reset link to $mail');
    } on AuthException catch (e) {
      Get.snackbar('Error', e.message);
    }
  }

  Future<void> signOut() async {
    await _sb.auth.signOut();
  }
}
