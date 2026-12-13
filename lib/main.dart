import 'package:flutter/material.dart';

void main() {
  runApp(const KoperasiSamdekApp());
}

class KoperasiSamdekApp extends StatelessWidget {
  const KoperasiSamdekApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Koperasi Samber Gledek Running Club',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3A8A),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.pageText,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String pageText;
}

const List<_NavItem> _navItems = [
  _NavItem(
    label: 'Beranda',
    icon: Icons.home_outlined,
    activeIcon: Icons.home,
    pageText: 'Ini adalah Halaman Beranda\nKoperasi Samber Gledek Running Club',
  ),
  _NavItem(
    label: 'Simpanan',
    icon: Icons.account_balance_wallet_outlined,
    activeIcon: Icons.account_balance_wallet,
    pageText: 'Ini adalah Halaman Simpanan Anggota',
  ),
  _NavItem(
    label: 'Pinjaman',
    icon: Icons.receipt_long_outlined,
    activeIcon: Icons.receipt_long,
    pageText: 'Ini adalah Halaman Pinjaman & Angsuran',
  ),
  _NavItem(
    label: 'Profil',
    icon: Icons.person_outline,
    activeIcon: Icons.person,
    pageText: 'Ini adalah Halaman Profil Anggota',
  ),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _onSelectIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth >= 900;
        final _NavItem currentItem = _navItems[_selectedIndex];

        if (isDesktop) {
          return _DesktopLayout(
            selectedIndex: _selectedIndex,
            onSelect: _onSelectIndex,
            currentItem: currentItem,
          );
        }

        return _MobileTabletLayout(
          selectedIndex: _selectedIndex,
          onSelect: _onSelectIndex,
          currentItem: currentItem,
        );
      },
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout({
    required this.selectedIndex,
    required this.onSelect,
    required this.currentItem,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final _NavItem currentItem;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Column(
        children: [
          // Website Top Navigation Bar
          Container(
            height: 72,
            padding: const EdgeInsets.symmetric(horizontal: 32),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade200),
              ),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Row(
                  children: [
                    Icon(
                      Icons.directions_run,
                      color: colorScheme.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Koperasi Samber Gledek',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                    ),
                    const Spacer(),
                    for (int i = 0; i < _navItems.length; i++) ...[
                      TextButton.icon(
                        onPressed: () => onSelect(i),
                        icon: Icon(
                          i == selectedIndex
                              ? _navItems[i].activeIcon
                              : _navItems[i].icon,
                          size: 20,
                        ),
                        label: Text(_navItems[i].label),
                        style: TextButton.styleFrom(
                          foregroundColor: i == selectedIndex
                              ? colorScheme.primary
                              : Colors.grey.shade700,
                          textStyle: TextStyle(
                            fontWeight: i == selectedIndex
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                      if (i < _navItems.length - 1) const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
            ),
          ),
          // Website Content Area
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Center(
                  child: Text(
                    currentItem.pageText,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileTabletLayout extends StatelessWidget {
  const _MobileTabletLayout({
    required this.selectedIndex,
    required this.onSelect,
    required this.currentItem,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final _NavItem currentItem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Koperasi Samber Gledek'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            currentItem.pageText,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelect,
        destinations: _navItems
            .map(
              (item) => NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.activeIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}
