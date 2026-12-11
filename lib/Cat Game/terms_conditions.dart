import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_lorem/flutter_lorem.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  @override
  Widget build(BuildContext context) {
    final String _terminos = lorem(paragraphs: 3, words: 300);
    return Scaffold(
      appBar: AppBar(
        title: Text("Terminos y Condiciones"),
        centerTitle: true,
      ),
      body: Container(
        child: Column(
          children: [
            Text("")
          ],
        ),
      ),
    );
  }
}

/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[] TOOD: Funcionalidad del slider. 
[] TODO: Mi código es legible y está bien comentando.
 */
