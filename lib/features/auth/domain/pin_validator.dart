class PinValidator {
  const PinValidator();

  bool isValid(String pin) {
    if (pin.length < 4 || pin.length > 6) {
      return false;
    }
    for (final unit in pin.codeUnits) {
      if (unit < 48 || unit > 57) {
        return false;
      }
    }
    return true;
  }
}
