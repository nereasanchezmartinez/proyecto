class Pregunta {
  final String pregunta;
  final List<String> respuestas;
  final int correcta;

  Pregunta ({
    required this.pregunta,
    required this.respuestas,
    required this.correcta
  });

  

  factory Pregunta.fromJson(Map<String, dynamic> json){
    return Pregunta(
      pregunta: json['pregunta'],
      respuestas: List<String>.from(json['respuestas']),
      correcta: json['correcta'],
    );
  }
}