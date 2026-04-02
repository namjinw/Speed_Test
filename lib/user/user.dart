class User {
  String name;
  int? age;
  String gender;
  DateTime birth;
  String profile;

  User({
    required this.name,
    required this.age,
    required this.gender,
    required this.birth,
    this.profile = 'assets/images/default_profile.png',
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'birth': birth.toIso8601String(),
      'profile': profile,
    };
  }

  bool get Empty => name.isEmpty && age == null && gender.isEmpty;

  User setDate({int? year, int? month, int? day, int? hour, int? minute}) =>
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
        profile: profile,
      );

  factory User.fromJson(Map<String , dynamic> json) => User(
    name: json['name'],
    age: json['age'],
    gender: json['gender'],
    birth: DateTime.parse(json['birth']),
    profile: json['profile'],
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
    profile: 'assets/images/default_profile.png',
  );
}
