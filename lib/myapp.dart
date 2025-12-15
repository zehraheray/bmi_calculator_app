import 'package:flutter/material.dart';
import 'calculate.dart';       // Sonuç ekranını çağırır
import 'calculate_page.dart'; // Hesaplama mantığını çağırır
//import 'package:hexcolor/hexcolor.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI CALCULATOR',
      theme: ThemeData.dark().copyWith(
        primaryColor: const Color.fromARGB(255, 84, 8, 99),
        scaffoldBackgroundColor: const Color.fromARGB(255, 84, 8, 99),
        appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 84, 8, 99),
        ),
      ),
      home: const MyHomePage(title: 'BMI CALCULATOR'),
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

enum Gender { male, female }

class _MyHomePageState extends State<MyHomePage> {
  Gender? selectedGender; 
  int _height = 180;
  int _weight = 80;
  int _age = 19;

  final Color kActiveCardColor = const Color.fromARGB(255, 67, 7, 120);
  final Color kInactiveCardColor = const Color.fromARGB(255, 96, 123, 143);
  final Color kBottomContainerColor = const Color.fromARGB(255, 222, 26, 88);

  void _increaseAge() { setState(() { _age++; }); }
  void _decreaseAge() { setState(() { _age--; }); }
  void _increaseWeight() { setState(() { _weight++; }); }
  void _decreaseWeight() { setState(() { _weight--; }); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: GestureDetector(
                    onTap: () { setState(() { selectedGender = Gender.male; }); },
                    child: ReusableCard(
                      colour: selectedGender == Gender.male ? kActiveCardColor : kInactiveCardColor,
                      cardChild: const IconContent(icon: Icons.male, label: 'MALE'),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () { setState(() { selectedGender = Gender.female; }); },
                    child: ReusableCard(
                      colour: selectedGender == Gender.female ? kActiveCardColor : kInactiveCardColor,
                      cardChild: const IconContent(icon: Icons.female, label: 'FEMALE'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ReusableCard(
              colour: kActiveCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text('HEIGHT', style: TextStyle(fontSize: 18.0, color: Color(0xFF8D8E98))),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: <Widget>[
                      Text(_height.toString(), style: const TextStyle(fontSize: 50.0, fontWeight: FontWeight.w900)),
                      const Text('cm', style: TextStyle(fontSize: 18.0, color: Color(0xFF8D8E98))),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: const Color.fromARGB(255, 146, 72, 122),
                      thumbColor: const Color.fromARGB(255, 228, 155, 166),
                      overlayColor: const Color.fromARGB(41, 255, 211, 213),
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 15.0),
                      overlayShape: const RoundSliderOverlayShape(overlayRadius: 30.0),
                    ),
                    child: Slider(
                      value: _height.toDouble(),
                      min: 1.0, 
                      max: 300.0,
                      onChanged: (double newValue) {
                        setState(() { _height = newValue.round(); });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: ReusableCard(
                    colour: kActiveCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('WEIGHT', style: TextStyle(fontSize: 18.0, color: Color(0xFF8D8E98))),
                        Text(_weight.toString(), style: const TextStyle(fontSize: 50.0, fontWeight: FontWeight.w900)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(icon: Icons.remove, onPressed: _decreaseWeight),
                            const SizedBox(width: 10.0),
                            RoundIconButton(icon: Icons.add, onPressed: _increaseWeight),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ReusableCard(
                    colour: kActiveCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('AGE', style: TextStyle(fontSize: 18.0, color: Color(0xFF8D8E98))),
                        Text(_age.toString(), style: const TextStyle(fontSize: 50.0, fontWeight: FontWeight.w900)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(icon: Icons.remove, onPressed: _decreaseAge),
                            const SizedBox(width: 10.0),
                            RoundIconButton(icon: Icons.add, onPressed: _increaseAge),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          GestureDetector(
            onTap: () {
              
              CalculatorBrain calc = CalculatorBrain(height: _height, weight: _weight);
              
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultsPage(
                    bmiResult: calc.calculateBMI(),
                    resultText: calc.getResult(),
                    interpretation: calc.getInterpretation(),
                  ),
                ),
              );
            },
            child: Container(
              color: kBottomContainerColor,
              margin: const EdgeInsets.only(top: 10.0),
              width: double.infinity,
              height: 80.0,
              padding: const EdgeInsets.only(bottom: 20.0),
              child: const Center(
                child: Text('CALCULATE', style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ReusableCard extends StatelessWidget {
  final Color colour;
  final Widget cardChild;
  const ReusableCard({super.key, required this.colour, required this.cardChild});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: colour,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: cardChild,
    );
  }
}

class IconContent extends StatelessWidget {
  final IconData icon;
  final String label;
  const IconContent({super.key, required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Icon(icon, size: 80.0),
        const SizedBox(height: 15.0),
        Text(label, style: const TextStyle(fontSize: 18.0, color: Color(0xFF8D8E98))),
      ],
    );
  }
}

class RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const RoundIconButton({super.key, required this.icon, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      elevation: 0.0,
      onPressed: onPressed,
      constraints: const BoxConstraints.tightFor(width: 56.0, height: 56.0),
      shape: const CircleBorder(),
      fillColor: const Color(0xFF4C4F5E),
      child: Icon(icon),
    );
  }
}