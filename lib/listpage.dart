import 'package:flutter/material.dart';

// ══════════════════════════════════════════
//   🤠  COWBOY COLOUR PALETTE
// ══════════════════════════════════════════
class CowboyColors {
  static const saddle       = Color(0xFF6B3A2A); // deep saddle-leather brown
  static const leather      = Color(0xFF8B5E3C); // mid leather
  static const parchment    = Color(0xFFF5E6C8); // aged parchment background
  static const parchmentAlt = Color(0xFFEDD9A3); // alternating row
  static const gold         = Color(0xFFD4A017); // sheriff's gold
  static const dusty        = Color(0xFFC4A882); // dusty trail
  static const darkWood     = Color(0xFF3B1F0E); // dark barn-wood
  static const rope         = Color(0xFFA07850); // rope divider
  static const inkBlack     = Color(0xFF1A0E05); // text
  static const vacantGreen  = Color(0xFF4A7C59); // prairie green
  static const busyRed      = Color(0xFF8B2020); // saloon red
  static const repairAmber  = Color(0xFFC17900); // amber lantern
}

class MyListPage extends StatefulWidget {
  const MyListPage({super.key});

  @override
  State<MyListPage> createState() => _MyListPageState();
}

class _MyListPageState extends State<MyListPage> {
  final List<Map<String, String>> floors = List.generate(
    50,
    (index) => {
      'floor': 'ชั้น ${index + 1}',
      'zone': 'Zone ${String.fromCharCode(65 + (index % 4))}',
      'status': index % 3 == 0
          ? 'ว่าง'
          : index % 3 == 1
              ? 'ไม่ว่าง'
              : 'ซ่อมบำรุง',
      'capacity': '${(index + 1) * 10} คน',
    },
  );

  Color _statusColor(String status) {
    switch (status) {
      case 'ว่าง':
        return CowboyColors.vacantGreen;
      case 'ไม่ว่าง':
        return CowboyColors.busyRed;
      case 'ซ่อมบำรุง':
        return CowboyColors.repairAmber;
      default:
        return CowboyColors.dusty;
    }
  }

  String _statusEmoji(String status) {
    switch (status) {
      case 'ว่าง':
        return '🌵';
      case 'ไม่ว่าง':
        return '🔒';
      case 'ซ่อมบำรุง':
        return '🔧';
      default:
        return '❓';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CowboyColors.parchment,

      // ── AppBar: saloon sign ──────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: CowboyColors.darkWood,
        elevation: 6,
        shadowColor: Colors.black87,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🤠 ', style: TextStyle(fontSize: 22)),
            Text(
              'RANCH REGISTRY',
              style: TextStyle(
                color: CowboyColors.gold,
                fontFamily: 'serif',
                fontSize: 20,
                fontWeight: FontWeight.w900,
                letterSpacing: 4,
                shadows: [
                  Shadow(
                    color: Colors.black54,
                    offset: Offset(2, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
            const Text(' 🤠', style: TextStyle(fontSize: 22)),
          ],
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Container(
            height: 4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  CowboyColors.gold,
                  CowboyColors.leather,
                  CowboyColors.gold,
                ],
              ),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          // ── Decorative banner ────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: const BoxDecoration(
              color: CowboyColors.saddle,
            ),
            child: const Text(
              '⭐  WANTED – FLOOR STATUS BULLETIN  ⭐',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: CowboyColors.parchment,
                fontSize: 11,
                letterSpacing: 2.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // ── Table header ─────────────────────────────────────────────
          _buildHeader(),

          // ── Rope divider ─────────────────────────────────────────────
          _ropeDivider(),

          // ── Data rows ────────────────────────────────────────────────
          Expanded(
            child: ListView.separated(
              itemCount: floors.length,
              separatorBuilder: (_, __) => _ropeDivider(),
              itemBuilder: (context, index) {
                final floor = floors[index];
                final isEven = index % 2 == 0;
                return _buildRow(floor, index, isEven);
              },
            ),
          ),

          // ── Footer ───────────────────────────────────────────────────
          _buildFooter(),
        ],
      ),
    );
  }

  // ── Header widget ──────────────────────────────────────────────────────
  Widget _buildHeader() {
    const headerStyle = TextStyle(
      color: CowboyColors.parchment,
      fontWeight: FontWeight.w900,
      fontSize: 13,
      letterSpacing: 1.2,
    );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [CowboyColors.leather, CowboyColors.saddle],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: Row(
        children: [
          // Badge icon
          const SizedBox(
            width: 36,
            child: Text('🏅', textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text('FLOOR', textAlign: TextAlign.center, style: headerStyle),
          ),
          Expanded(
            flex: 2,
            child: Text('ZONE', textAlign: TextAlign.center, style: headerStyle),
          ),
          Expanded(
            flex: 3,
            child: Text('STATUS', textAlign: TextAlign.center, style: headerStyle),
          ),
          Expanded(
            flex: 2,
            child: Text('CAPACITY', textAlign: TextAlign.center, style: headerStyle),
          ),
        ],
      ),
    );
  }

  // ── Data row widget ─────────────────────────────────────────────────────
  Widget _buildRow(Map<String, String> floor, int index, bool isEven) {
    final rowColor = isEven ? CowboyColors.parchment : CowboyColors.parchmentAlt;
    final status = floor['status']!;

    return Container(
      color: rowColor,
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
      child: Row(
        children: [
          // Index with bullet
          SizedBox(
            width: 36,
            child: Text(
              '${index + 1}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: CowboyColors.rope,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Floor
          Expanded(
            flex: 2,
            child: Text(
              floor['floor']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: CowboyColors.inkBlack,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),

          // Zone
          Expanded(
            flex: 2,
            child: Text(
              floor['zone']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: CowboyColors.saddle,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Status badge (sheriff-style)
          Expanded(
            flex: 3,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _statusColor(status).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: _statusColor(status), width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: _statusColor(status).withOpacity(0.18),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_statusEmoji(status), style: const TextStyle(fontSize: 12)),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: TextStyle(
                        color: _statusColor(status),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Capacity
          Expanded(
            flex: 2,
            child: Text(
              floor['capacity']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: CowboyColors.darkWood,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Rope-style divider ──────────────────────────────────────────────────
  Widget _ropeDivider() {
    return Container(
      height: 2,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            CowboyColors.parchment,
            CowboyColors.rope,
            CowboyColors.dusty,
            CowboyColors.rope,
            CowboyColors.parchment,
          ],
        ),
      ),
    );
  }

  // ── Footer ──────────────────────────────────────────────────────────────
  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: CowboyColors.darkWood,
        border: Border(top: BorderSide(color: CowboyColors.gold, width: 2)),
      ),
      child: const Text(
        '🐴  RIDE SAFE, PARTNER  •  50 FLOORS TOTAL  🐴',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: CowboyColors.gold,
          fontSize: 11,
          letterSpacing: 2,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
