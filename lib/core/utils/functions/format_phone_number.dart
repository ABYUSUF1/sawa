import 'package:phone_form_field/phone_form_field.dart';

String? normalizePhoneToE164(
  String raw, {
  IsoCode defaultCountry = IsoCode.EG,
}) {
  try {
    final phone = PhoneNumber.parse(raw, destinationCountry: defaultCountry);
    if (!phone.isValid()) return null;
    return '+${phone.countryCode}${phone.nsn}';
  } catch (_) {
    return null;
  }
}

// UI formatting: +20 10 1675971
String formatPhoneForUI(String e164) {
  try {
    if (e164.contains('\u202A')) return e164;

    final phone = PhoneNumber.parse(e164);
    final country = phone.countryCode;
    final nsn = phone.nsn;

    final prefix = nsn.length >= 2 ? nsn.substring(0, 2) : nsn;
    final rest = nsn.length > 2 ? nsn.substring(2) : '';

    return '\u202A+$country $prefix $rest\u202C';
  } catch (_) {
    return e164;
  }
}
