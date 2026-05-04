import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:math';
import '../utils/utils.dart';
import 'package:mysql1/mysql1.dart';


class Mago extends ModelClass {
  late int idmago;
  String? nombre;
  String? casa;
  String? actor;
  String? imagen;
  String? fechaNacimiento;

  @override
  String tableName = 'mago';
  @override
  String primaryKey = "idmago";

  Mago({
    required this.idmago,
    required this.nombre,
    required this.casa,
    required this.actor,
    required this.imagen,
    required this.fechaNacimiento,
  });
  

  Mago.fromApi(Map<String, dynamic> data)
    : idmago = 0,
      nombre = data['name'] ?? '',
      casa = data['house'] ?? '',
      actor = data['actor'] ?? '',
      imagen = data['image'] ?? '',
      fechaNacimiento = data['dateOfBirth'] ?? '';

  Mago.fromDataBase(ResultRow row) {
    idmago = row['idmago'] ?? 0;
    nombre = (row['name'] ?? '').toString();
    casa = (row['house'] ??'').toString();
    actor = (row['actor'] ??'').toString();
    imagen = (row['image'] ??'').toString();
    fechaNacimiento = (row['dateOfBirth']??'').toString();
  }

  @override
  Mago fromDataBase(ResultRow row) => Mago.fromDataBase(row);

  static Future<Mago?> obtenerMago(String identificador) async {
    var url = Uri.parse(
      "https://hp-api.onrender.com/api/characters",
    );

    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      List<Mago> magos =
          data.map<Mago>((e) => Mago.fromApi(e)).toList();

      try {
        return magos.firstWhere(
          (m) =>
              (m.nombre ?? '').toLowerCase() ==
              identificador.toLowerCase(),
        );
      } catch (_) {
        return null;
      }
    } return null;
}



int valorarMago(String casa) {
  int base = Random().nextInt(100);

  switch (casa) {
    case "Gryffindor":
      base += 20;
      break;
    case "Ravenclaw":
      base += 15;
      break;
    case "Slytherin":
      base += 18;
      break;
    case "Hufflepuff":
      base += 10;
      break;
  }

  return base;
}

bool comprar() {
  print("Mago añadido a tu colección");
  return true;
}
}