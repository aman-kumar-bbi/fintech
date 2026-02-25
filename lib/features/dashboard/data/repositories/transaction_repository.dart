import '../models/transaction_model.dart';
import '../services/transaction_service.dart';

class TransactionRepository {
  final TransactionService service;

  TransactionRepository(this.service);

  Future<List<TransactionModel>> getTransactions() async {
    final data = await service.fetchTransactions();

    return data
        .take(15)
        .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
