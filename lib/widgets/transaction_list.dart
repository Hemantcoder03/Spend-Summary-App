import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class TransactionList extends StatefulWidget {
  const TransactionList({super.key});

  @override
  State<TransactionList> createState() => _TransactionListState();
}

class _TransactionListState extends State<TransactionList> {
  final List<String> _filters = ['All', 'Food', 'Travel', 'Shopping', 'Bills', 'Health'];
  int _activeFilter = 0;

  List<Transaction> get _filteredTransactions {
    final all = MockData.transactions;
    if (_activeFilter == 0) return all;
    final filterMap = {
      1: 'food',
      2: 'travel',
      3: 'shopping',
      4: 'bills',
      5: 'health',
    };
    final id = filterMap[_activeFilter];
    return all.where((t) => t.categoryId == id).toList();
  }

  @override
  Widget build(BuildContext context) {
    final transactions = _filteredTransactions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Transactions',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${transactions.length} items',
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.tune_rounded, color: AppTheme.primaryLight),
              ),
            ],
          ),
        ),

        // Filter chips
        SizedBox(
          height: 36,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20, right: 8),
            itemCount: _filters.length,
            itemBuilder: (context, index) {
              final isActive = _activeFilter == index;
              return GestureDetector(
                onTap: () => setState(() => _activeFilter = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isActive ? AppTheme.primary : AppTheme.surface2,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isActive ? AppTheme.primary : AppTheme.surface3,
                    ),
                  ),
                  child: Text(
                    _filters[index],
                    style: TextStyle(
                      color: isActive ? Colors.white : AppTheme.textSecondary,
                      fontSize: 13,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // Transactions
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: transactions.length,
          itemBuilder: (context, index) {
            final tx = transactions[index];
            final prevTx = index > 0 ? transactions[index - 1] : null;
            final showDateHeader = prevTx == null ||
                !_isSameDay(prevTx.date, tx.date);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showDateHeader) _buildDateHeader(tx.date),
                _TransactionTile(transaction: tx),
              ],
            );
          },
        ),

        const SizedBox(height: 100), // bottom padding for FAB
      ],
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Widget _buildDateHeader(DateTime date) {
    final now = DateTime.now();
    String label;
    if (_isSameDay(date, now)) {
      label = 'Today';
    } else if (_isSameDay(date, now.subtract(const Duration(days: 1)))) {
      label = 'Yesterday';
    } else {
      label = DateFormat('EEE, d MMM').format(date);
    }

    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          color: AppTheme.textMuted,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const _TransactionTile({required this.transaction});

  Color get _categoryColor {
    final cat = MockData.categories.firstWhere(
      (c) => c.id == transaction.categoryId,
      orElse: () => MockData.categories.first,
    );
    return cat.color;
  }

  Color get _lightCategoryColor {
    final cat = MockData.categories.firstWhere(
      (c) => c.id == transaction.categoryId,
      orElse: () => MockData.categories.first,
    );
    return cat.lightColor;
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,##,###', 'en_IN');
    final timeFormatter = DateFormat('h:mm a');
    final color = _categoryColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surface1,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.surface3, width: 1),
      ),
      child: Row(
        children: [
          // Emoji Icon
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              transaction.emoji,
              style: const TextStyle(fontSize: 20),
            ),
          ),

          const SizedBox(width: 14),

          // Title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  transaction.subtitle,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Amount
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${transaction.isDebit ? '-' : '+'}₹${formatter.format(transaction.amount.toInt())}',
                style: TextStyle(
                  color: transaction.isDebit ? AppTheme.textPrimary : AppTheme.success,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _categoryLabel,
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String get _categoryLabel {
    final cat = MockData.categories.firstWhere(
      (c) => c.id == transaction.categoryId,
      orElse: () => MockData.categories.first,
    );
    return cat.name;
  }
}
