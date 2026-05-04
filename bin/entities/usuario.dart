import 'package:mysql1/mysql1.dart';
import '../utils/utils.dart';
import 'mago.dart';

class Usuario {
  late int iduser;
  String? nombre;
  String? nick;
  String? password;
  int monedas = 0;
  String casa = '';
  @override
  String tableName = "users";

  Usuario(this.iduser, this.nombre, this.nick, this.password);

  Usuario.fromDataBase(ResultRow row) {
  iduser = row['iduser'] ?? 0;
  nombre = row['nombre']?.toString() ?? '';
  nick = row['nick']?.toString() ?? '';
  password = row['password']?.toString() ?? '';
  monedas = row['monedas'] ?? 0;
  casa = row['casa']?.toString() ?? '';
}
    

  static Future<bool> registro(Map<String, String> datos) async {
    MySqlConnection conn = await DataBase.obtenerConexion();
    var respuesta = await conn.query('SELECT * FROM users WHERE nick = ?' , [
      datos['nick'],
      ]);
      bool existe = respuesta.isNotEmpty;
      if(existe) {
        await conn.close();
        return false;
      }
      await conn.query(
        'INSERT INTO users (nombre, nick, password, monedas, casa) VALUES (?,?,?,?,?)',
        [datos['nombre'], datos ['nick'], datos ['password'], 100, datos ['casa'] ?? ''],
      );
      await conn.close();
      return true;
  }

  @override
  Usuario fromDataBase(row) => Usuario.fromDataBase(row);

  List<Mago> equipo = [];
  
  void agregarMago(Mago mago) {
    equipo.add(mago);
  }

  bool restarMonedas(int cantidad) {
    if(monedas < cantidad) {
      return false;
    } 
    monedas -= cantidad;
    return true;
  }

  static Future<void> actualizarMonedas(int iduser, int monedas) async {
  MySqlConnection conn = await DataBase.obtenerConexion();

  await conn.query(
    'UPDATE users SET monedas = ? WHERE iduser = ?',
    [monedas, iduser],
  );
  

  await conn.close();
}

  }
