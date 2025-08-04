class Stat {
  final String name;
  final int baseStat;

  Stat({
    required this.name,
    required this.baseStat,
  });

  factory Stat.fromJson(Map<String, dynamic> json) {
    return Stat(
      name: json['stat']['name'],
      baseStat: json['base_stat'],
    );
  }
}

class Pokemon {
  final String name;
  final String imageUrl;
  final List<String> types;
  final int id;
  final List<Stat> stats;
  final int hp;
  final int attack;
  final int defense;

  Pokemon({
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.id,
    required this.stats,
    required this.hp,
    required this.attack,
    required this.defense,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final types = (json['types'] as List)
        .map((t) => t['type']['name'].toString())
        .toList();

    final statsList = (json['stats'] as List)
        .map((s) => Stat.fromJson(s))
        .toList();

    int getStat(String statName) {
      try {
        return statsList
            .firstWhere((s) => s.name == statName)
            .baseStat;
      } catch (e) {
        return 0;
      }
    }

    return Pokemon(
      name: json['name'],
      imageUrl: json['sprites']['other']['official-artwork']['front_default'],
      types: types,
      id: json['id'],
      stats: statsList,
      hp: getStat("hp"),
      attack: getStat("attack"),
      defense: getStat("defense"),
    );
  }
}
