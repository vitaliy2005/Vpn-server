import 'package:flutter/material.dart';
import 'package:vpn_server/features/vpn_servers/models/models.dart';

class ServersCardWidget extends StatelessWidget {
  final Server server;
  final bool isFavorite;
  final bool isHighlighted;
  final VoidCallback? onFavoriteTap;
  final int tabIndex;

  const ServersCardWidget({
    super.key,
    required this.server,
    required this.isFavorite,
    this.isHighlighted = false,
    this.onFavoriteTap,
    required this.tabIndex,
  });

  @override
  Widget build(BuildContext context) {
    final highlightColor = const Color(0xFF23C1FF);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: const Color(0xFF1C2A3A),
        borderRadius: BorderRadius.circular(16),
        border: isHighlighted
            ? Border.all(color: highlightColor, width: 2)
            : Border.all(color: Colors.white12, width: 1),
        boxShadow: isHighlighted ? [BoxShadow(color: highlightColor.withValues(alpha: 0.08), blurRadius: 8)] : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF0F1B1D),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(server.flag, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(server.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400)),
                const SizedBox(height: 4),
                Text('${server.ping} мс', style: const TextStyle(fontSize: 13, color: Color(0xFF9AA6AD))),
              ],
            ),
          ),

          if (tabIndex == 1)
            Semantics(
              button: true,
              label: 'Удалить',
              child: Text(
                'Удалить',
                style: TextStyle(color: Colors.red.shade500, fontSize: 14.5, ),
              ),
            ),

          Semantics(
            button: true,
            label: isFavorite ? 'Убрать из избранного' : 'Добавить в избранное',
            child: Tooltip(
              message: isFavorite ? 'В избранном' : 'Добавить в избранное',
              child: IconButton(
                onPressed: onFavoriteTap,
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, size: 18,),
                color: isFavorite ? const Color(0xFF9EAFFF) : const Color(0xFF6D7A7F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


