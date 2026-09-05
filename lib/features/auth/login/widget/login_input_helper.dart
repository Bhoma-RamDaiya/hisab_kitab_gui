class LoginInputHelper {
  static final _emailRegex = RegExp(r'^[\w\.\-]+@[\w\-]+\.[a-zA-Z]{2,}$');
  static final _phoneRegex = RegExp(r'^[6-9]\d{9}$'); // 10-digit Indian mobile

  static LoginInputType identify(String input) {
    final trimmed = input.trim();

    if (_emailRegex.hasMatch(trimmed)) {
      return LoginInputType.email;
    }
    if (_phoneRegex.hasMatch(trimmed)) {
      return LoginInputType.phone;
    }
    return LoginInputType.username;
  }
}

enum LoginInputType { email, phone, username }