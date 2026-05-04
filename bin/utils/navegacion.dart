import 'dart:io';
import '../utils/pregunta_service.dart';
import '../entities/entities.dart';
import 'sesion.dart';
import 'casa.dart';
import '../entities/usuarioswizard.dart';

abstract class Navegacion {
  static String inicio = "principal";

  

  static String principal() {
    String opcion;
    do {
      stdout.writeln("""Elige una opción:
      1. Iniciar sesión.
      2. Registrarse.
      3. Salir.""");
      opcion = stdin.readLineSync() ?? "Error";
      if (opcion != "1" && opcion != "2" && opcion != "3") {
        stdout.writeln("Opción no válida");
      }
    } while (_opcionInvalida(opcion, 3));
    if (opcion == "1") {
      return "login";
    } else if (opcion == "2") {
      return "registro";
    } else {
      return "salir";
    }
  }

  static Future<String> registro() async {
    String nombre;
    String nick;
    String password;
    String casa;
    Map<String, String> datos = {};
    do {
      stdout.writeln("""Registro: introduce tu nombre""");
      nombre = stdin.readLineSync() ?? "Error";
      stdout.writeln("""Introduce tu usuario""");
      nick = stdin.readLineSync() ?? "Error";
      stdout.writeln("""Introduce tu contraseña""");
      password = stdin.readLineSync() ?? "Error";

      //SELECTOR DE CASA
      String opcionCasa;
      do {
        stdout.writeln("""
Elige tu casa:
1. Gryffindor
2. Slytherin
3. Ravenclaw
4. Hufflepuff
 """);
        opcionCasa = stdin.readLineSync() ?? '';

        switch (opcionCasa) {
          case "1":
            casa = "Gryffindor";
            break;
          case "2":
            casa = "Slytherin";
            break;
          case "3":
            casa = "Ravenclaw";
            break;
          case "4":
            casa = "Hufflepuff";
            break;
          default:
            print("Opción no válida");
            casa = "";
        }
      } while (casa.isEmpty);

      if (nombre.isEmpty || nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningún campo puede estar vacío");
      }
      if (password.length < 6) {
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres.");
      }
    } while (nombre.isEmpty ||
        nick.isEmpty ||
        password.isEmpty ||
        password.length < 6 ||
        casa.isEmpty);
    datos = {
      "nombre": nombre,
      "nick": nick,
      "password": password,
      "casa": casa,
    };
    bool registrado = await Usuario.registro(datos);
    if (registrado) {
      print(
        "Te has registrado correctamente y hemos ingresado 100 monedas en tu cuenta Gringots de regalo.",
      );
      print("Tu casa es: $casa");
      return "principal";
    } else {
      print("El usuario ya existe, vuelve a intentarlo.");
      return "registro";
    }
  }

  static Future<String> login() async {
    String? nick;
    String? password;
    do {
      stdout.writeln("""Logueate:
      Introduce tu usuario""");
      nick = stdin.readLineSync() ?? 'Error';
      stdout.writeln("Introduce tu contraseña");
      password = stdin.readLineSync() ?? 'Error';
      if (nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningún campo puede estar vacío");
      }
      if (password.length < 6) {
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
      }
    } while (nick.isEmpty || password.isEmpty || password.length < 6);
    bool logueado = await Sesion.login(nick, password);
    if (logueado) {
      print(
        "Bienvenido/a, ${Sesion.usuario!.nombre}, tienes ${Sesion.usuario!.monedas} monedas.",
      );
      return "home";
    } else {
      print("Datos incorrectos");
      return "login";
    }
  }

  static String home() {
    String? opcion;
    do {
      stdout.writeln("""Escoge una de estas opciones:
      1. Buscar mago
      2. Quiz mágico
      3. Datos sobre mi casa
      4. Salir""");
      opcion = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu opción");
    } while (_opcionInvalida(opcion, 5));

    switch (opcion) {
      case "1":
        return "buscar";
      case "2":
        return "juego";
      case "3":
        if (Sesion.usuario?.casa == null || Sesion.usuario!.casa.isEmpty) {
          print("Aún no tienes casa asignada.");
          return "home";
        } else {
          return "datos";
        }

      case "4":
        return "salir";
      default:
        return "principal";
    }
  }

