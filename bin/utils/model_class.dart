import 'package:mysql1/mysql1.dart';
import '../utils/utils.dart';

abstract class ModelClass {
  abstract String tableName;
  abstract String primaryKey;

  fromDataBase(ResultRow row);

  Future<List> all() async {
    MySqlConnection conn = await DataBase.obtenerConexion();
    var registros = await conn.query("SELECT * FROM $tableName");
    List listado = [];
    for(ResultRow registro in registros) {
      listado.add(fromDataBase(registro));
    }
    return listado;
  }
  

  Future get(int id) async{
    MySqlConnection conn = await DataBase.obtenerConexion();
    var registro = await conn.query("SELECT * FROM $tableName WHERE $primaryKey = ?" [id]);
    return fromDataBase(registro.first);
  }
}