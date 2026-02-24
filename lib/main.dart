import 'package:flutter/material.dart';
import 'gacha.dart';
import 'pokemon.dart';
import 'rarity.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int gems = 100, pity = 0;
  bool loggedIn = false;
  List<Pokemon> history = [];

  // ===== Popup แสดงผลสุ่ม =====
  void showResult(Pokemon p) {
    showDialog(
      context: context,
      builder: (_) => Scaffold(
        backgroundColor:
            p.rarity == Rarity.legendary ? Colors.orange : Colors.black54,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                p.rarity == Rarity.legendary
                    ? "🎆 LEGENDARY!"
                    : "🎴 คุณได้รับ",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Image.network(
                p.image,
                width: 150,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image, size: 100, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                p.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                rarityText(p.rarity),
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("ตกลง"),
              )
            ],
          ),
        ),
      ),
    );
  }

  // ===== สุ่มกาชา =====
  void rollOnce() {
    if (gems < 10) return;

    setState(() {
      gems -= 10;
      final p = roll(pity);
      pity = p.rarity == Rarity.legendary ? 0 : pity + 1;
      history.add(p);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        showResult(p);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔵 พื้นหลังฟ้าแบบโปเกมอน
      backgroundColor: const Color(0xFF1976D2),

      appBar: AppBar(
        title: const Text("Pokemon Gacha"),
        backgroundColor: const Color(0xFF1565C0),
        actions: [
          IconButton(
            icon: Icon(
              loggedIn ? Icons.cloud_done : Icons.cloud,
            ),
            onPressed: () => setState(() => loggedIn = !loggedIn),
          )
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "💎 Gems: $gems",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            Text(
              "☁️ Cloud: ${loggedIn ? "Logged in" : "Offline"}",
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: rollOnce,
              child: const Text("สุ่ม (10💎)"),
            ),
            ElevatedButton(
              onPressed: () => setState(() => gems += 100),
              child: const Text("🏪 ร้านค้า (Mock +100💎)"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HistoryPage(history),
                  ),
                );
              },
              child: const Text("🧾 ประวัติการสุ่ม"),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== หน้า ประวัติการสุ่ม =====
class HistoryPage extends StatelessWidget {
  final List<Pokemon> h;
  const HistoryPage(this.h, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 120, 183, 233),
      appBar: AppBar(
        title: const Text("ประวัติการสุ่ม"),
        backgroundColor: const Color.fromARGB(255, 151, 203, 255),
      ),
      body: ListView(
        children: h
            .map(
              (p) => ListTile(
                leading: Image.network(
                  p.image,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image),
                ),
                title: Text(
                  p.name,
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  rarityText(p.rarity),
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}