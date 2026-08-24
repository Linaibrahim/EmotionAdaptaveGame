import 'package:shared_preferences/shared_preferences.dart';
//import 'package:shared_preferences/shared_preferences.dart';
//
// class LocalAuthStore {
//   static const _kUsersKey = 'users_map'; // email:::password:::name
//   static const _kSessionKey = 'session_email';
//
//   late SharedPreferences _prefs;
//
//   Future<void> init() async {
//     _prefs = await SharedPreferences.getInstance();
//   }
//
//   // ✅ IMPORTANT: return Map<String, Map<String,String>>
//   Future<Map<String, Map<String, String>>> readUsers() async {
//     final raw = _prefs.getString(_kUsersKey);
//     if (raw == null || raw.isEmpty) return {};
//
//     final Map<String, Map<String, String>> out = {};
//
//     for (final pair in raw.split(';;;')) {
//       final parts = pair.split(':::');
//       if (parts.length >= 2) {
//         final email = parts[0];
//         final password = parts[1];
//         final name = parts.length >= 3 ? parts[2] : '';
//
//         out[email] = {
//           'password': password,
//           'name': name,
//         };
//       }
//     }
//
//     return out;
//   }
//
//   Future<void> writeUsers(Map<String, Map<String, String>> users) async {
//     final raw = users.entries
//         .map((e) =>
//             '${e.key}:::${e.value['password'] ?? ''}:::${e.value['name'] ?? ''}')
//         .join(';;;');
//
//     await _prefs.setString(_kUsersKey, raw);
//   }
//
//   String? readSessionEmail() => _prefs.getString(_kSessionKey);
//
//   Future<void> writeSessionEmail(String? email) async {
//     if (email == null) {
//       await _prefs.remove(_kSessionKey);
//     } else {
//       await _prefs.setString(_kSessionKey, email);
//     }
//   }
// }

class LocalAuthStore {
  static const _kUsersKey = 'users_map'; // email:::password:::name
  static const _kSessionKey = 'session_email';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ✅ IMPORTANT: return Map<String, Map<String,String>>
  Future<Map<String, Map<String, String>>> readUsers() async {
    final raw = _prefs.getString(_kUsersKey);
    if (raw == null || raw.isEmpty) return {};

    final Map<String, Map<String, String>> out = {};

    for (final pair in raw.split(';;;')) {
      final parts = pair.split(':::');
      if (parts.length >= 2) {
        final email = parts[0];
        final password = parts[1];
        final name = parts.length >= 3 ? parts[2] : '';

        out[email] = {
          'password': password,
          'name': name,
        };
      }
    }

    return out;
  }

  Future<void> writeUsers(Map<String, Map<String, String>> users) async {
    final raw = users.entries
        .map((e) =>
    '${e.key}:::${e.value['password'] ?? ''}:::${e.value['name'] ?? ''}')
        .join(';;;');

    await _prefs.setString(_kUsersKey, raw);
  }

  String? readSessionEmail() => _prefs.getString(_kSessionKey);

  Future<void> writeSessionEmail(String? email) async {
    if (email == null) {
      await _prefs.remove(_kSessionKey);
    } else {
      await _prefs.setString(_kSessionKey, email);
    }
  }
}