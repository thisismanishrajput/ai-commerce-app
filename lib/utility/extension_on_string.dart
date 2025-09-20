extension NameCaseExtension on String {
  /// Converts a string to name case.
  String toNameCase() {
    // Split the string by whitespace and map each word.
    return split(' ') // Split by space
        .map((word) {
      if (word.isNotEmpty) {
        return word[0].toUpperCase() + word.substring(1).toLowerCase();
      }
      return word; // Handle edge cases like extra spaces
    })
        .join(' '); // Join words back with space
  }
}