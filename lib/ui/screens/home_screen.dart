import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../widgets/shield_button.dart';
import 'servers_screen.dart';
import 'speed_test_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isConnected = false;
  String connectionStatus = "DISCONNECTED";
  String currentServer = "Germany - Frankfurt #4";
  int pingMs = 18;
  double downloadSpeed = 184.2;
  double uploadSpeed = 92.6;

  void toggleConnection() {
    setState(() {
      isConnected = !isConnected;
      connectionStatus = isConnected ? "CONNECTED • SECURE" : "DISCONNECTED";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // هدر بالا: نام برنامه، اسکنر QR و دکمه افزودن کانفیگ
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/icons/shield_logo.png', width: 32, height: 32),
                      const SizedBox(width: 8),
                      const Text(
                        "DaniVpn",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: DaniVpnTheme.neonPurple.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: DaniVpnTheme.neonPurple),
                        ),
                        child: const Text("PRO", style: TextStyle(fontSize: 10, color: DaniVpnTheme.neonPurple)),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
                        onPressed: () {
                          // باز کردن دوربین برای اسکن بارکد کانفیگ v2ray
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_box_outlined, color: Colors.white),
                        onPressed: () {
                          // افزودن کانفیگ دستی یا از کلیپ‌بورد
                        },
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // وضعیت اتصال
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isConnected ? Colors.green.withOpacity(0.15) : Colors.red.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isConnected ? Colors.green : Colors.red),
                ),
                child: Text(
                  isConnected ? "CONNECTED • SECURE PROTOCOL (03:14:42)" : "TAP TO CONNECT",
                  style: TextStyle(color: isConnected ? Colors.greenAccent : Colors.redAccent, fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(),

              // دکمه مرکزی شیلد متالیک
              GestureDetector(
                onTap: toggleConnection,
                child: ShieldButton(isConnected: isConnected),
              ),
              const SizedBox(height: 12),
              Text(
                isConnected ? "TAP TO DISCONNECT" : "TAP TO CONNECT",
                style: const TextStyle(color: DaniVpnTheme.textSecondary, fontSize: 13),
              ),
              const Spacer(),

              // انتخاب سرور و دکمه‌های تست سرعت و تست پینگ
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: DaniVpnTheme.cardBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.flag, color: Colors.amber),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(currentServer, style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text("Ping: $pingMs ms | Load: 28%", style: const TextStyle(fontSize: 11, color: DaniVpnTheme.textSecondary)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Colors.white54),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // دکمه تست سرعت
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: DaniVpnTheme.neonPurple.withOpacity(0.2),
                      side: const BorderSide(color: DaniVpnTheme.neonPurple),
                    ),
                    icon: const Icon(Icons.speed, color: DaniVpnTheme.neonCyan),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SpeedTestScreen()));
                    },
                  ),
                  // دکمه تست پینگ
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: DaniVpnTheme.neonCyan.withOpacity(0.2),
                      side: const BorderSide(color: DaniVpnTheme.neonCyan),
                    ),
                    icon: const Icon(Icons.network_check, color: DaniVpnTheme.neonPurple),
                    onPressed: () {
                      // اجرای تست پینگ سریع روی سرور فعلی
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // بخش آمار دانلود و آپلود
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard("Download", "$downloadSpeed Mbps", Icons.arrow_downward, Colors.cyan),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard("Upload", "$uploadSpeed Mbps", Icons.arrow_upward, Colors.purpleAccent),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: DaniVpnTheme.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 11, color: DaniVpnTheme.textSecondary)),
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}
