import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;

import '../app_theme.dart';
import '../data/mock_data.dart';


class SpendHeaderCard extends StatefulWidget {
  const SpendHeaderCard({super.key});

  @override
  State<SpendHeaderCard> createState() => _SpendHeaderCardState();
}

class _SpendHeaderCardState extends State<SpendHeaderCard>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnim;
  late Animation<double> _countAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _countAnim = Tween<double>(begin: 0, end: MockData.monthlySpend).animate(
      CurvedAnimation(
        parent: AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))
          ..forward(),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pct = MockData.percentChange;
    final isUp = pct > 0;
    final fmt = NumberFormat('#,##0.00');

    return AnimatedBuilder(
      animation: _pulseAnim,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF1A3050),
                const Color(0xFF0F2236),
                const Color(0xFF0D1B2A),
              ],
            ),
            border: Border.all(
              color: AppTheme.accentMint.withOpacity(0.15 + _pulseAnim.value * 0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accentMint.withOpacity(0.08 + _pulseAnim.value * 0.06),
                blurRadius: 40,
                spreadRadius: 0,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background radial glow
              Positioned(
                top: -30,
                right: -20,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.accentMint.withOpacity(0.08 + _pulseAnim.value * 0.04),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'JUNE 2025',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.accentMint.withOpacity(0.8),
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Monthly Spend',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        _ChangeChip(isUp: isUp, pct: pct),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            '₹',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          fmt.format(MockData.monthlySpend),
                          style: const TextStyle(
                            fontSize: 46,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textPrimary,
                            letterSpacing: -2,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isUp
                          ? '↑ ₹${fmt.format(MockData.monthlySpend - MockData.lastMonthSpend)} more than last month'
                          : '↓ ₹${fmt.format(MockData.lastMonthSpend - MockData.monthlySpend)} less than last month',
                      style: TextStyle(
                        fontSize: 13,
                        color: isUp
                            ? AppTheme.accentCoral.withOpacity(0.9)
                            : AppTheme.accentMint.withOpacity(0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _SpendProgressBar(
                      spent: MockData.monthlySpend,
                      budget: 5000,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${((MockData.monthlySpend / 5000) * 100).toStringAsFixed(0)}% of ₹5,000 budget',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        Text(
                          '₹${fmt.format(5000 - MockData.monthlySpend)} left',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.accentMint,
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
        );
      },
    );
  }
}

class _ChangeChip extends StatelessWidget {
  final bool isUp;
  final double pct;

  const _ChangeChip({required this.isUp, required this.pct});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: (isUp ? AppTheme.accentCoral : AppTheme.accentMint).withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: (isUp ? AppTheme.accentCoral : AppTheme.accentMint).withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUp ? Icons.trending_up_rounded : Icons.trending_down_rounded,
            size: 14,
            color: isUp ? AppTheme.accentCoral : AppTheme.accentMint,
          ),
          const SizedBox(width: 4),
          Text(
            '${isUp ? "+" : ""}${pct.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: isUp ? AppTheme.accentCoral : AppTheme.accentMint,
            ),
          ),
        ],
      ),
    );
  }
}

class _SpendProgressBar extends StatefulWidget {
  final double spent;
  final double budget;

  const _SpendProgressBar({required this.spent, required this.budget});

  @override
  State<_SpendProgressBar> createState() => _SpendProgressBarState();
}

class _SpendProgressBarState extends State<_SpendProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _anim = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = (widget.spent / widget.budget).clamp(0.0, 1.0);
    final isOver = widget.spent > widget.budget;

    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Container(
                  height: 6,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.textMuted.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Container(
                  height: 6,
                  width: constraints.maxWidth * ratio * _anim.value,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isOver
                          ? [AppTheme.accentCoral, const Color(0xFFFF9A5C)]
                          : [AppTheme.accentMint, const Color(0xFF00B8A5)],
                    ),
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [
                      BoxShadow(
                        color: (isOver ? AppTheme.accentCoral : AppTheme.accentMint)
                            .withOpacity(0.5),
                        blurRadius: 6,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}