import 'dart:io';
import 'dart:convert';
import '../entities/pregunta.dart';



class PreguntaService {

  static List<Pregunta> preguntas = [];
  static int indicePregunta = 0;
  static int puntos = 0;

  //Cargar preguntas del JSON

  static Future<void> cargarPreguntasAleatorias() async {
    final archivo = File('preguntas.json');
    final contenido = await archivo.readAsString();
    

    List data = jsonDecode(contenido);

    preguntas =
        data.map((e) => Pregunta.fromJson(e)).toList();

    preguntas.shuffle();

    preguntas = preguntas.take(10).toList();

    indicePregunta = 0;
    puntos = 0; 
  }
  static Pregunta get preguntaActual => preguntas[indicePregunta];

  static void siguientePregunta() {
    indicePregunta++;
  }

  static bool terminado() {
    return preguntas.isEmpty || indicePregunta >= preguntas.length;
  }

  static void sumarPuntos(int cantidad) {
    puntos += cantidad;
  }
}