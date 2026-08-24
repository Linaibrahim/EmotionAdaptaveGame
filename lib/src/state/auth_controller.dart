import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../services/firebase_bootstrap.dart';
import '../services/local_auth_store.dart';
import '../services/progress_repository.dart';

class AuthController extends ChangeNotifier {
  final LocalAuthStore _local;
  final ProgressRepository _progress;

  AuthController(this._local, this._progress);

  bool _isLoggedIn = false;
  String? _email;
  String? _name;
  String? _uid;

  bool get isLoggedIn => _isLoggedIn;
  String? get email => _email;
  String? get name => _name;
  String? get uid => _uid;

  Future<void> loadSession() async {
    if (FirebaseBootstrap.isReady) {
      final u = fb.FirebaseAuth.instance.currentUser;
      if (u != null) {
        _isLoggedIn = true;
        _uid = u.uid;
        _email = u.email;
        _name = u.displayName ?? '';
        notifyListeners();
        return;
      }
    }

    final e = _local.readSessionEmail();
    _isLoggedIn = e != null;
    _email = e;
    _uid = null;

    if (e != null) {
      final users = await _local.readUsers(); // typed or dynamic
      final entry = users[e];
      _name = entry?['name'] ?? '';
    } else {
      _name = null;
    }

    notifyListeners();
  }

  Future<String?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim();

    if (cleanName.isEmpty) return "Name is required";
    if (cleanEmail.isEmpty) return "Email is required";
    if (password.length < 6) return "Password must be 6+ chars";

    // Firebase first
    // if (FirebaseBootstrap.isReady) {
    //   try {
    //     final cred = await fb.FirebaseAuth.instance.createUserWithEmailAndPassword(
    //       email: cleanEmail,
    //       password: password,
    //     );
    //     await cred.user?.updateDisplayName(cleanName);
    //     await cred.user?.reload();
    //     final u = fb.FirebaseAuth.instance.currentUser;
    //
    //     _isLoggedIn = true;
    //     _uid = u?.uid;
    //     _email = u?.email ?? cleanEmail;
    //     _name = u?.displayName ?? cleanName;
    //
    //     notifyListeners();
    //     return null;
    //   } catch (e) {
    //     return e.toString();
    //   }
    // }
    if (FirebaseBootstrap.isReady) {
      try {
        final cred = await fb.FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: cleanEmail,
          password: password,
        );
        await cred.user?.updateDisplayName(cleanName);
        await cred.user?.reload();
        final u = fb.FirebaseAuth.instance.currentUser;

        _isLoggedIn = true;
        _uid = u?.uid;
        _email = u?.email ?? cleanEmail;
        _name = u?.displayName ?? cleanName;

        if (_uid != null) {
          await _progress.upsertProfile(
            uid: _uid!,
            name: _name ?? cleanName,
          //  email: _email ?? cleanEmail,
          );
        }

        notifyListeners();
        return null;
      } catch (e) {
        return e.toString();
      }
    }

    // Local fallback (✅ typed-safe)
    final users = await _local.readUsers(); // غالبًا Map<String, Map<String,String>>
    if (users.containsKey(cleanEmail)) return "Email already exists";

    users[cleanEmail] = {
      'password': password,
      'name': cleanName,
    };

    // ✅ الآن النوع صحيح تمامًا للـ writeUsers
    await _local.writeUsers(users);

    _email = cleanEmail;
    _name = cleanName;
    _isLoggedIn = true;
    await _local.writeSessionEmail(cleanEmail);

    notifyListeners();
    return null;
  }

  Future<String?> login({required String email, required String password}) async {
    final cleanEmail = email.trim();

    if (FirebaseBootstrap.isReady) {
      try {
        final cred = await fb.FirebaseAuth.instance.signInWithEmailAndPassword(
          email: cleanEmail,
          password: password,
        );
        final u = cred.user;

        _isLoggedIn = true;
        _uid = u?.uid;
        _email = u?.email ?? cleanEmail;
        _name = u?.displayName ?? '';

        notifyListeners();
        return null;
      } catch (e) {
        return e.toString();
      }
    }

    // Local fallback (✅ typed-safe)
    final users = await _local.readUsers();
    if (!users.containsKey(cleanEmail)) return "Email not found";

    final entry = users[cleanEmail];
    if (entry == null) return "Email not found";

    final savedPass = entry['password'] ?? '';
    if (savedPass != password) return "Wrong password";

    _email = cleanEmail;
    _name = entry['name'] ?? '';
    _isLoggedIn = true;

    await _local.writeSessionEmail(cleanEmail);

    notifyListeners();
    return null;
  }


    Future<void> logout() async {
      // Firebase logout
      if (FirebaseBootstrap.isReady) {
        await fb.FirebaseAuth.instance.signOut();
      }

      // clear session
      await _local.writeSessionEmail(null);

      // reset state
      _email = null;
      _name = null;
      _uid = null;
      _isLoggedIn = false;

      notifyListeners();
    }
}