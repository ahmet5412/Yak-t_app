import 'package:flutter/material.dart';

class FuelComparisonScreen extends StatefulWidget {
  const FuelComparisonScreen({super.key});

  @override
  State<FuelComparisonScreen> createState() => _FuelComparisonScreenState();
}

class _FuelComparisonScreenState extends State<FuelComparisonScreen> {
  final _searchController = TextEditingController();
  int _selectedFuel = 0;
  int _selectedTab = 2;

  final _fuelTypes = const ['Benzin', 'Motorin', 'LPG'];

  final _cities = const [
    _CityData(
      rank: 1,
      name: 'İstanbul',
      petrol: '57,42',
      diesel: '55,86',
      lpg: '27,18',
      difference: '+0,31 TL',
      popular: true,
    ),
    _CityData(
      rank: 2,
      name: 'Ankara',
      petrol: '56,98',
      diesel: '55,42',
      lpg: '26,94',
      difference: '−0,13 TL',
    ),
    _CityData(
      rank: 3,
      name: 'İzmir',
      petrol: '57,65',
      diesel: '56,04',
      lpg: '27,34',
      difference: '+0,54 TL',
    ),
    _CityData(
      rank: 4,
      name: 'Bursa',
      petrol: '57,21',
      diesel: '55,71',
      lpg: '27,12',
      difference: '+0,10 TL',
    ),
    _CityData(
      rank: 5,
      name: 'Antalya',
      petrol: '57,78',
      diesel: '56,22',
      lpg: '27,49',
      difference: '+0,67 TL',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
              sliver: SliverToBoxAdapter(
                child: _buildHeader(colors, textTheme),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildFilters(colors, textTheme),
                  const SizedBox(height: 20),
                  _buildHighlight(colors, textTheme),
                  const SizedBox(height: 24),
                  _buildResults(colors, textTheme),
                  _buildInfo(colors, textTheme),
                  const SizedBox(height: 112),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(colors, textTheme),
    );
  }

  Widget _buildHeader(ColorScheme colors, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Güncel pompa fiyatları',
                    style: textTheme.labelLarge?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Karşılaştır',
                    style: textTheme.headlineMedium?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.7,
                    ),
                  ),
                ],
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.secondary,
                shape: BoxShape.circle,
              ),
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  Icons.analytics_outlined,
                  color: colors.primary,
                  size: 23,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Text(
            'Şehirler arasında en uygun yakıtı hızlıca bul.',
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.4,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilters(ColorScheme colors, TextTheme textTheme) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w700,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                hintText: 'Şehir ara',
                hintStyle: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: colors.onSurfaceVariant,
                  size: 23,
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Center(
                    widthFactor: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        child: Text(
                          '81 il',
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: colors.primary),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: List.generate(
                  _fuelTypes.length,
                  (index) => Expanded(
                    child: _FuelTab(
                      label: _fuelTypes[index],
                      selected: _selectedFuel == index,
                      onTap: () => setState(() => _selectedFuel = index),
                      colors: colors,
                      textTheme: textTheme,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlight(ColorScheme colors, TextTheme textTheme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.tertiary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, 3),
            color: Colors.black12,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.onTertiary.withValues(alpha: 0.65),
              shape: BoxShape.circle,
            ),
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(
                Icons.verified_outlined,
                color: colors.tertiaryContainer,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ankara, seçili şehirler içinde benzinde en uygun',
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.onTertiary,
                    fontWeight: FontWeight.w900,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Türkiye ortalamasının 0,13 TL altında',
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.onTertiary.withValues(alpha: 0.75),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(ColorScheme colors, TextTheme textTheme) {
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
                  Text(
                    'Benzin fiyatı · 81 il',
                    style: textTheme.titleMedium?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      text: 'Türkiye ortalaması ',
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                      children: [
                        TextSpan(
                          text: '57,11 TL/L',
                          style: TextStyle(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.swap_vert, color: colors.primary, size: 17),
              label: const Text('Ortalama'),
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.onSurface,
                backgroundColor: colors.surfaceContainerLowest,
                side: BorderSide(color: colors.outlineVariant),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                textStyle: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          color: colors.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: colors.outlineVariant),
          ),
          child: Column(
            children: List.generate(
              _cities.length,
              (index) => _buildCityRow(
                _cities[index],
                index == 0,
                index == _cities.length - 1,
                colors,
                textTheme,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCityRow(
    _CityData city,
    bool highlighted,
    bool last,
    ColorScheme colors,
    TextTheme textTheme,
  ) {
    return Material(
      color: highlighted ? colors.secondary : colors.surfaceContainerLowest,
      child: InkWell(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: last
              ? null
              : BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: colors.outlineVariant),
                  ),
                ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor:
                    highlighted ? colors.primary : colors.surfaceContainerHigh,
                child: Text(
                  '${city.rank}',
                  style: textTheme.labelSmall?.copyWith(
                    color: highlighted
                        ? colors.onPrimary
                        : colors.onSurfaceVariant,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            city.name,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleSmall?.copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        if (city.popular) ...[
                          const SizedBox(width: 8),
                          _PriceChip(
                            label: 'En çok aranan',
                            background: colors.tertiary.withValues(alpha: 0.25),
                            foreground: colors.onTertiaryContainer,
                            textTheme: textTheme,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: [
                        _PriceChip(
                          label: 'B ${city.petrol}',
                          background: colors.tertiary.withValues(alpha: 0.25),
                          foreground: colors.onTertiaryContainer,
                          textTheme: textTheme,
                        ),
                        _PriceChip(
                          label: 'M ${city.diesel}',
                          background: colors.secondary,
                          foreground: colors.onSecondaryContainer,
                          textTheme: textTheme,
                        ),
                        _PriceChip(
                          label: 'L ${city.lpg}',
                          background: colors.surfaceContainerHigh,
                          foreground: colors.onSurfaceVariant,
                          textTheme: textTheme,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    city.petrol,
                    style: textTheme.titleMedium?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    city.difference,
                    style: textTheme.labelSmall?.copyWith(
                      color: city.difference.startsWith('+')
                          ? colors.error
                          : colors.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                color: colors.onSurfaceVariant,
                size: 21,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(ColorScheme colors, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 16, 4, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: colors.onSurfaceVariant, size: 17),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Fiyatlar şehir ortalamasıdır; istasyon ve ilçeye göre değişebilir.',
              style: textTheme.labelSmall?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.6,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(ColorScheme colors, TextTheme textTheme) {
    const items = [
      (Icons.local_gas_station_outlined, 'Fiyatlar'),
      (Icons.calendar_month_outlined, 'Takvim'),
      (Icons.analytics_outlined, 'Karşılaştır'),
      (Icons.notifications_none_outlined, 'Uyarılar'),
    ];

    return Material(
      color: colors.surfaceContainerLowest,
      elevation: 12,
      shadowColor: colors.shadow.withValues(alpha: 0.08),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
          child: Row(
            children: List.generate(
              items.length,
              (index) => Expanded(
                child: _NavigationItem(
                  icon: items[index].$1,
                  label: items[index].$2,
                  selected: _selectedTab == index,
                  colors: colors,
                  textTheme: textTheme,
                  onTap: () => setState(() => _selectedTab = index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FuelTab extends StatelessWidget {
  const _FuelTab({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.colors,
    required this.textTheme,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final ColorScheme colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected ? colors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        boxShadow: selected
            ? const [
                BoxShadow(
                  blurRadius: 5,
                  offset: Offset(0, 2),
                  color: Colors.black12,
                ),
              ]
            : null,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Center(
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: selected
                    ? colors.onPrimary
                    : colors.onSurfaceVariant,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PriceChip extends StatelessWidget {
  const _PriceChip({
    required this.label,
    required this.background,
    required this.foreground,
    required this.textTheme,
  });

  final String label;
  final Color background;
  final Color foreground;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: foreground,
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.colors,
    required this.textTheme,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final ColorScheme colors;
  final TextTheme textTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? colors.primary : colors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 32,
            decoration: BoxDecoration(
              color: selected ? colors.secondary : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CityData {
  const _CityData({
    required this.rank,
    required this.name,
    required this.petrol,
    required this.diesel,
    required this.lpg,
    required this.difference,
    this.popular = false,
  });

  final int rank;
  final String name;
  final String petrol;
  final String diesel;
  final String lpg;
  final String difference;
  final bool popular;
}