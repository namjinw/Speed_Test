class User {
  String name;
  int? age;
  String profile;
  String gender;
  String bloodType;
  DateTime birth;

  User({
    required this.name,
    required this.age,
    this.profile = 'assets/images/default_profile.png',
    required this.gender,
    required this.bloodType,
    required this.birth,
  });

  User setDate({int? year, int? month, int? day, int? hour, int? minute}) =>
      User(
        name: name,
        age: age,
        profile: profile,
        gender: gender,
        bloodType: bloodType,
        birth: DateTime(
          year ?? birth.year,
          month ?? birth.month,
          day ?? birth.day,
          hour ?? birth.hour,
          minute ?? birth.minute,
        ),
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'profile': profile,
    'gender': gender,
    'bloodType': bloodType,
    'birth': birth.toIso8601String(),
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json['name'],
    age: json['age'],
    profile: json['profile'],
    gender: json['gender'],
    bloodType: json['bloodType'],
    birth: DateTime.parse(json['birth']),
  );

  factory User.empty() => User(
    name: '',
    age: null,
    profile: 'assets/images/default_profile.png',
    gender: '',
    bloodType: '',
    birth: DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      9,
      0,
    ),
  );
}
