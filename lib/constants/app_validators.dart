class AppValidators {
  // static String? passwordValidator(String? value) {
  //   RegExp regExp = RegExp(r'^(?=.*[a-z]).{8,}$');

  //   if (value == null || value.isEmpty) {
  //     return 'Please enter your password';
  //   }
  //   if (!regExp.hasMatch(value)) {
  //     return 'Password must be at least 8 characters.';
  //   }
  //   return null;
  // }

  // static String? emailValidator(String? value) {
  //   RegExp regExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  //   if (value == null || value.isEmpty) {
  //     return 'Please enter your email address';
  //   }
  //   if (!regExp.hasMatch(value)) {
  //     return 'Wrong format. Use "example@gmail.com".';
  //   }
  //   return null;
  // }

  static String? requiredValidator(dynamic value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? abrahamValidator(dynamic value) {
    final result = requiredValidator(value);
    if (result == null) {
      if (value != 'abraham') return 'invalid user';
      return null;
    }
    return result;
  }

  static String? agentValidator(dynamic value) {
    final result = requiredValidator(value);
    if (result != null) {
      return result;
    }
    return 'Invalid user';
  }

  static String? cropierValidator(dynamic value) {
    requiredValidator(value);
    if (!value.contains('.')) {
      return 'Invalid user name';
    }
    return null;
  }

  static String? amountValidator(dynamic value) {
    requiredValidator(value);
    if (int.tryParse(value) == null) {
      return 'Amount must be a number';
    }
    if (int.parse(value) <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }
  // static String? webisteValidator(String? value) {
  //   RegExp regExp = RegExp(r'^(https?|ftp):\/\/' // Scheme (http, https, or ftp)
  //       r'([a-zA-Z0-9-]+(?:\.[a-zA-Z]{2,})+)' // Domain and subdomains
  //       r'(?::[0-9]+)?' // Optional port
  //       r'(\/[^?\s]*)?' // Optional path
  //       r'(\?[^#\s]*)?' // Optional query parameters
  //       r'(#\S*)?$'); // Optional fragment identifier

  //   if (value == null || value.isEmpty) return null;
  //   if (!regExp.hasMatch(value)) {
  //     return 'Wrong format. Use "www.example.com".';
  //   }
  //   return null;
  // }
}
