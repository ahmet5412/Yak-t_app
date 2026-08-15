import 'package:flutter/material.dart';

import 'app_theme.dart';

class FuelCityScreen extends StatelessWidget {
  const FuelCityScreen({super.key});

  ColorScheme _colors(BuildContext context) => Theme.of(context).colorScheme;

  TextTheme _text(BuildContext context) => Theme.of(context).textTheme;

  TextStyle _heading(BuildContext context, TextStyle? style) {
    return (style ?? _text(context).titleMedium!).copyWith(
      fontWeight: FontWeight.w800,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = _colors(context);

    return Scaffold(
      backgroundColor: colors.surface,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Header(colors: colors, text: _text(context))),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 140),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _AveragesCard(
                  colors: colors,
                  text: _text(context),
                  heading: _heading,
                ),
                const SizedBox(height: 20),
                _UpcomingSection(
                  colors: colors,
                  text: _text(context),
                  heading: _heading,
                ),
                const SizedBox(height: 24),
                _DistrictsCard(
                  colors: colors,
                  text: _text(context),
                  heading: _heading,
                ),
                const SizedBox(height: 20),
                _NotificationPrompt(
                  colors: colors,
                  text: _text(context),
                  heading: _heading,
                ),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomAction(
        colors: colors,
        text: _text(context),
        heading: _heading,
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.colors,
    required this.text,
  });

