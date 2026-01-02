class Validators {
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }

    return null;
  }

  static String? validateGender(String? value) {
    if (value == null || value.isEmpty) {
      return 'Gender is required';
    }
    return null;
  }

  static String? validateBloodType(String? value) {
    if (value == null || value.isEmpty) {
      return 'Blood type is required';
    }
    return null;
  }

  static String? validateHospital(String? value) {
    if (value == null || value.isEmpty) {
      return 'Hospital name is required';
    }
    return null;
  }

  static String? validateBloodQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter blood quantity';
    }

    final quantity = int.tryParse(value);
    if (quantity == null) {
      return 'Please enter a valid number';
    }

    if (quantity < 300 || quantity > 3000) {
      return 'Blood quantity must be between 300-3000 ml';
    }

    return null;
  }

  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your age';
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Please enter a valid number';
    }

    if (age < 1 || age > 100) {
      return 'Age must be between 1-100 years';
    }

    return null;
  }

  static String? validateAppointmentDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Appointment date is required';
    }
    DateTime? date = DateTime.tryParse(value);
    if (date == null) {
      return 'Invalid date format';
    }
    if (date.isBefore(DateTime.now())) {
      return 'Date cannot be in the Past';
    }
    return null;
  }

  static String? validateLastDonationDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Last donation date is required';
    }
    DateTime? date = DateTime.tryParse(value);
    if (date == null) {
      return 'Invalid date format';
    }
    if (date.isAfter(DateTime.now())) {
      return 'Date cannot be in the future';
    }
    return null;
  }

  static String? validateDateOfBirth(String? value) {
    if (value == null || value.isEmpty) {
      return 'Date of birth is required';
    }
    DateTime? date = DateTime.tryParse(value);
    if (date == null) {
      return 'Invalid date format';
    }
    if (DateTime.now().difference(date).inDays < 365 * 18) {
      return 'You must be at least 18 years old';
    }
    return null;
  }

  static String? validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile number is required';
    }
    if (!RegExp(r'^[0-9]{11}$').hasMatch(value)) {
      return 'Mobile number must be 11 digits';
    }
    return null;
  }

  static String? validateLocation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Location is required';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Invalid email format';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)').hasMatch(value)) {
      return 'Password must contain letters and numbers';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}
