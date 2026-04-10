import 'package:flutter/material.dart';
void main() {
  runApp( MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: "Devoam",
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 199, 43, 168)),
          useMaterial3: true,
        ),
        home: MyHomePage(title: "First Page"),
    );
  }
  
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<StatefulWidget> createState()=> _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _ageConstroller = TextEditingController();
  String? _genre = "Homme";

  bool _codage = false;
  bool _design = false;
  bool _gaming = false;

  double _competence =   1.0;

  String _formation = "Informatique";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor:Theme.of(context).colorScheme.inversePrimary ,
      ),
      body:Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Saisir votre nom",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _nomController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Entrer votre nom"
              ),
            ),
            SizedBox(height: 12)  ,
            Text(
              "Saisir votre age",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: _ageConstroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Entrer votre age"
              ),
              keyboardType: TextInputType.number ,
            ),
            SizedBox(height: 12)  ,
            Text(
              "Genre :",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Radio<String>(
                  value: "Homme",
                  groupValue: _genre,
                  onChanged: (String? value){
                    setState(() {
                      _genre = value!;  
                    });
                  },
                ),
                Text("Homme"),
                SizedBox(width: 20)  ,
                Radio<String>(
                  value: "Femme",
                  groupValue: _genre,
                  onChanged: (String? value){
                    setState(() {
                      _genre = value!;  
                    });
                  },
                ),
                Text("Femme"),
              ],
            ),
            SizedBox(height: 12 )  ,

            Text(
              "Centres d'interet :",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            CheckboxListTile(
              title: Text("Codage"),
              value: _codage,
              onChanged: (bool? value) {
                setState(() {
                  _codage = value!;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            CheckboxListTile(
              title: Text("Design"),
              value: _design,
              onChanged: (bool? value) {
                setState(() {
                  _design = value!;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            CheckboxListTile(
              title: Text("Gaming"),
              value: _gaming,
              onChanged: (bool? value) {
                setState(() {
                  _gaming = value!;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),

            Text(
              "Niveau de compétence :",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Text("Débutant"),
                Expanded(
                  child: Slider(
                    value: _competence,
                    min: 1.0,
                    max: 5.0,
                    divisions: 4,
                    onChanged: (double value) {
                      setState(() {
                        _competence = value;
                      });
                    },
                  ),
                ),
              ],
            ),
             SizedBox(height: 12)  ,

             Text(
              "Formation :",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
             ),
             DropdownButton<String>(
               value: _formation,
              
               onChanged: (String?newValue) {
                 setState(() {
                   _formation = newValue!;
                 });
               },
               items:<String>["Informatique", "Design", "Marketing", "Finance"]
                 .map<DropdownMenuItem<String>>((String value) {
                   return DropdownMenuItem<String>(
                     value: value,
                     child: Text(value),
                   );
                 }).toList(),
             ),

            SizedBox(height: 12)  ,
            Center(
              child: ElevatedButton(
                onPressed: (){
                  String nom = _nomController.text;
                  String age = _ageConstroller.text;
                  String genre = _genre ?? "Non spécifié";

                  ScaffoldMessenger.of( context).showSnackBar(
                    SnackBar(content: Text("Bonjour $nom, vous avez $age ans")),
                  );
                },
                child: Text("Valider"),
                ),
            ),
          ],
        ),
         ),
      ),
    );
           
  }
  @override
  void dispose() {
    _nomController.dispose();
    _ageConstroller.dispose();
    super.dispose();
  }
}