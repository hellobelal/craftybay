/// OTP email sending uses EmailJS (free, no server needed).
/// 1. Sign up at https://www.emailjs.com  -> add an Email Service (Gmail) -> copy Service ID
/// 2. Create an Email Template. In the template use:  To Email = {{to_email}}
///    and put this in the body:  Your CraftyBay OTP code is {{otp_code}}
///    Copy the Template ID.
/// 3. Account > General > copy Public Key.
/// 4. Paste the 3 values below. While they are empty, the app falls back to
///    "Demo OTP" shown on screen so you can still test the flow.
class EmailConfig {
  static const serviceId = '';
  static const templateId = '';
  static const publicKey = '';
  static bool get isConfigured => serviceId.isNotEmpty && templateId.isNotEmpty && publicKey.isNotEmpty;
}
