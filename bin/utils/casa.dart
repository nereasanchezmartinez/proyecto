import 'dart:convert';
import 'dart:io';
import 'dart:math';

class HouseService {
  static Map<String, dynamic>? _data;

  static Future<void> cargar() async {
    final file = File('casas.json');
    final jsonString = await file.readAsString();
    _data = json.decode(jsonString);
  }

  static String infoAleatoria(String casa) {
    final house = _data?[casa];

    if (house == null) {
      return "No hay datos de esta casa";
    }

    final rand = Random();

    final valores = house['valores'];
    final curiosidades = house['curiosidades'];
    final hechos = house['hechos_raros'];

    return """
      ###___ CASA: $casa ___###

        -> ${house['descripcion']}

        -> Valor: ${valores[rand.nextInt(valores.length)]}

        -> Curiosidad: ${curiosidades[rand.nextInt(curiosidades.length)]}

        -> Hecho raro: ${hechos[rand.nextInt(hechos.length)]}
      """;
  }
  
}
