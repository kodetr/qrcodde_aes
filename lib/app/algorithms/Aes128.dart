import 'package:encrypt/encrypt.dart' as en;

// class AESEncryption {

//   final key = encrypt.Key.fromUtf8(_key); //Kunci harus berukuran 16 byte
//   final iv = encrypt.IV.fromUtf8(_iv); // IV harus berukuran 16 byte
//   // static final key = encrypt.Key.fromLength(32);
//   // static final iv = encrypt.IV.fromLength(16);
//   static final encrypter = encrypt.Encrypter(encrypt.AES(key));

//   encryptMsg(String text) => encrypter.encrypt(text, iv: iv);

//   decryptMsg(encrypt.Encrypted text) => encrypter.decrypt(text, iv: iv);

//   getCode(String encoded) => encrypt.Encrypted.fromBase16(encoded);
// }

class AES128 {
  static String encrypt(String plainText, String _key) {
    final key = en.Key.fromUtf8(_key); //Kunci harus berukuran 16 byte
    final iv = en.IV.fromLength(16); // IV harus berukuran 16 byte

    final encrypter = en.Encrypter(en.AES(key, mode: en.AESMode.cbc)); // Cipher
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base64;
  }

  static String decrypt(String cipherText, String _key) {
    final key = en.Key.fromUtf8(_key); //Kunci harus berukuran 16 byte
    final iv = en.IV.fromLength(16); // IV harus berukuran 16 byte

    final encrypter = en.Encrypter(en.AES(key, mode: en.AESMode.cbc)); // Cipher
    final encrypted = en.Encrypted.fromBase64(cipherText);
    final decrypted = encrypter.decrypt(encrypted, iv: iv);
    return decrypted;
  }
}
