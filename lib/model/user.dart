class User {
  String name;
  int? age;
  String gender;
  DateTime birth;
  String profile;

  bool get isEmpty => name.isEmpty && age == null && gender.isEmpty;

  User({
    required this.name,
    required this.age,
    required this.gender,
    required this.birth,
    this.profile = 'assets/images/daily_profile.png',
  });

  User getDate({int? year, int? month, int? day, int? hour, int? minute}) =>
      User(
        name: name,
        age: age,
        gender: gender,
        birth: DateTime(
          year ?? birth.year,
          month ?? birth.month,
          day ?? birth.day,
          hour ?? birth.hour,
          minute ?? birth.minute,
        ),
      );

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'birth': birth.toIso8601String(), // 숫자 변환
      'profile': profile,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json['name'],
    age: json['age'],
    gender: json['gender'],
    birth: DateTime.parse(json['birth']),
    profile: json['profile'] ?? 'assets/images/daily_profile.png',
  );

  factory User.empty() => User(
    name: '',
    age: null,
    gender: '',
    birth: DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      9,
      0,
    ),
    profile: 'assets/images/daily_profile.png',
  );
}
