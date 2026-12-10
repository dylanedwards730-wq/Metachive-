import 'package:flutter/material.dart';

/// Écran d'accueil METACHIVE PRO.
/// Branche les callbacks sur NearbyService / ZipService dans ton projet.
class MetachiveHomeScreen extends StatelessWidget {
  const MetachiveHomeScreen({
    super.key,
    this.onReceive,
    this.onSend,
    this.onZip,
    this.onUnzip,
    this.onHistory,
    this.onSettings,
    this.isConnected = false,
    this.statusText = 'Prêt à partager',
    this.deviceName,
    this.recentFiles = const [],
  });

  final VoidCallback? onReceive;
  final VoidCallback? onSend;
  final VoidCallback? onZip;
  final VoidCallback? onUnzip;
  final VoidCallback? onHistory;
  final VoidCallback? onSettings;
  final bool isConnected;
  final String statusText;
  final String? deviceName;
  final List<MetachiveRecentFile> recentFiles;

  static const Color green = Color(0xFF258F59);
  static const Color deepGreen = Color(0xFF174D32);
  static const Color background = Color(0xFFF5F8F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _topBar(context),
                  const SizedBox(height: 22),
                  _brandPanel(),
                  const SizedBox(height: 18),
                  _connectionCard(),
                  const SizedBox(height: 24),
                  const _SectionTitle(
                    title: 'Transfert de fichiers',
                    subtitle: 'Partagez directement entre appareils proches',
                  ),
                  const SizedBox(height: 13),
                  _mainActions(),
                  const SizedBox(height: 24),
                  const _SectionTitle(
                    title: 'Outils rapides',
                    subtitle: 'Organisez vos fichiers facilement',
                  ),
                  const SizedBox(height: 13),
                  _quickTools(),
                  const SizedBox(height: 24),
                  _recentHeader(),
                  const SizedBox(height: 10),
                  _recentList(),
                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      'METACHIVE PRO  •  PARTAGE HORS LIGNE',
                      style: TextStyle(
                        color: Color(0xFF829188),
                        fontSize: 10,
                        letterSpacing: 1.15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: deepGreen.withOpacity(.07),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/metachive_icon.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.folder_zip_rounded,
              color: green,
              size: 27,
            ),
          ),
        ),
        const SizedBox(width: 11),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'METACHIVE',
                style: TextStyle(
                  color: deepGreen,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.25,
                ),
              ),
              Text(
                'PRO  •  FILE SHARING',
                style: TextStyle(
                  color: Color(0xFF829188),
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        _roundIconButton(
          icon: Icons.history_rounded,
          tooltip: 'Historique',
          onTap: onHistory,
        ),
        const SizedBox(width: 8),
        _roundIconButton(
          icon: Icons.tune_rounded,
          tooltip: 'Paramètres',
          onTap: onSettings,
        ),
      ],
    );
  }

  Widget _brandPanel() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 23),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(27),
        gradient: const LinearGradient(
          colors: [Color(0xFF258F59), Color(0xFF17683F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: green.withOpacity(.22),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -22,
            top: -25,
            child: Icon(
              Icons.wifi_tethering_rounded,
              size: 150,
              color: Colors.white.withOpacity(.075),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.16),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(.18)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wifi_off_rounded, color: Colors.white, size: 13),
                    SizedBox(width: 6),
                    Text(
                      'SANS INTERNET',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 17),
              const Text(
                'Vos fichiers.\nÀ proximité.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 29,
                  height: 1.08,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -.6,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                'Transférez photos, vidéos et documents\nentre téléphones Android.',
                style: TextStyle(
                  color: Colors.white.withOpacity(.86),
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _featurePill(Icons.bolt_rounded, 'Rapide'),
                  const SizedBox(width: 8),
                  _featurePill(Icons.lock_outline_rounded, 'Direct'),
                  const SizedBox(width: 8),
                  _featurePill(Icons.cloud_off_rounded, 'Hors ligne'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _connectionCard() {
    final color = isConnected ? green : const Color(0xFFD18A25);
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: const Color(0xFFE8EFEA)),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              isConnected ? Icons.link_rounded : Icons.radar_rounded,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isConnected ? 'Appareil connecté' : 'État de connexion',
                  style: const TextStyle(
                    color: deepGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  isConnected && deviceName != null
                      ? deviceName!
                      : statusText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF7B8981),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              color: isConnected ? green : const Color(0xFFE0A13D),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _mainActions() {
    return Row(
      children: [
        Expanded(
          child: _largeAction(
            title: 'Recevoir',
            description: 'Attendre un fichier',
            icon: Icons.south_rounded,
            onTap: onReceive,
            filled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _largeAction(
            title: 'Envoyer',
            description: 'Choisir un fichier',
            icon: Icons.north_east_rounded,
            onTap: onSend,
            filled: false,
          ),
        ),
      ],
    );
  }

  Widget _largeAction({
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback? onTap,
    required bool filled,
  }) {
    final foreground = filled ? Colors.white : deepGreen;
    return Material(
      color: filled ? green : Colors.white,
      borderRadius: BorderRadius.circular(21),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(21),
        child: Container(
          height: 137,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(21),
            border: filled ? null : Border.all(color: const Color(0xFFE2EBE5)),
            boxShadow: filled
                ? [
                    BoxShadow(
                      color: green.withOpacity(.16),
                      blurRadius: 16,
                      offset: const Offset(0, 7),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 39,
                width: 39,
                decoration: BoxDecoration(
                  color: filled
                      ? Colors.white.withOpacity(.17)
                      : const Color(0xFFEAF4ED),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: filled ? Colors.white : green),
              ),
              const Spacer(),
              Text(
                title,
                style: TextStyle(
                  color: foreground,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                description,
                style: TextStyle(
                  color: filled
                      ? Colors.white.withOpacity(.82)
                      : const Color(0xFF829188),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quickTools() {
    return Row(
      children: [
        Expanded(
          child: _toolTile(
            icon: Icons.folder_zip_outlined,
            label: 'Compresser',
            onTap: onZip,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _toolTile(
            icon: Icons.unarchive_outlined,
            label: 'Décompresser',
            onTap: onUnzip,
          ),
        ),
      ],
    );
  }

  Widget _toolTile({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFFE8EFEA)),
          ),
          child: Row(
            children: [
              Icon(icon, color: green, size: 22),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: deepGreen,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recentHeader() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Fichiers récents',
            style: TextStyle(
              color: deepGreen,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        TextButton(
          onPressed: onHistory,
          child: const Text(
            'Tout voir',
            style: TextStyle(color: green, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }

  Widget _recentList() {
    if (recentFiles.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: const Color(0xFFE8EFEA)),
        ),
        child: const Row(
          children: [
            Icon(Icons.insert_drive_file_outlined, color: Color(0xFF9AA79F)),
            SizedBox(width: 11),
            Expanded(
              child: Text(
                'Aucun transfert récent.\nVos fichiers apparaîtront ici.',
                style: TextStyle(
                  color: Color(0xFF829188),
                  fontSize: 11,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: recentFiles.take(4).map((file) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFE8EFEA)),
          ),
          child: Row(
            children: [
              const Icon(Icons.insert_drive_file_outlined, color: green),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: deepGreen,
                        fontWeight: FontWeight.w800,
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      '${file.action} • ${file.dateLabel}',
                      style: const TextStyle(
                        color: Color(0xFF829188),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _featurePill(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _roundIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback? onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: SizedBox(
            height: 42,
            width: 42,
            child: Icon(icon, color: deepGreen, size: 20),
          ),
        ),
      ),
    );
  }
}

class MetachiveRecentFile {
  const MetachiveRecentFile({
    required this.name,
    required this.action,
    required this.dateLabel,
  });

  final String name;
  final String action;
  final String dateLabel;
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: MetachiveHomeScreen.deepGreen,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF829188),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
