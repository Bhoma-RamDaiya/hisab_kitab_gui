
class AppValidators {
  AppValidators._();

  // ---------------------------------------------------------------------
  // Regex patterns
  // ---------------------------------------------------------------------

  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$',
  );

  /// 10-digit Indian mobile number, optionally prefixed with +91 / 91 / 0.
  /// First digit after the prefix must be 6-9 (Indian mobile numbering rule).
  static final RegExp _phonePattern = RegExp(r'^(?:\+91|91|0)?[6-9]\d{9}$');

  /// PAN format: 5 letters, 4 digits, 1 letter (e.g. ABCDE1234F).
  static final RegExp _panPattern = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');

  /// Aadhaar: 12 digits, must not start with 0 or 1.
  static final RegExp _aadhaarPattern = RegExp(r'^[2-9]\d{11}$');

  /// Indian PIN code: 6 digits, first digit 1-9.
  static final RegExp _pincodePattern = RegExp(r'^[1-9][0-9]{5}$');

  /// GSTIN: 2 digit state code + 10 char PAN + 1 entity code + 'Z' + 1 checksum.
  static final RegExp _gstPattern = RegExp(
    r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$',
  );

  // ---------------------------------------------------------------------
  // Validators — each returns null when valid, or an error message.
  // ---------------------------------------------------------------------

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!_emailPattern.hasMatch(v)) return 'Enter a valid email address';
    return null;
  }

  /// Same as [email] but allows the field to be empty (for optional fields
  /// like an alternate/support email).
  static String? emailOptional(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (!_emailPattern.hasMatch(v)) return 'Enter a valid email address';
    return null;
  }

  static String? phone(String? value) {
    final v = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (v.isEmpty) return 'Mobile number is required';
    if (!_phonePattern.hasMatch(v)) return 'Enter a valid 10-digit mobile number';
    return null;
  }

  static String? phoneOptional(String? value) {
    final v = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (v.isEmpty) return null;
    if (!_phonePattern.hasMatch(v)) return 'Enter a valid 10-digit mobile number';
    return null;
  }

  static String? pan(String? value) {
    final v = value?.trim().toUpperCase() ?? '';
    if (v.isEmpty) return 'PAN number is required';
    if (!_panPattern.hasMatch(v)) return 'Enter a valid PAN number (e.g. ABCDE1234F)';
    return null;
  }

  static String? panOptional(String? value) {
    final v = value?.trim().toUpperCase() ?? '';
    if (v.isEmpty) return null;
    if (!_panPattern.hasMatch(v)) return 'Enter a valid PAN number (e.g. ABCDE1234F)';
    return null;
  }

  static String? aadhaar(String? value) {
    final v = (value ?? '').replaceAll(RegExp(r'\s'), '');
    if (v.isEmpty) return 'Aadhaar number is required';
    if (!_aadhaarPattern.hasMatch(v)) return 'Enter a valid 12-digit Aadhaar number';
    if (!_isValidAadhaarChecksum(v)) return 'Enter a valid Aadhaar number';
    return null;
  }

  static String? aadhaarOptional(String? value) {
    final v = (value ?? '').replaceAll(RegExp(r'\s'), '');
    if (v.isEmpty) return null;
    if (!_aadhaarPattern.hasMatch(v)) return 'Enter a valid 12-digit Aadhaar number';
    if (!_isValidAadhaarChecksum(v)) return 'Enter a valid Aadhaar number';
    return null;
  }

  static String? pincode(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'PIN code is required';
    if (!_pincodePattern.hasMatch(v)) return 'Enter a valid 6-digit PIN code';
    return null;
  }

  static String? pincodeOptional(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (!_pincodePattern.hasMatch(v)) return 'Enter a valid 6-digit PIN code';
    return null;
  }

  static String? gst(String? value) {
    final v = value?.trim().toUpperCase() ?? '';
    if (v.isEmpty) return 'GST number is required';
    if (!_gstPattern.hasMatch(v)) return 'Enter a valid GSTIN';
    return null;
  }

  static String? gstOptional(String? value) {
    final v = value?.trim().toUpperCase() ?? '';
    if (v.isEmpty) return null;
    if (!_gstPattern.hasMatch(v)) return 'Enter a valid GSTIN';
    return null;
  }

  /// Generic "required" check for plain text fields (name, address, etc.)
  static String? required(String? value, {String fieldName = 'This field'}) {
    if ((value ?? '').trim().isEmpty) return '$fieldName is required';
    return null;
  }

  // ---------------------------------------------------------------------
  // Boolean helpers — handy when you just need true/false, not a message
  // (e.g. to gate a save button without a Form/validator pipeline).
  // ---------------------------------------------------------------------

  static bool isValidEmail(String value) => _emailPattern.hasMatch(value.trim());

  static bool isValidPhone(String value) =>
      _phonePattern.hasMatch(value.replaceAll(RegExp(r'[\s-]'), ''));

  static bool isValidPan(String value) => _panPattern.hasMatch(value.trim().toUpperCase());

  static bool isValidAadhaar(String value) {
    final v = value.replaceAll(RegExp(r'\s'), '');
    return _aadhaarPattern.hasMatch(v) && _isValidAadhaarChecksum(v);
  }

  static bool isValidPincode(String value) => _pincodePattern.hasMatch(value.trim());

  static bool isValidGst(String value) => _gstPattern.hasMatch(value.trim().toUpperCase());

  // ---------------------------------------------------------------------
  // Aadhaar Verhoeff checksum
  // ---------------------------------------------------------------------

  static const List<List<int>> _d = [
    [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
    [1, 2, 3, 4, 0, 6, 7, 8, 9, 5],
    [2, 3, 4, 0, 1, 7, 8, 9, 5, 6],
    [3, 4, 0, 1, 2, 8, 9, 5, 6, 7],
    [4, 0, 1, 2, 3, 9, 5, 6, 7, 8],
    [5, 9, 8, 7, 6, 0, 4, 3, 2, 1],
    [6, 5, 9, 8, 7, 1, 0, 4, 3, 2],
    [7, 6, 5, 9, 8, 2, 1, 0, 4, 3],
    [8, 7, 6, 5, 9, 3, 2, 1, 0, 4],
    [9, 8, 7, 6, 5, 4, 3, 2, 1, 0],
  ];

  static const List<List<int>> _p = [
    [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
    [1, 5, 7, 6, 2, 8, 3, 0, 9, 4],
    [5, 8, 0, 3, 7, 9, 6, 1, 4, 2],
    [8, 9, 1, 6, 0, 4, 3, 5, 2, 7],
    [9, 4, 5, 3, 1, 2, 6, 8, 7, 0],
    [4, 2, 8, 6, 5, 7, 3, 9, 0, 1],
    [2, 7, 9, 3, 8, 0, 6, 4, 1, 5],
    [7, 0, 4, 6, 9, 1, 3, 2, 5, 8],
  ];

  /// Validates a 12-digit Aadhaar number's Verhoeff checksum.
  static bool _isValidAadhaarChecksum(String number) {
    int c = 0;
    final digits = number.split('').map(int.parse).toList().reversed.toList();
    for (int i = 0; i < digits.length; i++) {
      c = _d[c][_p[i % 8][digits[i]]];
    }
    return c == 0;
  }
  static final RegExp _hostPattern = RegExp(
    r'^([a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,}$',
  );
  static bool _isValidUrl(String value) {
    if (value.isEmpty) return false;

    // Prepend a scheme if missing so Uri.parse can extract the host.
    final candidate = value.contains('://') ? value : 'https://$value';

    final uri = Uri.tryParse(candidate);
    if (uri == null || uri.host.isEmpty) return false;

    return _hostPattern.hasMatch(uri.host);
  }
  static bool isValidWebsite(String value) => _isValidUrl(value.trim());

  static String? websiteOptional(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (!_isValidUrl(v)) return 'Enter a valid website URL';
    return null;
  }
  static String? website(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Website is required';
    if (!_isValidUrl(v)) return 'Enter a valid website URL';
    return null;
  }
}