  final ColorScheme colors;
  final TextTheme text;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colors.primary,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _HeaderButton(
                  onPressed: () => Navigator.maybePop(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.arrow_back, size: 19),
                      const SizedBox(width: 8),
                      Text(
                        'Karşılaştır',
                        style: text.labelLarge?.copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                _HeaderButton(
                  onPressed: () {},
                  circular: true,
                  child: const Icon(Icons.more_horiz, size: 22),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: colors.secondary,
                  foregroundColor: colors.onSecondary,
                  child: const Icon(Icons.location_on, size: 19),
                ),
                const SizedBox(width: 8),
                _Pill(
                  label: 'Benzin seçili',
                  background: colors.onPrimary.withValues(alpha: .12),
                  foreground: colors.onPrimary,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'İstanbul',
              style: text.displaySmall?.copyWith(
                color: colors.onPrimary,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 290),
              child: RichText(
                text: TextSpan(
                  style: text.bodySmall?.copyWith(
                    color: colors.onPrimary.withValues(alpha: .8),
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                  children: [
                    const TextSpan(text: 'Türkiye ortalamasının '),
                    TextSpan(
                      text: '0,31 TL üzerinde',
                      style: TextStyle(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: colors.onPrimary.withValues(alpha: .75),
                ),
                const SizedBox(width: 8),
                Text(
                  '14 Ağustos 2025 · 08:30 itibarıyla',
                  style: text.labelSmall?.copyWith(
                    color: colors.onPrimary.withValues(alpha: .75),
                    fontWeight: FontWeight.w700,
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

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.child,
    required this.onPressed,
    this.circular = false,
  });

  final Widget child;
  final VoidCallback onPressed;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(circular ? 24 : 16),
        child: Container(
          height: circular ? 40 : null,
          width: circular ? 40 : null,
          padding: circular
              ? EdgeInsets.zero
              : const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: Theme.of(context)
                .colorScheme
                .onPrimary
                .withValues(alpha: .12),
            borderRadius: BorderRadius.circular(circular ? 24 : 16),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _AveragesCard extends StatelessWidget {
  const _AveragesCard({
    required this.colors,
    required this.text,
    required this.heading,
  });

  final ColorScheme colors;
  final TextTheme text;
  final TextStyle Function(BuildContext, TextStyle?) heading;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      colors: colors,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Şehir ortalamaları', style: heading(context, text.titleMedium)),
                  const SizedBox(height: 4),
                  Text(
                    'KDV dahil litre fiyatı',
                    style: text.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              _Pill(
                label: 'Güncel',
                icon: Icons.check_circle_outline,
                background: colors.secondary,
                foreground: colors.onSecondary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _PriceTile(
                  icon: Icons.local_gas_station,
                  label: 'Benzin',
                  price: '57,42',
                  background: colors.tertiaryContainer,
                  foreground: colors.onTertiaryContainer,
                  colors: colors,
                  text: text,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PriceTile(
                  icon: Icons.local_shipping,
                  label: 'Motorin',
                  price: '55,86',
                  background: colors.secondary,
                  foreground: colors.primary,
                  colors: colors,
                  text: text,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PriceTile(
                  icon: Icons.local_fire_department,
                  label: 'LPG',
                  price: '27,18',
                  background: colors.surfaceContainerHighest,
                  foreground: colors.tertiary,
                  colors: colors,
                  text: text,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PriceTile extends StatelessWidget {
  const _PriceTile({
    required this.icon,
    required this.label,
    required this.price,
    required this.background,
    required this.foreground,
    required this.colors,
    required this.text,
  });

  final IconData icon;
  final String label;
  final String price;
  final Color background;
  final Color foreground;
  final ColorScheme colors;
  final TextTheme text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: foreground),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: text.labelSmall?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            price,
            style: text.titleLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'TL/L',
            style: text.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingSection extends StatelessWidget {
  const _UpcomingSection({
    required this.colors,
    required this.text,
    required this.heading,
  });

  final ColorScheme colors;
  final TextTheme text;
  final TextStyle Function(BuildContext, TextStyle?) heading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Yaklaşan etkiler', style: heading(context, text.titleLarge)),
                  const SizedBox(height: 4),
                  Text(
                    'İstanbul için beklenen değişiklikler',
                    style: text.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 18,
              backgroundColor: colors.tertiary,
              foregroundColor: colors.onTertiary,
              child: const Icon(Icons.calendar_month, size: 19),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ChangeCard(
          colors: colors,
          text: text,
          heading: heading,
          icon: Icons.local_gas_station,
          title: 'Benzin',
          date: '15 Ağustos · Cuma',
          status: 'Artış',
          amount: '+1,24',
          isIncrease: true,
        ),
        const SizedBox(height: 12),
        _ChangeCard(
          colors: colors,
          text: text,
          heading: heading,
          icon: Icons.local_shipping,
          title: 'Motorin',
          date: '16 Ağustos · Cumartesi',
          status: 'İndirim',
          amount: '−0,78',
          isIncrease: false,
        ),
      ],
    );
  }
}

class _ChangeCard extends StatelessWidget {
  const _ChangeCard({
    required this.colors,
    required this.text,
    required this.heading,
    required this.icon,
    required this.title,
    required this.date,
    required this.status,
    required this.amount,
    required this.isIncrease,
  });

  final ColorScheme colors;
  final TextTheme text;
  final TextStyle Function(BuildContext, TextStyle?) heading;
  final IconData icon;
  final String title;
  final String date;
  final String status;
  final String amount;
  final bool isIncrease;

  @override
  Widget build(BuildContext context) {
    final tone = isIncrease ? colors.error : colors.primary;
    final iconBackground =
        isIncrease ? colors.tertiaryContainer : colors.secondary;

    return _CardSurface(
      colors: colors,
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: iconBackground,
                foregroundColor: tone,
                child: Icon(icon, size: 21),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: heading(context, text.titleSmall)),
                    const SizedBox(height: 3),
                    Text(
                      date,
                      style: text.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              _Pill(
                label: status,
                icon: isIncrease ? Icons.arrow_upward : Icons.arrow_downward,
                background: isIncrease
                    ? colors.errorContainer
                    : colors.secondary,
                foreground: tone,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  'Beklenen değişim',
                  style: text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                amount,
                style: text.headlineSmall?.copyWith(
                  color: tone,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  'TL/L',
                  style: text.labelSmall?.copyWith(
                    color: tone,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DistrictsCard extends StatelessWidget {
  const _DistrictsCard({
    required this.colors,
    required this.text,
    required this.heading,
  });

  final ColorScheme colors;
  final TextTheme text;
  final TextStyle Function(BuildContext, TextStyle?) heading;

  @override
  Widget build(BuildContext context) {
    const districts = [
      ('Kadıköy', '24 istasyon', '57,59'),
      ('Üsküdar', '18 istasyon', '57,45'),
      ('Esenyurt', '21 istasyon', '57,18'),
    ];

    return _CardSurface(
      colors: colors,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('İlçe örnekleri', style: heading(context, text.titleLarge)),
                    const SizedBox(height: 4),
                    Text(
                      'Benzin · seçili istasyonlardan',
                      style: text.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              _Pill(
                label: 'Yaklaşık aralık',
                background: colors.surfaceContainerHighest,
                foreground: colors.onSurfaceVariant,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...List.generate(districts.length, (index) {
            final district = districts[index];
            return Container(
              padding: EdgeInsets.only(
                top: index == 0 ? 0 : 12,
                bottom: index == districts.length - 1 ? 0 : 12,
              ),
              decoration: index == 0
                  ? null
                  : BoxDecoration(
                      border: Border(
                        top: BorderSide(color: colors.outlineVariant),
                      ),
                    ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: colors.secondary,
                    foregroundColor: colors.primary,
                    child: const Icon(Icons.location_on, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          district.$1,
                          style: text.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          district.$2,
                          style: text.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        district.$3,
                        style: text.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'TL/L',
                        style: text.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _NotificationPrompt extends StatelessWidget {
  const _NotificationPrompt({
    required this.colors,
    required this.text,
    required this.heading,
  });

  final ColorScheme colors;
  final TextTheme text;
  final TextStyle Function(BuildContext, TextStyle?) heading;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: colors.surface,
            foregroundColor: colors.primary,
            child: const Icon(Icons.notifications_active, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fiyat değişince haberin olsun',
                  style: heading(context, text.titleSmall)?.copyWith(
                    color: colors.onSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "İstanbul'daki benzin fiyatlarını takip edelim, önemli değişiklikleri sana bildirelim.",
                  style: text.bodySmall?.copyWith(
                    color: colors.onSecondary.withValues(alpha: .75),
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomAction extends StatelessWidget {
  const _BottomAction({
    required this.colors,
    required this.text,
    required this.heading,
  });

  final ColorScheme colors;
  final TextTheme text;
  final TextStyle Function(BuildContext, TextStyle?) heading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colors.surface.withValues(alpha: .96),
      elevation: 10,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: SizedBox(
          height: 56,
          child: FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.notifications_none, size: 21),
                const SizedBox(width: 8),
                Text(
                  'Bu şehir için uyarı al',
                  style: heading(context, text.titleSmall)?.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.arrow_forward, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardSurface extends StatelessWidget {
  const _CardSurface({
    required this.colors,
    required this.child,
  });

  final ColorScheme colors;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: .06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
    this.compact = false,
  });

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 10,
        vertical: compact ? 6 : 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 13 : 14, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}