/// Phone number of the current "forgot password" attempt, so the verify-code
/// screen can request a new code (resend) without new route arguments.
class OtpSession {
  OtpSession._();

  static String? phone;
}
