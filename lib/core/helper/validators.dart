class ValidationHelpers {
  String? emptyStringValidator(String? val) {
    String string = val!.trim();

    if (string.isEmpty) {
      return "This field is required";
    } else {
      return null;
    }
  }
}
