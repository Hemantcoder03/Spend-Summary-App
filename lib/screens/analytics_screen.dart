import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/app_theme.dart';
import '../data/mock_data.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _anim;
  int _selectedPeriodIndex = 1;
  final List<String> _periods = ['Week', 'Month', '3 Months', 'Year'];

  final List<_MonthData> _monthlyData = [
    _MonthData('Jan', 3100),
    _MonthData('Feb', 2850),
    _MonthData('Mar', 3600),
    _MonthData('Apr', 3200),
    _MonthData('May', 3812),
    _MonthData('Jun', 4287),
  ];

  final List<_WeekData> _weekData = [
    _WeekData('Mon', 580, 320),
    _WeekData('Tue', 420, 180),
    _WeekData('Wed', 760, 250),
    _WeekData('Thu', 310, 410),
    _WeekData('Fri', 890, 560),
    _WeekData('Sat', 1240, 200),
    _WeekData('Sun', 650, 130),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _anim = CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppTheme.bgDark,
          pinned: true,
          title: const Text(
            'Analytics',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.w800),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.ios_share_rounded, color: AppTheme.textSecondary),
              onPressed: () {},
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPeriodSelector(),
                const SizedBox(height: 24),
                _buildMonthlyBarChart(),
                const SizedBox(height: 24),
                _buildWeeklyComparison(),
                const SizedBox(height: 24),
                _buildTopSpendingCategories(),
                const SizedBox(height: 24),
                _buildInsightCards(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.surface2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: _periods.asMap().entries.map((e) {
          final isActive = e.key == _selectedPeriodIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedPeriodIndex = e.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: isActive ? AppTheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  e.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isActive ? Colors.white : AppTheme.textMuted,
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMonthlyBarChart() {
    final maxVal = _monthlyData.map((d) => d.amount).reduce(math.max);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface1,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.surface3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Monthly Spend',
                style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.danger.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '↑ 12.5%',
                  style: TextStyle(color: AppTheme.danger, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 160,
            child: AnimatedBuilder(
              animation: _anim,
              builder: (context, _) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _monthlyData.asMap().entries.map((entry) {
                    final i = entry.key;
                    final d = entry.value;
                    final isLast = i == _monthlyData.length - 1;
                    final heightFactor = (d.amount / maxVal) * _anim.value;

                    return SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (isLast)
                            Container(
                              margin: const EdgeInsets.only(bottom: 4),
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppTheme.primary,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '₹${(d.amount / 1000).toStringAsFixed(1)}k',
                                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
                              ),
                            ),
                          Container(
                            width: 32,
                            height: 120 * heightFactor,
                            decoration: BoxDecoration(
                              gradient: isLast
                                  ? AppTheme.heroGradient
                                  : LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [AppTheme.surface3, AppTheme.surface2],
                                    ),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: isLast
                                  ? [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))]
                                  : [],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            d.month,
                            style: TextStyle(
                              color: isLast ? AppTheme.primary : AppTheme.textMuted,
                              fontSize: 11,
                              fontWeight: isLast ? FontWeight.w700 : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyComparison() {
    final maxVal = _weekData.map((d) => d.expense + d.income).reduce(math.max).toDouble();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface1,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.surface3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'This Week',
                style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
              ),
              Row(
                children: [
                  _buildLegendDot(AppTheme.primary, 'Expense'),
                  const SizedBox(width: 12),
                  _buildLegendDot(AppTheme.success, 'Income'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: AnimatedBuilder(
              animation: _anim,
              builder: (context, _) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _weekData.map((d) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: 14,
                              height: (d.expense / maxVal * 80) * _anim.value,
                              decoration: BoxDecoration(
                                color: AppTheme.primary.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 2),
                            Container(
                              width: 14,
                              height: (d.income / maxVal * 80) * _anim.value,
                              decoration: BoxDecoration(
                                color: AppTheme.success.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(d.day, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                      ],
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendDot(Color color, String label) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
      ],
    );
  }

  Widget _buildTopSpendingCategories() {
    final categories = MockData.categories;
    final sorted = [...categories]..sort((a, b) => b.amount.compareTo(a.amount));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Top Categories',
          style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        ...sorted.take(5).map((cat) {
          return AnimatedBuilder(
            animation: _anim,
            builder: (context, _) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surface1,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.surface3),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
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
                              Text('₹${cat.amount.toStringAsFixed(0)}',
                                  style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: cat.percentage * _anim.value,
                              backgroundColor: AppTheme.surface3,
                              valueColor: AlwaysStoppedAnimation<Color>(cat.color),
                              minHeight: 5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${(cat.percentage * 100).toStringAsFixed(0)}% of budget',
                            style: TextStyle(
                              color: cat.isOverBudget ? AppTheme.danger : AppTheme.textMuted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ],
    );
  }

  Widget _buildInsightCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Insights',
          style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildInsightCard('🔥', 'Highest Day', 'Saturday', '₹1,240', AppTheme.danger)),
            const SizedBox(width: 12),
            Expanded(child: _buildInsightCard('💎', 'Avg/Day', 'Daily avg', '₹138', AppTheme.primary)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildInsightCard('📈', 'Most Spent', 'Travel', '28.9%', AppTheme.warning)),
            const SizedBox(width: 12),
            Expanded(child: _buildInsightCard('✅', 'Under Budget', '5 of 7 cats', 'On track', AppTheme.success)),
          ],
        ),
      ],
    );
  }

  Widget _buildInsightCard(String emoji, String label, String sublabel, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface1,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.surface3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 22)),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w800)),
          Text(sublabel, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}

class _MonthData {
  final String month;
  final double amount;
  _MonthData(this.month, this.amount);
}

class _WeekData {
  final String day;
  final double expense;
  final double income;
  _WeekData(this.day, this.expense, this.income);
}
