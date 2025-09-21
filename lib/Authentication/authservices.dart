import 'package:supabase_flutter/supabase_flutter.dart';

class AuthServices {
  final SupabaseClient _client = Supabase.instance.client;

  /// 🔹 Logout user
  Future<void> logout() async {
    await _client.auth.signOut();
  }

  /// 🔹 Login with email + password
  Future<AuthResponse> loginWithEmail({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// 🔹 Sign up with email + password
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signUp(
      email: email,
      password: password,
    );
  }

  /// 🔹 Request OTP via SMS (login / signup with phone number)
  Future<void> loginWithPhone(String phone) async {
    await _client.auth.signInWithOtp(
      phone: phone, // ✅ correct way
    );
  }

  /// 🔹 Verify phone OTP
  Future<AuthResponse> verifyPhoneOtp({
    required String phone,
    required String token,
  }) async {
    return await _client.auth.verifyOTP( // ✅ lowercase "p"
      type: OtpType.sms,
      phone: phone,
      token: token,
    );
  }

  /// 🔹 Get currently logged-in user
  User? get currentUser => _client.auth.currentUser;
}
