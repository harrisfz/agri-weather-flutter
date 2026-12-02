// ---------------------------------------------------------------------------
// auth_messages.dart  -  FRIENDLY SIGN-IN ERRORS
//
// When sign-in fails, Firebase gives a short code such as
// "invalid-credential". On the web its own message is often just "Error",
// which helps nobody. This file turns each code into a clear sentence,
// in English and in Bahasa Indonesia.
// ---------------------------------------------------------------------------

String friendlyAuthMessage(String code) {
  switch (code) {
    // Newer Firebase projects give this one code for "no such account" AND
    // "wrong password", so nobody can guess which emails are registered.
    case 'invalid-credential':
    case 'invalid-login-credentials':
    case 'wrong-password':
    case 'user-not-found':
      return 'Wrong email or password. New here? Tap "Create an account" first.\n'
          'Email atau kata sandi salah. Belum punya akun? Tekan '
          '"Create an account" dulu.';
    case 'email-already-in-use':
      return 'This email already has an account. Tap "I already have an '
          'account" and sign in.\n'
          'Email ini sudah terdaftar. Tekan "I already have an account" '
          'lalu masuk.';
    case 'weak-password':
      return 'The password is too short. Use at least 6 characters.\n'
          'Kata sandi terlalu pendek. Pakai minimal 6 karakter.';
    case 'invalid-email':
    case 'missing-email':
      return 'That does not look like an email address, e.g. budi@contoh.com.\n'
          'Format email belum benar, contoh: budi@contoh.com.';
    case 'missing-password':
      return 'Please type a password.\n'
          'Kata sandi belum diisi.';
    case 'operation-not-allowed':
    case 'configuration-not-found':
      return 'Email/Password sign-in is not switched on in this Firebase '
          'project. Ask the lecturer (Authentication > Sign-in method).\n'
          'Login Email/Password belum diaktifkan di project Firebase ini. '
          'Hubungi dosen (Authentication > Sign-in method).';
    case 'network-request-failed':
      return 'No internet connection. Check the Wi-Fi and try again.\n'
          'Tidak ada koneksi internet. Periksa Wi-Fi lalu coba lagi.';
    case 'too-many-requests':
      return 'Too many tries. Wait a minute and try again.\n'
          'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.';
    case 'user-disabled':
      return 'This account has been switched off.\n'
          'Akun ini sudah dinonaktifkan.';
    case 'invalid-api-key':
    case 'api-key-not-valid':
    case 'app-not-authorized':
      return 'The Firebase settings in lib/firebase_options.dart are wrong. '
          'Copy them again from the Firebase console.\n'
          'Pengaturan Firebase di lib/firebase_options.dart salah. '
          'Salin ulang dari Firebase console.';
    default:
      return 'Sign-in did not work. Please try again.\n'
          'Gagal masuk. Silakan coba lagi.';
  }
}
