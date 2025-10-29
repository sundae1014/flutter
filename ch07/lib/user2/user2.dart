class User2 {
  String userid;
  String name;
  String birth;
  int age;

  User2({
    required this.userid,
    required this.name,
    required this.birth,
    required this.age,
  });

  factory User2.fromJson(Map<String, dynamic> jsonData) {
    return User2(
      userid: jsonData['userid'],
      name: jsonData['name'],
      birth: jsonData['birth'],
      age: jsonData['age'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'userid': userid, 'name': name, 'birth': birth, 'age': age};
  }

  @override
  String toString() {
    return 'User2(userid: $userid, name: $name, birth: $birth, age: $age)';
  }
}
