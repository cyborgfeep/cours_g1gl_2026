class Transaction {
  String title;
  DateTime tDate;
  int amount;
  TransactionType type;
  Transaction({
    required this.title,
    required this.tDate,
    required this.amount,
    required this.type,
  });

  static List<Transaction> transList = [
    Transaction(
      title: 'Mamadou 771234567',
      tDate: DateTime.now(),
      amount: 10000,
      type: TransactionType.envoi,
    ),
    Transaction(
      title: 'Fallou 771234567',
      tDate: DateTime.now(),
      amount: 50000,
      type: TransactionType.reception,
    ),
    Transaction(
      title: 'Retrait',
      tDate: DateTime.now(),
      amount: 100000,
      type: TransactionType.retrait,
    ),
    Transaction(
      title: 'Depot',
      tDate: DateTime.now(),
      amount: 25000,
      type: TransactionType.depot,
    ),
    Transaction(
      title: 'Canal +',
      tDate: DateTime.now(),
      amount: 10000,
      type: TransactionType.paiement,
    ),
  ];
}

enum TransactionType { retrait, depot, envoi, reception, paiement }
