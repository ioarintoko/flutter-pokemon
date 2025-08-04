import 'package:flutter/material.dart';
import 'package:pokemon/models/pokemon.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const DetailScreen({super.key, required this.pokemon});

  Color _getBackgroundColor(String type) {
    switch (type.toLowerCase()) {
      case 'fire':
        return Colors.redAccent.shade100;
      case 'water':
        return Colors.blue.shade200;
      case 'grass':
        return Colors.green.shade200;
      case 'electric':
        return Colors.amber.shade300;
      case 'poison':
        return Colors.deepPurple.shade100;
      case 'bug':
        return Colors.lightGreen.shade300;
      case 'normal':
        return Colors.grey.shade300;
      case 'flying':
        return Colors.indigo.shade100;
      case 'ground':
        return Colors.brown.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryType = pokemon.types.isNotEmpty ? pokemon.types[0] : 'normal';
    final bgColor = _getBackgroundColor(primaryType);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 100),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 100),
                      Text(
                        pokemon.name,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        alignment: WrapAlignment.center,
                        children: pokemon.types
                            .map(
                              (type) => Chip(
                            label: Text(type),
                            backgroundColor: Colors.white,
                            labelStyle: const TextStyle(fontSize: 14),
                          ),
                        )
                            .toList(),
                      ),
                      const SizedBox(height: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: pokemon.stats.map((stat) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  stat.name.toUpperCase(),
                                  style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(stat.baseStat.toString()),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  child: Image.network(
                    pokemon.imageUrl,
                    height: 180,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
