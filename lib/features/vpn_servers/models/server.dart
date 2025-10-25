class Server {
  final String id;
  final String name;
  final String country;
  final String flag;
  final int ping;
  final bool isMine;

  const Server({
    required this.id,
    required this.name,
    required this.country,
    required this.flag,
    required this.ping,
    this.isMine = false,
  });
}