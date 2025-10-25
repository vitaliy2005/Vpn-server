import 'package:flutter/material.dart';
import 'package:vpn_server/features/vpn_servers/models/models.dart';
import 'package:vpn_server/features/vpn_servers/widgets/widgets.dart';

class VpnServersScreen extends StatefulWidget {
  const VpnServersScreen({super.key});

  @override
  State<VpnServersScreen> createState() => _VpnServersScreenState();
}

class _VpnServersScreenState extends State<VpnServersScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _searchController = TextEditingController();
  final _allServers = const [
    Server(id: 's1', name: 'Берлин', country: 'Германия', flag: '🇩🇪', ping: 120, isMine: true),
    Server(id: 's2', name: 'Берлин 2', country: 'Германия', flag: '🇩🇪', ping: 120, isMine: true),
    Server(id: 's3', name: 'Нью-Йорк', country: 'США', flag: '🇺🇸', ping: 180),
    Server(id: 's4', name: 'Сан-Франциско', country: 'США', flag: '🇺🇸', ping: 200),
    Server(id: 's5', name: 'Берлин 3', country: 'Германия', flag: '🇩🇪', ping: 120),
  ];
  final _favorites = <String>{'s1'};
  var _search = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _searchController.addListener(() => setState(() => _search = _searchController.text.trim().toLowerCase()));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Server> _filteredServersForTab(int tabIndex) {
    final base = switch (tabIndex) {
      1 => _allServers.where((s) => s.isMine).toList(),
      2 => _allServers.where((s) => _favorites.contains(s.id)).toList(),
      _ => _allServers.toList(),
    };
    return _search.isEmpty
        ? base
        : base.where((s) => s.name.toLowerCase().contains(_search) || s.country.toLowerCase().contains(_search)).toList();
  }

  void _toggleFavorite(String serverId) => setState(() => _favorites.toggle(serverId));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 14),
              _buildTabBar(context),
              const SizedBox(height: 14),
              _buildSearchField(context),
              const SizedBox(height: 16),
              _buildTabBarView(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width < 400 ? width - 32 : 343),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBackButton(),
            const SizedBox(height: 8),
            Text(
              'Точки доступа',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(
          minWidth: 36,
          minHeight: 36,
        ),
        iconSize: 20,
        tooltip: 'Назад',
        onPressed: () => Navigator.of(context).maybePop(),
        icon: const Icon(Icons.arrow_back_ios),
      ),
    );
  }


  Widget _buildTabBar(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width < 400 ? width - 32 : 343),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF2D3F59),
            borderRadius: BorderRadius.circular(24),
          ),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              color: const Color(0xFF2766FF),
              borderRadius: BorderRadius.circular(24),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            labelPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            labelColor: Colors.white,
            dividerColor: Colors.transparent,
            unselectedLabelColor: const Color(0xFF9AA6AD),
            labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            tabs: const [Tab(text: 'Все'), Tab(text: 'Мои'), Tab(text: 'Избранные')],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width < 400 ? MediaQuery.of(context).size.width - 32 : 343),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: const Color(0xFF2D3F59),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            icon: const Icon(Icons.search, color: Color(0xFF6D7A7F)),
            border: InputBorder.none,
            hintText: 'Поиск',
            hintStyle: const TextStyle(color: Color(0xFF6D7A7F)),
            suffixIcon: _search.isNotEmpty
                ? IconButton(
              tooltip: 'Очистить',
              onPressed: _searchController.clear,
              icon: const Icon(Icons.close, size: 18),
            )
                : null,
          ),
          style: const TextStyle(color: Colors.white),
        ),
      ),
    ),
  );

  Widget _buildTabBarView(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Expanded(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: width < 400 ? width - 32 : 343, minWidth: 0),
          child: TabBarView(
            controller: _tabController,
            children: List.generate(3, (index) => ServersListViewWidget(
              servers: _filteredServersForTab(index),
              favorites: _favorites,
              onToggleFavorite: _toggleFavorite,
              showAddKeyButton: index == 0,
              showMyHeader: index == 0,
              showCountryHeaders: index == 0,
              tabIndex: index,
            )),
          ),
        ),
      ),
    );
  }
}

extension on Set<String> {
  void toggle(String value) => contains(value) ? remove(value) : add(value);
}