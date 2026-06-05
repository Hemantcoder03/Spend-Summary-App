import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _anim = CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  double get _totalBudget =>
      MockData.categories.fold(0, (sum, c) => sum + c.budget);
  double get _totalSpent =>
      MockData.categories.fold(0, (sum, c) => sum + c.amount);
  double get _remaining => _totalBudget - _totalSpent;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppTheme.bgDark,
          pinned: true,
          title: const Text(
            'Budget',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.w800),
          ),
          actions: [
            TextButton.icon(
              onPressed: _showEditBudgetDialog,
              icon: const Icon(Icons.edit_rounded, color: AppTheme.primaryLight, size: 16),
              label: const Text('Edit', style: TextStyle(color: AppTheme.primaryLight, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildOverviewCard(),
                const SizedBox(height: 24),
                _buildBudgetRingCard(),
                const SizedBox(height: 24),
                _buildCategoryBudgets(),
                const SizedBox(height: 24),
                _buildTipsCard(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewCard() {
    return Row(
      children: [
        Expanded(
          child: _buildOverviewTile(
            emoji: '💰',
            label: 'Budget',
            value: '₹${_totalBudget.toInt()}',
            color: AppTheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildOverviewTile(
            emoji: '💸',
            label: 'Spent',
            value: '₹${_totalSpent.toInt()}',
            color: AppTheme.danger,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildOverviewTile(
            emoji: '🏦',
            label: 'Left',
            value: '₹${_remaining.toInt()}',
            color: _remaining > 0 ? AppTheme.success : AppTheme.danger,
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewTile({
    required String emoji,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface1,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.surface3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 10),
          Text(value,
              style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.w800),
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildBudgetRingCard() {
    final percentage = _totalSpent / _totalBudget;
    final isOver = percentage > 1;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: isOver
            ? LinearGradient(
                colors: [AppTheme.danger.withOpacity(0.1), AppTheme.surface1],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isOver ? AppTheme.danger.withOpacity(0.3) : AppTheme.surface3),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'Monthly Budget Progress',
                style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isOver ? AppTheme.danger.withOpacity(0.15) : AppTheme.success.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isOver ? 'OVER BUDGET' : 'ON TRACK',
                  style: TextStyle(
                    color: isOver ? AppTheme.danger : AppTheme.success,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AnimatedBuilder(
            animation: _anim,
            builder: (context, _) {
              return Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 160,
                        height: 160,
                        child: CircularProgressIndicator(
                          value: (percentage * _anim.value).clamp(0, 1),
                          backgroundColor: AppTheme.surface3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isOver ? AppTheme.danger : AppTheme.primary,
                          ),
                          strokeWidth: 14,
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${(percentage * 100).toStringAsFixed(0)}%',
                            style: TextStyle(
                              color: isOver ? AppTheme.danger : AppTheme.textPrimary,
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1,
                            ),
                          ),
                          const Text('used', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    isOver
                        ? '₹${(_totalSpent - _totalBudget).toStringAsFixed(0)} over budget!'
                        : '₹${_remaining.toStringAsFixed(0)} remaining this month',
                    style: TextStyle(
                      color: isOver ? AppTheme.danger : AppTheme.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBudgets() {
    final categories = MockData.categories;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Category Budgets',
              style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w700),
            ),
            Text(
              '${categories.where((c) => c.isOverBudget).length} over budget',
              style: const TextStyle(color: AppTheme.danger, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...categories.map((cat) => _buildCategoryBudgetRow(cat)),
      ],
    );
  }

  Widget _buildCategoryBudgetRow(dynamic cat) {
    final isOver = cat.isOverBudget;

    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) {
        return GestureDetector(
          onTap: () => _showCategoryDetail(cat),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface1,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isOver ? AppTheme.danger.withOpacity(0.3) : AppTheme.surface3,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: cat.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(cat.emoji, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(cat.name,
                              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
                          Row(
                            children: [
                              Text(
                                '₹${cat.amount.toInt()}',
                                style: TextStyle(
                                  color: isOver ? AppTheme.danger : AppTheme.textPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                ' / ₹${cat.budget.toInt()}',
                                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: (cat.percentage * _anim.value).clamp(0.0, 1.0),
                          backgroundColor: AppTheme.surface3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isOver ? AppTheme.danger : cat.color,
                          ),
                          minHeight: 7,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isOver
                                ? '₹${(cat.amount - cat.budget).toInt()} over!'
                                : '₹${(cat.budget - cat.amount).toInt()} left',
                            style: TextStyle(
                              color: isOver ? AppTheme.danger : AppTheme.textMuted,
                              fontSize: 11,
                              fontWeight: isOver ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                          Text(
                            '${(cat.percentage * 100).toStringAsFixed(0)}%',
                            style: TextStyle(
                              color: isOver ? AppTheme.danger : AppTheme.textMuted,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTipsCard() {
    final tips = [
      ('🎯', 'You\'re ₹712 away from hitting your travel budget'),
      ('💡', 'Food spending is 93% of budget — consider meal prepping'),
      ('✨', 'Great job keeping health spending on track!'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primary.withOpacity(0.1), AppTheme.surface1],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('🧠', style: TextStyle(fontSize: 20)),
              SizedBox(width: 8),
              Text(
                'Smart Tips',
                style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...tips.map((tip) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tip.$1, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tip.$2,
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  void _showEditBudgetDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(color: AppTheme.surface3, borderRadius: BorderRadius.circular(2)),
              alignment: Alignment.center,
            ),
            const Text('Edit Budget', style: TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            const Text('Budget editing coming soon!', style: TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showCategoryDetail(dynamic cat) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(color: AppTheme.surface3, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: cat.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text(cat.emoji, style: const TextStyle(fontSize: 26)),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(cat.name, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.w700)),
                    Text(cat.isOverBudget ? '⚠️ Over budget' : '✅ Within budget',
                        style: TextStyle(color: cat.isOverBudget ? AppTheme.danger : AppTheme.success, fontSize: 13)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildDetailRow('Spent', '₹${cat.amount.toStringAsFixed(2)}'),
            _buildDetailRow('Budget', '₹${cat.budget.toStringAsFixed(2)}'),
            _buildDetailRow(
              'Remaining',
              '₹${(cat.budget - cat.amount).abs().toStringAsFixed(2)}',
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14)),
          Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
