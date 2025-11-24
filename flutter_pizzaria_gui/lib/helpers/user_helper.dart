import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/user_model.dart';

class UserHelper {
  static final UserHelper _instance = UserHelper.internal();
  factory UserHelper() => _instance;
  UserHelper.internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  Future<Database> initDb() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, "users_app.db");

    return await openDatabase(path, version: 1,
        onCreate: (Database db, int newVersion) async {
      await db.execute(
        "CREATE TABLE ${User.userTable}("
        "${User.idColumn} INTEGER PRIMARY KEY,"
        "${User.usernameColumn} TEXT UNIQUE,"
        "${User.passwordColumn} TEXT)"
      );
    });
  }

  Future<User> saveUser(User user) async {
    try {
      Database dbUser = await db;
      user.id = await dbUser.insert(User.userTable, user.toMap());
      return user;
    } catch (e) {
      throw Exception("Erro ao salvar usuário: $e");
    }
  }

  Future<User?> login(String username, String password) async {
    Database dbUser = await db;
    List<Map<String, dynamic>> maps = await dbUser.query(
      User.userTable,
      columns: [User.idColumn, User.usernameColumn, User.passwordColumn],
      where: "${User.usernameColumn} = ? AND ${User.passwordColumn} = ?",
      whereArgs: [username, password],
    );
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    } else {
      return null;
    }
  }
}