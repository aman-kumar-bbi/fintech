class TransactionModel {
  final int id;
  final String description;
  final double amount;
  final DateTime date;
  final bool isCredit;

  TransactionModel({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
    required this.isCredit,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    // Generate mock credit/debit using id (since API is placeholder)
    final bool credit = json['id'] % 2 == 0;
    final double amt = credit ? json['id'] * 120.0 : -(json['id'] * 75.0);

    return TransactionModel(
      id: json['id'],
      description: json['title'] ?? "Transaction",
      amount: amt,
      date: DateTime.now().subtract(Duration(days: json['id'])),
      isCredit: credit,
    );
  }
}
