
enum Rarity { common, rare, epic, legendary }
String rarityText(Rarity r) =>
  ["Common","Rare","Epic","Legendary"][r.index];
