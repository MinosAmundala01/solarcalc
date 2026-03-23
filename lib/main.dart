import 'package:flutter/material.dart';

void main() => runApp(SolarCalcApp());

class SolarCalcApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF4EEEE), 
      ),
      home: SolarCalcHome(),
    );
  }
}

class SolarCalcHome extends StatefulWidget {
  @override
  _SolarCalcHomeState createState() => _SolarCalcHomeState();
}

class _SolarCalcHomeState extends State<SolarCalcHome> {
  final TextEditingController _wattController = TextEditingController();
  final TextEditingController _ampController = TextEditingController();
  final TextEditingController _batController = TextEditingController();
  final TextEditingController _outController = TextEditingController();

  String _chargeResult = "0h";
  String _autoResult = "0h";
  bool _isSurcharge = false;

  void _calculer() {
    setState(() {
      try {
        double watt = double.parse(_wattController.text);
        double amp = double.parse(_ampController.text);
        double bat = double.parse(_batController.text);
        double out = double.parse(_outController.text);

        if ((watt / 12) > amp) {
          _isSurcharge = true;
          _chargeResult = "surcharge";
          _autoResult = "surcharge";
        } else {
          _isSurcharge = false;
          double charge = (bat * 12) / watt;
          double autonomie = (bat * 12) / out;
          
          _chargeResult = "${charge.toStringAsFixed(1)}h";
          _autoResult = "${autonomie.toStringAsFixed(1)}h";
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Les valeurs saisies doivent être des chiffres"), // [cite: 38]
            backgroundColor: Color(0xFFEF290B),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          children: [
            Text(
              "SolarCalc",
              style: TextStyle(
                fontFamily: 'Kavoon',
                fontSize: 24,
                color: Color(0xFF21335D),
              ),
            ),
            SizedBox(height: 30),
            
            _buildInput(_wattController, "Puissance panneaux solaire (watt)"),
            _buildInput(_ampController, "Ampérage contrôleur"),
            _buildInput(_batController, "Capacité batterie (AH)"),
            _buildInput(_outController, "Puissance de sortie"),
            
            SizedBox(height: 20),
            
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _calculer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF21335D), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: Text("calculer", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            
            SizedBox(height: 30),
          
            _buildResultRow("Temps de charge min.", _chargeResult),
            Divider(),
            _buildResultRow("Période d'autonomie", _autoResult),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(fontFamily: 'Inter', fontSize: 14), // 
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Inter', 
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: _isSurcharge ? Color(0xFFEF290B) : Colors.black, // Couleur rouge si surcharge 
            ),
          ),
        ],
      ),
    );
  }
}
