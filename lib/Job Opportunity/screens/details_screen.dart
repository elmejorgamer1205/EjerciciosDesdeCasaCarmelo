import 'package:ejercicios_desde_casa_carmelo/Job%20Opportunity/model/details.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  Details details;
  DetailsScreen({super.key,required this .details});
  
  @override
  Widget build(BuildContext context) {

    String buildExperienceText({
      required bool hasFlutter,
      required bool hasAndroid,
      required bool hasIos,
    }) {
      final skills = [
        if (hasFlutter) 'Flutter',
        if (hasAndroid) 'Android',
        if (hasIos) 'iOS',
      ];

      if (skills.isEmpty) {
        return 'No experience specified';
      }

      if (skills.length == 1) {
        return 'Experience in ${skills.first}';
      }

      final lastSkill = skills.removeLast();
      return 'Experience in ${skills.join(', ')} and $lastSkill';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sharing opportunities'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .start,
          children: [
            Text(details.valueTextField),
            Text(details.remote == true ? "100% Remote" : "0% Remote"),
            Text(buildExperienceText(hasFlutter: details.flutter, hasAndroid: details.android, hasIos: details.ios),style: TextStyle(fontSize: 16)),
            Text("Salary from ${details.rangeValues.start.round()}k to ${details.rangeValues.end.round()}k")
          ],
        ),
      ),
    );
  }
}
