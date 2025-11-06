String formatErrorMessage(String message) {
  if (message.isEmpty) return 'An error occurred';

  // Hapus karakter yang gak penting (misal tag HTML atau escape JSON)
  String cleaned = message
      .replaceAll(RegExp(r'<[^>]*>'), '') // hapus HTML tag
      .replaceAll(RegExp(r'[\[\]{}"]'), '') // hapus kurung & tanda kutip
      .replaceAll(RegExp(r'\\n|\\r'), ' ') // hapus newline escape
      .trim();

  // Potong pesan terlalu panjang biar gak spam toast
  if (cleaned.length > 200) {
    cleaned = '${cleaned.substring(0, 200)}...';
  }

  return cleaned.isNotEmpty ? cleaned : 'An error occurred';
}
