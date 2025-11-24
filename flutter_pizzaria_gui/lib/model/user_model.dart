class User {
  static const String userTable = "userTable";
  static const String idColumn = "idColumn";
  static const String usernameColumn = "usernameColumn";
  static const String passwordColumn = "passwordColumn";

  int? id;
  String username;
  String password;

  User({this.id, required this.username, required this.password});

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map[idColumn],
      username: map[usernameColumn],
      password: map[passwordColumn],
    );
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      usernameColumn: username,
      passwordColumn: password,
    };
    if (id != null) {
      map[idColumn] = id;
    }
    return map;
  }
}