  static Future buscar() async {
    print("Escribe el nombre o id del mago que quieres buscar");
    String respuesta = stdin.readLineSync() ?? "Error";
    Mago? mago = await Mago.obtenerMago(respuesta);
    if (mago == null) {
      print("Error: algo ha ido mal al obtener el mago");
      return "buscar";
    }
    print("""Has encontrado un mago!
    Nombre: ${mago.nombre}
    Casa: ${mago.casa}
    Actor: ${mago.actor}
    Imagen: ${mago.imagen}
    Fecha de nacimiento: ${mago.fechaNacimiento}
    """);
    //print("El valor de este mago es ${mago.valorarMago()}");
    String opcion;
    do {
      stdout.writeln("""¿Quieres comprarlo?
    1. Sí
    2. No. (Volver a home)""");
      opcion = stdin.readLineSync() ?? "Error";
      if (_opcionInvalida(opcion, 3)) {
        stdout.writeln("Opción no válida");
      }
    } while (_opcionInvalida(opcion, 3));
    if (opcion == "1") {
      int? oferta;
      do {
        //SI DECIDE COMPRARLO HACE UNA OFERTA
        print("Estupendo, ¿cuánto estás dispuesto a pagar por él?");
        String respuesta = stdin.readLineSync() ?? "Error";
        oferta = int.tryParse(respuesta);
        if (oferta == null) {
          print("Debes introducir un número entero.");
        } else if (oferta > Sesion.usuario!.monedas) {
          print("¡No tienes tantas monedas!");
        }
      } while (oferta == null || oferta > Sesion.usuario!.monedas);
      //mago.valorarMago() <= oferta; // SI LA OFERTA ES SUFICIENTE SE COMPRA
      bool comprado = mago.comprar();

      if (comprado) {
        bool yaTiene = await UsuariosWizard.tieneMago(
          Sesion.usuario!.iduser,
          mago.idmago,
        );

        if (yaTiene) {
          print("Ya tienes este mago");
          return "home";
        }

        Sesion.usuario!.restarMonedas(oferta); //resto las monedas

        await UsuariosWizard.guardarMago(Sesion.usuario!.iduser, mago.idmago);

        print("Has comprado el mago");
      }
    }
  }

  static Future<String> juego() async {
    if (PreguntaService.preguntas.isEmpty) {
      await PreguntaService.cargarPreguntasAleatorias();
    }

    if (PreguntaService.terminado()) {
      print("Juego terminado");
      print("Puntos: ${PreguntaService.puntos}");

      Sesion.usuario!.monedas += PreguntaService.puntos;

      await Usuario.actualizarMonedas(
        Sesion.usuario!.iduser,
        Sesion.usuario!.monedas,
      );

      return "home";
    }

    var p = PreguntaService.preguntaActual;

    print("/${p.pregunta}");
    print("A) ${p.respuestas[0]}");
    print("B) ${p.respuestas[1]}");
    print("C) ${p.respuestas[2]}");
    print("D) ${p.respuestas[3]}");

    stdout.write("Respuesta (a, b, c o d): ");
    String respuesta = stdin.readLineSync() ?? "";

    int respuestaUsuario = "ABCD".indexOf(respuesta.toUpperCase());

    if (respuestaUsuario == p.correcta) {
      print("###--- ¡Correcto! ---###");
      PreguntaService.sumarPuntos(10);
    } else {
      print("###--- Incorrecto :( ---###");
    }

    PreguntaService.siguientePregunta();

    return "juego";
  }

  static Future<String> datos() async {
    if (Sesion.usuario?.casa == null || Sesion.usuario!.casa.isEmpty) {
      print("Aún no tienes casa asignada.");
      return "home";
    }
    print(HouseService.infoAleatoria(Sesion.usuario!.casa));
    return "home";
  }
}

bool _opcionInvalida(String opcion, int numero) {
  return (int.tryParse(opcion) ?? 0) > numero ||
      (int.tryParse(opcion) ?? 0) < 1;
}
