import '../entities/entities.dart';
import 'utils.dart';
import 'package:mysql1/mysql1.dart';

abstract class Sesion {
  static Usuario? usuario;

  static Future<bool> login(String nick, String password) async {
    MySqlConnection conn = await DataBase.obtenerConexion();
    var respuesta = await conn.query('SELECT * FROM users WHERE nick = ?', [nick]);
    
    if(respuesta.isEmpty) {
      await conn.close();
      return false;
    }

    var row = respuesta.first;
    String passwordBD = (row['password'] ?? '').toString();

    if(passwordBD != password) {
      await conn.close();
      return false;
    }

    usuario = Usuario.fromDataBase(row);


    await conn.close();
    
    return true;
  }
}