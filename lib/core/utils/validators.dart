class Validators {
  static String? requiredValue(String? value) =>
      value == null || value.trim().isEmpty ? 'This field is required' : null;

  static String? positiveNumber(String? value) {
    final number = num.tryParse(value ?? '');
    return number == null || number <= 0
        ? 'Enter a number greater than zero'
        : null;
  }

  const Validators._();
}
