import 'dart:math';

import 'data.dart';
import 'pokemon.dart';
import 'rarity.dart';

Pokemon roll(int pity) {
  // การันตี Legendary
  if (pity >= 19) {
    return pokemons.firstWhere(
      (p) => p.rarity == Rarity.legendary,
    );
  }

  final r = Random().nextInt(100);

  Rarity rarity;
  if (r < 60) {
    rarity = Rarity.common;
  } else if (r < 85) {
    rarity = Rarity.rare;
  } else if (r < 95) {
    rarity = Rarity.epic;
  } else {
    rarity = Rarity.legendary;
  }

  final pool = pokemons.where((p) => p.rarity == rarity).toList();
  return pool[Random().nextInt(pool.length)];
}