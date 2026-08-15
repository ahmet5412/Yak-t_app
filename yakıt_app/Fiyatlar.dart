import 'package:flutter/material.dart';
import 'theme.dart';

class FuelPricesScreen extends StatefulWidget {
  const FuelPricesScreen({super.key});

  @override
  State<FuelPricesScreen> createState() => _FuelPricesScreenState();
}

class _FuelPricesScreenState extends State<FuelPricesScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _Header(colors: colors)),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 140),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _AveragePricesCard(colors: colors),
                      const SizedBox(height: 16),
                      _DiscountBanner(colors: colors),
                      const SizedBox(height: 24),
                      _UpcomingChanges(colors: colors),
                      const SizedBox(height: 20),
                      _CityRanking(colors: colors),
                    ]),
                  ),
                ),
              ],
            ),
            Positioned(
              right: 16,
              bottom: 94,
              child: _ChangeCityButton(colors: colors),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _BottomNavigation(
                colors: colors,
                selectedIndex: _selectedTab,
                onSelected: (index) => setState(() => _selectedTab = index),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      color: colors.primary,
      padding: const EdgeInsets.fromLTRB(20, 48, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _HeaderButton(
                onPressed: () {},
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on_outlined, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'İstanbul',
                      style: textTheme.labelLarge?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.keyboard_arrow_down, size: 17),
                  ],
                ),
              ),
              _HeaderButton(
                onPressed: () {},
                circular: true,
                child: const Icon(Icons.notifications_none, size: 21),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Ortalama pompa fiyatları',
            style: textTheme.bodySmall?.copyWith(
              color: colors.onPrimary.withValues(alpha: .75),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Bugünün fiyatları',
            style: textTheme.headlineMedium?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.w900,
              letterSpacing: -.5,
            ),
          ),
          const SizedBox(height: 12),
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.onPrimary.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 8, color: colors.tertiary),
                  const SizedBox(width: 8),
                  Text(
                    '14 Ağustos, 08:30 güncellendi',
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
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
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.onPrimary.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(circular ? 24 : 12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(circular ? 24 : 12),
        child: SizedBox(
          height: circular ? 40 : null,
          width: circular ? 40 : null,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: circular ? 0 : 12,
              vertical: circular ? 0 : 9,
            ),
            child: Center(
              child: IconTheme(
                data: IconThemeData(color: colors.onPrimary),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AveragePricesCard extends StatelessWidget {
  const _AveragePricesCard({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return _Card(
      colors: colors,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _SectionTitle(
                title: 'İstanbul ortalaması',
                subtitle: 'Litre fiyatı · KDV dahil',
              ),
              _StatusChip(
                colors: colors,
                icon: Icons.check_circle_outline,
                label: 'Güncel',
              ),
            ],
          ),
          const Divider(height: 24),
          _PriceRow(
            colors: colors,
            icon: Icons.local_gas_station_outlined,
            title: 'Benzin',
            value: '57,42',
            status: 'Değişiklik yok',
            iconBackground: colors.tertiary.withValues(alpha: .18),
            iconColor: colors.tertiary,
          ),
          _PriceRow(
            colors: colors,
            icon: Icons.local_shipping_outlined,
            title: 'Motorin',
            value: '55,86',
            status: 'Yarın indirim',
            statusIcon: Icons.arrow_downward,
            iconBackground: colors.secondary,
            iconColor: colors.primary,
          ),
          _PriceRow(
            colors: colors,
            icon: Icons.local_fire_department_outlined,
            title: 'LPG',
            value: '27,18',
            status: 'Değişiklik yok',
            iconBackground: colors.secondary.withValues(alpha: .65),
            iconColor: colors.primary,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.colors,
    required this.icon,
    required this.title,
    required this.value,
    required this.status,
    required this.iconBackground,
    required this.iconColor,
    this.statusIcon,
    this.isLast = false,
  });

  final ColorScheme colors;
  final IconData icon;
  final String title;
  final String value;
  final String status;
  final Color iconBackground;
  final Color iconColor;
  final IconData? statusIcon;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.only(top: 16, bottom: isLast ? 0 : 16),
      decoration: isLast
          ? null
          : BoxDecoration(
              border: Border(bottom: BorderSide(color: colors.outlineVariant)),
            ),
      child: Row(
        children: [
          _FuelIcon(
            icon: icon,
            background: iconBackground,
            foreground: iconColor,
            size: 44,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                _StatusChip(
                  colors: colors,
                  icon: statusIcon,
                  label: status,
                  compact: true,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -.6,
                ),
              ),
              Text(
                'TL/L',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DiscountBanner extends StatelessWidget {
  const _DiscountBanner({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.tertiary,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: colors.onTertiary.withValues(alpha: .6),
                  foregroundColor: colors.onTertiary,
                  child: const Icon(Icons.percent, size: 21),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Motorinde indirim bekleniyor',
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.onTertiary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '16 Ağustos Cumartesi · −0,78 TL/L',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onTertiary.withValues(alpha: .75),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: colors.onTertiary.withValues(alpha: .2),
                border: Border(
                  top: BorderSide(color: colors.onTertiary.withValues(alpha: .15)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Takvimde gör',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onTertiary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: colors.onTertiary, size: 19),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingChanges extends StatelessWidget {
  const _UpcomingChanges({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Yaklaşan değişiklikler',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            TextButton.icon(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: colors.primary,
                padding: EdgeInsets.zero,
              ),
              icon: const Icon(Icons.chevron_right, size: 18),
              label: const Text('Tümü'),
              iconAlignment: IconAlignment.end,
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 190,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _ChangeCard(
                colors: colors,
                title: 'Benzin',
                change: '+1,24 TL/L',
                date: '15 Ağustos · Cuma',
                icon: Icons.local_gas_station_outlined,
                iconColor: colors.tertiary,
                direction: Icons.arrow_upward,
                positive: false,
              ),
              _ChangeCard(
                colors: colors,
                title: 'LPG',
                change: '+0,35 TL/L',
                date: '19 Ağustos · Salı',
                icon: Icons.local_fire_department_outlined,
                iconColor: colors.primary,
                direction: Icons.arrow_upward,
                positive: false,
              ),
              _ChangeCard(
                colors: colors,
                title: 'Motorin',
                change: '−0,78 TL/L',
                date: '16 Ağustos · Ctesi',
                icon: Icons.local_shipping_outlined,
                iconColor: colors.primary,
                direction: Icons.arrow_downward,
                positive: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChangeCard extends StatelessWidget {
  const _ChangeCard({
    required this.colors,
    required this.title,
    required this.change,
    required this.date,
    required this.icon,
    required this.iconColor,
    required this.direction,
    required this.positive,
  });

  final ColorScheme colors;
  final String title;
  final String change;
  final String date;
  final IconData icon;
  final Color iconColor;
  final IconData direction;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final changeColor = positive ? colors.primary : colors.error;

    return Container(
      width: 176,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, 2),
            color: Color.fromRGBO(0, 0, 0, .04),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _FuelIcon(
                icon: icon,
                background: iconColor.withValues(alpha: .15),
                foreground: iconColor,
                size: 36,
              ),
              _StatusChip(
                colors: colors,
                icon: direction,
                label: positive ? 'İndirim' : 'Artış',
                color: changeColor,
                compact: true,
              ),
            ],
          ),
          const Spacer(),
          Text(title, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 3),
          Text(
            change,
            style: textTheme.titleMedium?.copyWith(
              color: changeColor,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            date,
            style: textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CityRanking extends StatelessWidget {
  const _CityRanking({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return _Card(
      colors: colors,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _SectionTitle(
                title: 'Şehirler ne durumda?',
                subtitle: 'Benzin ortalaması',
              ),
              CircleAvatar(
                radius: 18,
                backgroundColor: colors.secondary,
                foregroundColor: colors.primary,
                child: const Icon(Icons.north_east, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _CityRow(colors: colors, rank: 1, city: 'İstanbul', price: '57,42', highlighted: true),
          _CityRow(colors: colors, rank: 2, city: 'Ankara', price: '57,18'),
          _CityRow(colors: colors, rank: 3, city: 'İzmir', price: '57,63'),
        ],
      ),
    );
  }
}

class _CityRow extends StatelessWidget {
  const _CityRow({
    required this.colors,
    required this.rank,
    required this.city,
    required this.price,
    this.highlighted = false,
  });

  final ColorScheme colors;
  final int rank;
  final String city;
  final String price;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlighted ? colors.secondary : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: highlighted ? colors.primary : colors.surfaceContainerHighest,
            foregroundColor: highlighted ? colors.onPrimary : colors.onSurfaceVariant,
            child: Text('$rank', style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(city, style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800))),
          Text(price, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(width: 5),
          Text('TL/L', style: textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant, fontWeight: FontWeight.w800)),
          const SizedBox(width: 5),
          Icon(Icons.chevron_right, size: 19, color: colors.onSurfaceVariant),
        ],
      ),
    );
  }
}

class _ChangeCityButton extends StatelessWidget {
  const _ChangeCityButton({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {},
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      elevation: 5,
      icon: const Icon(Icons.location_on_outlined, size: 19),
      label: const Text('Şehir değiştir', style: TextStyle(fontWeight: FontWeight.w900)),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({
    required this.colors,
    required this.selectedIndex,
    required this.onSelected,
  });

  final ColorScheme colors;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.local_gas_station_outlined, 'Fiyatlar'),
      (Icons.calendar_month_outlined, 'Takvim'),
      (Icons.bar_chart_outlined, 'Karşılaştır'),
      (Icons.notifications_none, 'Uyarılar'),
    ];

    return Material(
      color: colors.surface,
      elevation: 12,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 22),
        child: Row(
          children: [
            for (var index = 0; index < items.length; index++)
              Expanded(
                child: InkWell(
                  onTap: () => onSelected(index),
                  borderRadius: BorderRadius.circular(18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        height: 32,
                        width: 48,
                        decoration: BoxDecoration(
                          color: index == selectedIndex ? colors.secondary : Colors.transparent,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(
                          items[index].$1,
                          color: index == selectedIndex ? colors.primary : colors.onSurfaceVariant,
                          size: 21,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        items[index].$2,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: index == selectedIndex ? colors.primary : colors.onSurfaceVariant,
                              fontWeight: index == selectedIndex ? FontWeight.w900 : FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.colors, required this.child});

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
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, 2),
            color: Color.fromRGBO(0, 0, 0, .04),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _FuelIcon extends StatelessWidget {
  const _FuelIcon({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.size,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size == 36 ? 12 : 14),
      ),
      child: Icon(icon, color: foreground, size: size == 36 ? 19 : 22),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.colors,
    required this.label,
    this.icon,
    this.color,
    this.compact = false,
  });

  final ColorScheme colors;
  final String label;
  final IconData? icon;
  final Color? color;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? colors.onSecondary;
    final background = color == null ? colors.secondary : color!.withValues(alpha: .12);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 12 : 15, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ],
      ),
    );
  }
}