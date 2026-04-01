class CardItem {
  final int number;
  final String name;
  final String storytelling;
  final String image;

  CardItem({
    required this.number,
    required this.name,
    required this.storytelling,
    required this.image,
  });

  factory CardItem.fromJson(Map<String, dynamic> json) => CardItem(
    number: json['number'],
    name: json['name'],
    storytelling: json['storytelling'],
    image: json['image'],
  );
}
