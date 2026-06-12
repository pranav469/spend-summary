import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../app_theme.dart';
import '../data/mock_data.dart';
import '../model/model.dart';


class TransactionsList extends StatelessWidget {
  final int selectedCategoryIndex;

  const TransactionsList({super.key, required this.selectedCategoryIndex});

  List<Transaction> get _filtered {
    if (selectedCategoryIndex == 0) return MockData.transactions;
    final catName = MockData.categories[selectedCategoryIndex].name;
    return MockData.transactions
        .where((t) => t.category == catName)
        .toList();
  }

  Map<String, List<Transaction>> _group(List<Transaction> txns) {
    final map = <String, List<Transaction>>{};
    final fmt = DateFormat('EEEE, d MMM');
    for (final t in txns) {
      final key = fmt.format(t.date);
      map.putIfAbsent(key, () => []).add(t);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final txns = _filtered;
    final grouped = _group(txns);
    final days = grouped.keys.toList();

    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      itemCount: days.length,
      itemBuilder: (context, dayIndex) {
        final day = days[dayIndex];
        final dayTxns = grouped[day]!;

        return _DayGroup(
          day: day,
          transactions: dayTxns,
          isFirst: dayIndex == 0,
        );
      },
    );
  }
}

class _DayGroup extends StatelessWidget {
  final String day;
  final List<Transaction> transactions;
  final bool isFirst;

  const _DayGroup({
    required this.day,
    required this.transactions,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    final dailyTotal = transactions
        .where((t) => !t.isCredit)
        .fold(0.0, (sum, t) => sum + t.amount);
    final fmt = NumberFormat('#,##0.00');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isFirst) const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                day,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                  letterSpacing: 0.3,
                ),
              ),
              if (dailyTotal > 0)
                Text(
                  '₹${fmt.format(dailyTotal)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textMuted,
                  ),
                ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppTheme.textMuted.withOpacity(0.15),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (int i = 0; i < transactions.length; i++) ...[
                _TransactionTile(transaction: transactions[i]),
                if (i < transactions.length - 1)
                  Divider(
                    height: 1,
                    thickness: 0.5,
                    color: AppTheme.textMuted.withOpacity(0.15),
                    indent: 70,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _TransactionTile extends StatefulWidget {
  final Transaction transaction;

  const _TransactionTile({required this.transaction});

  @override
  State<_TransactionTile> createState() => _TransactionTileState();
}

class _TransactionTileState extends State<_TransactionTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _rippleController;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.transaction;
    final fmt = NumberFormat('#,##0.00');
    final timeFmt = DateFormat('h:mm a');

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: _pressed
            ? AppTheme.bgCardLight.withOpacity(0.8)
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _IconAvatar(
              icon: t.icon,
              color: t.iconColor,
              isCredit: t.isCredit,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.merchant,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      _CategoryBadge(category: t.category, color: t.iconColor),
                      if (t.subtitle != null) ...[
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            t.subtitle!,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppTheme.textMuted,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${t.isCredit ? "+" : "-"}₹${fmt.format(t.amount)}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: t.isCredit ? AppTheme.accentMint : AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  timeFmt.format(t.date),
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IconAvatar extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isCredit;

  const _IconAvatar({
    required this.icon,
    required this.color,
    this.isCredit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.15),
        border: Border.all(
          color: color.withOpacity(isCredit ? 0.5 : 0.2),
          width: isCredit ? 1.5 : 1,
        ),
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  final String category;
  final Color color;

  const _CategoryBadge({required this.category, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        category,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color.withOpacity(0.9),
        ),
      ),
    );
  }
}