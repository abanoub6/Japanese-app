class ItemModel {
  final String sound;
  final String? image;
  final String jpName;
  final String enName;

  const ItemModel(
      {required this.sound,
      this.image,
      required this.enName,
      required this.jpName});
}

class FamilyMember1 {
  final String sound;
  final String image;
  final String jpName;
  final String enName;

  const FamilyMember1(
      {required this.sound,
      required this.image,
      required this.enName,
      required this.jpName});
}
