import 'package:mysql1/mysql1.dart';
import '../utils/utils.dart';

class UsuariosWizard {
  int? idusuariosmago;
  int? idusuario;
  int? idmago;
  String? apodo;
  

  static Future<void> guardarMago(int idusuario, int idmago) async {
    MySqlConnection conn = await DataBase.obtenerConexion();
    await conn.query("INSERT INTO usuariosmago (idusuario, idmago) VALUES (?, ?)", [idusuario, idmago]);

    await conn.close();
  }
  

  static Future<List<int>> obtenerMagosUsuario(int idusuario) async {
    MySqlConnection conn = await DataBase.obtenerConexion();

    var resultados = await conn.query(
      "SELECT idmago FROM usuariosmago WHERE idusuario = ?",
      [idusuario]
    );

    await conn.close();

    return resultados.map((row) => row['idmago'] as int). toList();
  }

  static Future<bool> tieneMago(int idusuario, int idmago) async {
    MySqlConnection conn = await DataBase.obtenerConexion();

    var resultados = await conn.query(
      "SELECT * FROM usuariosmago WHERE idusuario = ? AND idmago = ?",
      [idusuario, idmago]
    );

    await conn.close();

    return resultados.isNotEmpty;
  }
}