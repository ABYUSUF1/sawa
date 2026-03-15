import 'package:flutter_riverpod/legacy.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../../../../../../core/utils/functions/get_friendly_failure.dart';
import '../../../../domain/repo/auth_repo.dart';
import 'phone_login_state.dart';

class PhoneLoginNotifier extends StateNotifier<PhoneLoginState> {
  final AuthRepo repo;
  final PhoneController phoneController = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.EG, nsn: ''),
  );

  PhoneLoginNotifier(this.repo) : super(const PhoneLoginState.initial());

  Future<void> signInWithPhoneNumber() async {
    state = const PhoneLoginState.loading();
    try {
      await repo.signInWithPhoneNumber(phoneController.value.international);

      state = const PhoneLoginState.success();
    } catch (e) {
      final failure = getFriendlyFailure(e);
      state = PhoneLoginState.error(failure.errMessage);
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }
}
