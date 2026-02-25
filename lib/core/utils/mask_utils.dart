class MaskUtils {
  static String maskAccountNumber(String accountNumber) {
    return "****${accountNumber.substring(accountNumber.length - 4)}";
  }
}
