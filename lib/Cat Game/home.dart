import 'package:ejercicios_desde_casa_carmelo/Cat%20Game/terms_conditions.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.45,
              child: Center(
                child: Image.asset(
                  "assets/images/png/logo.png",
                  width: 250,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 50,
                vertical: 15,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Este campo no puede estar vacío";
                        } else if (value.length < 3 || value.length > 8) {
                          return "Debe tener entre 3 y 8 caracteres";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        labelText: "First Name",
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Este campo no puede estar vacío";
                        } else if (value.length < 3 || value.length > 8) {
                          return "Debe tener entre 3 y 8 caracteres";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        labelText: "Last Name",
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Este campo no puede estar vacío";
                        }
                        final int? edad = int.tryParse(value);
                        if (edad == null) {
                          return "Introduce un número válido";
                        }
                        if (edad < 18 || edad > 100) {
                          return "La edad debe estar entre 18 y 100 años";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        labelText: "Age",
                      ),
                    ),

                    const SizedBox(height: 26),

                    ElevatedButton.icon(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TermsConditionsScreen(),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.gamepad),
                      label: const Text("Go!!"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}