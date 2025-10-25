import 'package:flutter/material.dart';
import 'package:vpn_server/features/vpn_servers/models/models.dart';
import 'package:vpn_server/features/vpn_servers/widgets/widgets.dart';


class ServersListViewWidget extends StatelessWidget {
  final List<Server> servers;
  final Set<String> favorites;
  final bool showAddKeyButton;
  final void Function(String serverId) onToggleFavorite;

  final bool showMyHeader;
  final bool showCountryHeaders;
  final int tabIndex;

  const ServersListViewWidget({
    super.key,
    required this.servers,
    required this.favorites,
    required this.onToggleFavorite,
    this.showAddKeyButton = true,
    this.showMyHeader = true,
    this.showCountryHeaders = true,
    required this.tabIndex,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, List<Server>> byCountry = {};
    for (final s in servers) {
      byCountry.putIfAbsent(s.country, () => []).add(s);
    }

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 8),

        if (showMyHeader)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 6.0),
            child: Text('Мои точки доступа', style: TextStyle(color: Color(0xFF9AA6AD))),
          ),

        if (showAddKeyButton) ...[
          SizedBox(
            height: 65,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2766FF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Добавить ключ (UI only)')));
              },
              child: const Text('Добавить ключ', style: TextStyle(fontSize: 16,)),
            ),
          ),
          const SizedBox(height: 14),
        ],

        if (servers.isNotEmpty) ...[
          ServersCardWidget(
            server: servers[0],
            isHighlighted: true,
            isFavorite: favorites.contains(servers[0].id),
            onFavoriteTap: () => onToggleFavorite(servers[0].id),
            tabIndex: tabIndex,
          ),
          const SizedBox(height: 12),
        ],

        if (!showCountryHeaders) ...[
          for (int i = 0; i < servers.length; i++)
            if (!(servers.isNotEmpty && i == 0))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ServersCardWidget(
                  server: servers[i],
                  isFavorite: favorites.contains(servers[i].id),
                  isHighlighted: false,
                  onFavoriteTap: () => onToggleFavorite(servers[i].id),
                  tabIndex: tabIndex,
                ),
              ),
        ] else ...[
          for (final entry in byCountry.entries) ...[
            Padding(
              padding: const EdgeInsets.only(top: 6.0, bottom: 6),
              child: Text(entry.key, style: const TextStyle(color: Color(0xFF9AA6AD))),
            ),
            Column(
              children: List.generate(entry.value.length, (index) {
                final server = entry.value[index];
                if (servers.isNotEmpty && server.id == servers[0].id) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ServersCardWidget(
                    server: server,
                    isFavorite: favorites.contains(server.id),
                    isHighlighted: false,
                    onFavoriteTap: () => onToggleFavorite(server.id),
                    tabIndex: tabIndex,
                  ),
                );
              }),
            ),
          ],
        ],
        SizedBox(height: MediaQuery.of(context).padding.bottom + 28),
      ],
    );
  }
}
