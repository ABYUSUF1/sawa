import 'package:flutter/foundation.dart';
import 'package:sawa/core/constants/supabase_functions.dart';
import 'package:sawa/core/constants/supabase_tables.dart';
import 'package:sawa/features/auth/data/model/user_model.dart';
import 'package:sawa/features/contacts/data/models/contact/contact_list_item_model.dart';
import 'package:sawa/features/contacts/data/models/contact/contact_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:sawa/core/utils/functions/format_phone_number.dart';

class ContactsRemoteDataSource {
  final SupabaseClient supabase = Supabase.instance.client;

  // Fetch saved contacts from Supabase
  Future<List<ContactListItemModel>> getAllAppContacts() async {
    final userId = supabase.auth.currentUser!.id;

    final response = await supabase
        .from(SupabaseTables.contacts)
        .select('*, ${SupabaseTables.users}!contact_user_id(*)')
        .eq('owner_user_id', userId);

    return (response as List).map((data) {
      final userData = data[SupabaseTables.users] as Map<String, dynamic>?;

      return ContactListItemModel(
        contact: ContactModel.fromJson(data),
        user: userData != null ? UserModel.fromJson(userData) : null,
        contactName: data['contact_name'] ?? '',
        contactPhone: data['contact_phone'] ?? '',
      );
    }).toList();
  }

  Future<ContactListItemModel?> getContactByUserId(String userId) async {
    final response = await supabase
        .from(SupabaseTables.contacts)
        .select('*, ${SupabaseTables.users}!contact_user_id(*)')
        .eq('owner_user_id', userId)
        .single();

    final userData = response[SupabaseTables.users] as Map<String, dynamic>?;

    return ContactListItemModel(
      contact: ContactModel.fromJson(response),
      user: userData != null ? UserModel.fromJson(userData) : null,
      contactName: response['contact_name'] ?? '',
      contactPhone: response['contact_phone'] ?? '',
    );
  }

  // Sync device contacts with Supabase
  Future<List<ContactListItemModel>> syncDeviceContactsToServer(
    List<Contact> deviceContacts,
  ) async {
    final currentUserId = supabase.auth.currentUser?.id;
    if (currentUserId == null) throw Exception('User not authenticated');

    // 1. Convert Device Contacts to a simple list of Maps for the Isolate
    final simpleContacts = deviceContacts
        .map(
          (c) => {
            'n': c.displayName,
            'p': c.phones.map((p) => p.number).toList(),
          },
        )
        .toList();

    // 2. Normalize numbers (using your existing logic/isolate)
    final Map<String, String> phoneToName = simpleContacts.length < 300
        ? isolateProcessNumbers(simpleContacts)
        : await compute(isolateProcessNumbers, simpleContacts);

    if (phoneToName.isEmpty) return [];

    // 3. Prepare the payload for PostgreSQL (matches the JSON structure in RPC)
    final List<Map<String, String>> rpcPayload = phoneToName.entries
        .map((e) => {'phone': e.key, 'name': e.value})
        .toList();

    // 4. Call the RPC - One single request instead of multiple chunks/queries
    final List<dynamic> response = await supabase.rpc(
      SupabaseFunctions.syncContacts,
      params: {'p_contact_list': rpcPayload},
    );

    // 5. Map the flat response from the database into your UI Models
    return response.map((data) {
      // Construct the User part
      final user = UserModel(
        id: data['out_contact_user_id'],
        profileName: data['out_user_profile_name'],
        profileImage: data['out_user_profile_image'],
        phoneNumber: data['out_contact_phone'],
        createdAt: DateTime.parse(data['out_user_created_at']),
        lastSeenAt: DateTime.parse(data['out_user_last_seen']),
      );

      // Construct the Contact part
      final contact = ContactModel(
        id: data['out_contact_id'],
        ownerUserId: currentUserId,
        contactUserId: data['out_contact_user_id'],
        contactName: data['out_contact_name'],
        contactPhone: data['out_contact_phone'],
        createdAt: DateTime.parse(data['out_contact_created_at']),
        updatedAt: DateTime.parse(data['out_contact_updated_at']),
      );

      return ContactListItemModel(
        contact: contact,
        user: user,
        contactName: data['out_contact_name'],
        contactPhone: data['out_contact_phone'],
      );
    }).toList();
  }

  // Isolate-safe phone processing
  Map<String, String> isolateProcessNumbers(
    List<Map<String, dynamic>> contacts,
  ) {
    final Map<String, String> result = {};

    for (final c in contacts) {
      final name = c['n'] as String;
      final phones = List<String>.from(c['p']);

      for (final raw in phones) {
        if (raw.isEmpty) continue;

        final normalized = normalizePhoneToE164(raw);
        if (normalized != null) result.putIfAbsent(normalized, () => name);
      }
    }

    return result;
  }
}
