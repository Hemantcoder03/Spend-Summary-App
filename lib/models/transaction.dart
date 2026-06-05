class Transaction {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final DateTime date;
  final String categoryId;
  final String emoji;
  final bool isDebit;

  const Transaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    required this.categoryId,
    required this.emoji,
    required this.isDebit,
  });
}
