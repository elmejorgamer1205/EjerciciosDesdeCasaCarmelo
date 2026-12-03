import 'package:ejercicios_desde_casa_carmelo/Job%20Opportunity/model/details.dart';
import 'package:ejercicios_desde_casa_carmelo/Job%20Opportunity/screens/details_screen.dart';
import 'package:flutter/material.dart';

class ConfigScreen extends StatefulWidget {
  const ConfigScreen({super.key});

  @override
  State<ConfigScreen> createState() => _ConfigScreenState();
}

class _ConfigScreenState extends State<ConfigScreen> {
  final _formKey = GlobalKey<FormState>();
  var job = "";
  bool remote = false;
  bool flutter = false;
  bool android = false;
  bool ios = false;
  RangeValues salario = const RangeValues(20, 40);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sharing opportunities'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              validator: (value) {
                String? result;
                if (value == null || value.isEmpty) {
                  result = 'Este campo no puede estar vacío';
                } else if (value.length <= 2) {
                  result = 'Este campo debe ser mayor de dos caracteres';
                }
                setState(() {
                  job = value!;
                });
                return result;
              },
              decoration: const InputDecoration(labelText: "Job Title"),
            ),
            SwitchListTile(
              value: remote,
              title: const Text("Remote"),
              onChanged: (value) => setState(() {
                remote = value;
              }),
            ),
            const Divider(),
            const Text("Coding experience in", textAlign: TextAlign.center),
            CheckboxListTile(
              value: flutter,
              title: const Text("Flutter"),
              onChanged: (value) => setState(() {
                flutter = value!;
              }),
            ),
            CheckboxListTile(
              value: android,
              title: const Text("Android"),
              onChanged: (value) => setState(() {
                android = value!;
              }),
            ),
            CheckboxListTile(
              value: ios,
              title: const Text("IOS"),
              onChanged: (value) => setState(() {
                ios = value!;
              }),
            ),
            const Text("Salary", textAlign: TextAlign.center),
            RangeSlider(
              min: 0,
              max: 100,
              divisions: 10,
              labels: RangeLabels(
                salario.start.round().toString(),
                salario.end.round().toString(),
              ),
              values: salario,
              onChanged: (value) => setState(() {
                salario = value;
              }),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(
                        details: Details(
                          job,
                          remote,
                          flutter,
                          android,
                          ios,
                          salario,
                        ),
                      ),
                    ),
                  );
                }
              },
              child: const Text('Enviar'),
            ),
          ],
        ),
      ),
    );
  }
}
