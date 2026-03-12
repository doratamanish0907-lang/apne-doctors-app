import 'package:flutter/material.dart';

class SymptomCheckerScreen extends StatefulWidget {
  const SymptomCheckerScreen({super.key});

  @override
  State<SymptomCheckerScreen> createState() => _SymptomCheckerScreenState();
}

class _SymptomCheckerScreenState extends State<SymptomCheckerScreen> {

  final TextEditingController symptomController = TextEditingController();

  String recommendedDoctor = "";
  String possibleDisease = "";

  // Simple AI-style mapping
  final Map<String, Map<String, String>> symptomDatabase = {

    "fever": {
      "disease": "Flu",
      "doctor": "General Physician"
    },

    "cough": {
      "disease": "Cold / Flu",
      "doctor": "General Physician"
    },

    "headache": {
      "disease": "Migraine",
      "doctor": "Neurologist"
    },

    "skin rash": {
      "disease": "Dermatitis",
      "doctor": "Dermatologist"
    },

    "itching": {
      "disease": "Allergy",
      "doctor": "Dermatologist"
    },

    "chest pain": {
      "disease": "Heart-related issue",
      "doctor": "Cardiologist"
    },
  };

  void analyzeSymptoms() {

    String input = symptomController.text.toLowerCase();

    for (var key in symptomDatabase.keys) {

      if (input.contains(key)) {

        setState(() {
          possibleDisease = symptomDatabase[key]!["disease"]!;
          recommendedDoctor = symptomDatabase[key]!["doctor"]!;
        });

        return;
      }
    }

    setState(() {
      possibleDisease = "Unknown condition";
      recommendedDoctor = "General Physician";
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Symptom Checker"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TextField(
              controller: symptomController,
              decoration: const InputDecoration(
                labelText: "Enter symptoms (e.g. fever, headache)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: analyzeSymptoms,
                child: const Text("Analyze Symptoms"),
              ),
            ),

            const SizedBox(height: 30),

            if (possibleDisease.isNotEmpty)
              Text(
                "Possible Disease: $possibleDisease",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const SizedBox(height: 10),

            if (recommendedDoctor.isNotEmpty)
              Text(
                "Recommended Specialist: $recommendedDoctor",
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),

          ],
        ),
      ),
    );
  }
}