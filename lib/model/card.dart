class Card {
  final int number;
  final String name;
  final String storytelling;
  final String image;

  Card({
    required this.number,
    required this.name,
    required this.storytelling,
    required this.image,
  });

  factory Card.fromJson(Map<String, dynamic> json) => Card(
    number: json['number'],
    name: json['name'],
    storytelling: json['storytelling'],
    image: json['image'],
  );
}
