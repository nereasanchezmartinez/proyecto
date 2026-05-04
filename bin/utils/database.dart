import 'package:mysql1/mysql1.dart';

abstract class DataBase {
  static final String _host = "localhost";
  static final int _port = 3306;
  static final String _user = "root";
  static final String _dbName = "apiwizard";

  static Future<void> instalacion() async {
    var settings = ConnectionSettings(host: _host, port: _port, user: _user);
    MySqlConnection conn = await MySqlConnection.connect(settings);
    await conn.query(
      "CREATE DATABASE IF NOT EXISTS $_dbName"
    );
    await conn.query("USE $_dbName");
    await crearTablaUsers(conn);
    await crearTablaMago(conn);
    await crearTablaUsuariosMago(conn);
    await conn.close();
  }
  

  static Future<MySqlConnection> obtenerConexion() async {
    var settings = ConnectionSettings(
      host: _host,
      port: _port,
      user: _user,
      db: _dbName
    );
    MySqlConnection conn = await MySqlConnection.connect(settings);
    return conn;
  }

  static Future<void> crearTablaUsers(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS users (
    iduser INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(20) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    nick VARCHAR(10) NOT NULL,
    password VARCHAR(10) NOT NULL,
    monedas INT 
    )""");
  }  

  static Future<void> crearTablaMago(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS mago (
    idmago INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apodo VARCHAR(50),
    casa VARCHAR(20)
    )""");
  }

  static Future<void> crearTablaUsuariosMago(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS usuariosmago (
    idusuariosmago INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    idusuario INT,
    idmago INT,
    apodo VARCHAR(50)
    )""");
  }

}