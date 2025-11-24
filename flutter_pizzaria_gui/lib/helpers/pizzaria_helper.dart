import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/pizzaria.dart';

class PizzariaHelper {
  static final PizzariaHelper _instance = PizzariaHelper.internal();
  factory PizzariaHelper() => _instance;
  PizzariaHelper.internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  Future<Database> initDb() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, "pizzarias_db_v2.db"); 

    return await openDatabase(path, version: 1,
        onCreate: (Database db, int newVersion) async {
      await db.execute(
        "CREATE TABLE ${Pizzaria.pizzariaTable}("
        "${Pizzaria.idColumn} INTEGER PRIMARY KEY,"
        "${Pizzaria.nameColumn} TEXT,"
        "${Pizzaria.addressColumn} TEXT,"
        "${Pizzaria.phoneColumn} TEXT,"
        "${Pizzaria.openTimeColumn} TEXT,"
        "${Pizzaria.closeTimeColumn} TEXT,"
        "${Pizzaria.deliveryColumn} INTEGER,"
        "${Pizzaria.ratingColumn} REAL,"
        "${Pizzaria.ovenTypeColumn} TEXT,"
        "${Pizzaria.priceRangeColumn} TEXT,"
        "${Pizzaria.imgColumn} TEXT)" 
      );
    });
  }

  Future<Pizzaria> savePizzaria(Pizzaria pizzaria) async {
    Database dbPizzaria = await db;
    pizzaria.id = await dbPizzaria.insert(Pizzaria.pizzariaTable, pizzaria.toMap());
    return pizzaria;
  }

  Future<Pizzaria?> getPizzaria(int id) async {
    Database dbPizzaria = await db;
    List<Map<String, dynamic>> maps = await dbPizzaria.query(
      Pizzaria.pizzariaTable,
      where: "${Pizzaria.idColumn} = ?",
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Pizzaria.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<int> deletePizzaria(int id) async {
    Database dbPizzaria = await db;
    return await dbPizzaria.delete(
      Pizzaria.pizzariaTable,
      where: "${Pizzaria.idColumn} = ?",
      whereArgs: [id],
    );
  }

  Future<int> updatePizzaria(Pizzaria pizzaria) async {
    Database dbPizzaria = await db;
    return await dbPizzaria.update(
      Pizzaria.pizzariaTable,
      pizzaria.toMap(),
      where: "${Pizzaria.idColumn} = ?",
      whereArgs: [pizzaria.id],
    );
  }

  Future<List<Pizzaria>> getAllPizzarias() async {
    Database dbPizzaria = await db;
    List<Map<String, dynamic>> listMap = await dbPizzaria.query(Pizzaria.pizzariaTable);
    List<Pizzaria> listPizzaria = [];
    for (Map<String, dynamic> m in listMap) {
      listPizzaria.add(Pizzaria.fromMap(m));
    }
    return listPizzaria;
  }
}