import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'dart:async';

import 'authservices.dart';
import '../Screens/bottom_bar.dart';

class SignUpPage extends StatefulWidget {
  final VoidCallback onSwitchToLogin;

  const SignUpPage({super.key, required this.onSwitchToLogin});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  final _scrollController = ScrollController();
  final AuthServices _authServices = AuthServices();

  bool _loading = false;
  bool _isEmailSignUp = true;
  bool _otpSent = false;
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  String _enteredOtp = "";
  String _completePhoneNumber = ""; // ✅ Full phone number (+91...)

  final _emailKey = GlobalKey();
  final _passwordKey = GlobalKey();
  final _confirmPasswordKey = GlobalKey();
  final _phoneKey = GlobalKey();

  // ✅ OTP Timer
  int _secondsRemaining = 60;
  Timer? _timer;

  void _scrollToField(GlobalKey key) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = key.currentContext;
      if (context != null) {
        final box = context.findRenderObject() as RenderBox;
        final position = box.localToGlobal(Offset.zero);
        _scrollController.animateTo(
          _scrollController.offset + position.dy - 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  // ---------------- EMAIL SIGNUP ----------------
  Future<void> _signUpWithEmail() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      _showMessage("Passwords don't match");
      return;
    }

    setState(() => _loading = true);
    try {
      await _authServices.signUpWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (!mounted) return;
      _showMessage("Sign Up Successful");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BottomBar()),
      );
    } catch (e) {
      _showMessage("Error: $e");
    }
    setState(() => _loading = false);
  }

  // ---------------- PHONE SIGNUP (Send OTP) ----------------
  Future<void> _sendPhoneOtp() async {
    if (_completePhoneNumber.isEmpty) {
      _showMessage("Enter a valid phone number");
      return;
    }

    setState(() => _loading = true);
    try {
      await _authServices.loginWithPhone(_completePhoneNumber);
      setState(() {
        _otpSent = true;
        _secondsRemaining = 60; // ✅ reset timer
      });
      _startTimer();
      _showMessage("OTP sent to $_completePhoneNumber");
    } catch (e) {
      _showMessage("Error: $e");
    }
    setState(() => _loading = false);
  }

  // ---------------- VERIFY PHONE OTP ----------------
  Future<void> _verifyOtp(String otp) async {
    if (_completePhoneNumber.isEmpty) {
      _showMessage("Enter a valid phone number first");
      return;
    }

    setState(() => _loading = true);
    try {
      await _authServices.verifyPhoneOtp(
        phone: _completePhoneNumber,
        token: otp,
      );

      if (!mounted) return;
      _showMessage("Phone Sign Up Successful");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BottomBar()),
      );
    } catch (e) {
      _showMessage("Invalid OTP: $e");
    }
    setState(() => _loading = false);
  }

  // ---------------- OTP TIMER ----------------
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  void _resendOtp() {
    _sendPhoneOtp();
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  InputDecoration _inputDecoration(String hint,
      {bool isPassword = false,
        bool isVisible = false,
        VoidCallback? toggleVisibility}) {
    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.green, width: 2),
      ),
      suffixIcon: isPassword
          ? IconButton(
        icon: Icon(
            isVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey),
        onPressed: toggleVisibility,
      )
          : null,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Top Illustration
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/singup_img.png',
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                'Create Account',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sign up to start your smart farming journey',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // ✅ Toggle Tabs
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isEmailSignUp = false;
                            _otpSent = false;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !_isEmailSignUp
                                ? Colors.green
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Mobile',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: !_isEmailSignUp
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isEmailSignUp = true;
                            _otpSent = false;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _isEmailSignUp
                                ? Colors.green
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Email',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color:
                              _isEmailSignUp ? Colors.white : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ✅ Phone Form
              if (!_isEmailSignUp) ...[
                const Text('Phone number',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                IntlPhoneField(
                  key: _phoneKey,
                  controller: _phoneController,
                  initialCountryCode: 'IN', // ✅ Default +91
                  decoration: _inputDecoration('Enter your phone number'),
                  onChanged: (phone) {
                    _completePhoneNumber = phone.completeNumber;
                  },
                ),
                if (_otpSent) ...[
                  const SizedBox(height: 16),
                  const Text('Enter OTP',
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  OtpTextField(
                    numberOfFields: 6,
                    borderColor: Colors.green,
                    focusedBorderColor: Colors.green,
                    showFieldAsBox: true,
                    fieldWidth: 40,
                    onSubmit: (String verificationCode) {
                      _verifyOtp(verificationCode);
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _secondsRemaining > 0
                            ? "Resend in $_secondsRemaining s"
                            : "Didn't get OTP?",
                        style: const TextStyle(color: Colors.grey),
                      ),
                      if (_secondsRemaining == 0)
                        TextButton(
                          onPressed: _resendOtp,
                          child: const Text("Resend OTP",
                              style: TextStyle(color: Colors.green)),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading
                        ? null
                        : (_otpSent ? () => _verifyOtp(_enteredOtp) : _sendPhoneOtp),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _loading
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2),
                    )
                        : Text(
                      _otpSent ? 'Verify OTP' : 'Send OTP',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.white),
                    ),
                  ),
                ),
              ],

              // ✅ Email Form
              if (_isEmailSignUp) ...[
                const Text('Email address',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                TextField(
                  key: _emailKey,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  onTap: () => _scrollToField(_emailKey),
                  decoration: _inputDecoration('Enter your email'),
                ),
                const SizedBox(height: 16),
                const Text('Password',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                TextField(
                  key: _passwordKey,
                  controller: _passwordController,
                  obscureText: !_passwordVisible,
                  onTap: () => _scrollToField(_passwordKey),
                  decoration: _inputDecoration(
                    'Enter your password',
                    isPassword: true,
                    isVisible: _passwordVisible,
                    toggleVisibility: () {
                      setState(() => _passwordVisible = !_passwordVisible);
                    },
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Confirm Password',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                TextField(
                  key: _confirmPasswordKey,
                  controller: _confirmPasswordController,
                  obscureText: !_confirmPasswordVisible,
                  onTap: () => _scrollToField(_confirmPasswordKey),
                  decoration: _inputDecoration(
                    'Re-enter your password',
                    isPassword: true,
                    isVisible: _confirmPasswordVisible,
                    toggleVisibility: () {
                      setState(() =>
                      _confirmPasswordVisible = !_confirmPasswordVisible);
                    },
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _signUpWithEmail,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _loading
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2),
                    )
                        : const Text('Sign Up',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.white)),
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // ✅ Switch to login
              Center(
                child: GestureDetector(
                  onTap: widget.onSwitchToLogin,
                  child: RichText(
                    text: const TextSpan(
                      text: "Already have an account? ",
                      style: TextStyle(color: Colors.grey),
                      children: [
                        TextSpan(
                          text: 'Log In',
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
