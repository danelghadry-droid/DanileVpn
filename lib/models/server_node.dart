class ServerNode {
  final String id;
  final String name;
  final String flag;
  final String protocol; // VLESS, WireGuard, Trojan, Shadowsocks
  final String address;
  final int port;
  final String configData;
  int ping; // برحسب میلی‌ثانیه
  double load; // درصد بار سرور

  ServerNode({
    required this.id,
    required this.name,
    required this.flag,
    required this.protocol,
    required this.address,
    required this.port,
    required this.configData,
    this.ping = -1,
    this.load = 0.0,
  });
}
