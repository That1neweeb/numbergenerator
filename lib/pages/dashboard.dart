import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/pages/dashboard_viewmodel.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final DashboardViewmodel dashboardViewmodel = DashboardViewmodel();
  final _gap = SizedBox(height: 10);
  // Part of widget lifecyle called after state object is created
  @override
  void initState() {
    super.initState();
    dashboardViewmodel.numbergenerator();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Number generator"))),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  minimumSize: Size(150, 60),
                  textStyle: TextStyle(fontSize: 30),
                ),
                onPressed: () {
                  setState(() {
                    dashboardViewmodel.checkAnswer(
                      dashboardViewmodel.firstNumber,
                    );
                  });
                },
                child: Text("${dashboardViewmodel.firstNumber}"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(150, 60),
                  backgroundColor: Colors.amber,
                  textStyle: TextStyle(fontSize: 30),
                ),
                onPressed: () {
                  setState(() {
                    dashboardViewmodel.checkAnswer(
                      dashboardViewmodel.secondNumber,
                    );
                  });
                },
                child: Text("${dashboardViewmodel.secondNumber}"),
              ),
            ],
          ),
          _gap,
          if (dashboardViewmodel.gameOver) ...[
            Text(
              "Result: \n \nCorrect: ${dashboardViewmodel.correct} \nIncorrect: ${dashboardViewmodel.incorrect}",
              style: TextStyle(fontSize: 18),
            ),
            _gap,
            Text(dashboardViewmodel.result, style: TextStyle(fontSize: 20)),
            _gap,
            ElevatedButton(
              onPressed: () {
                setState(() {
                  dashboardViewmodel.clearGame();
                });
              },
              child: Text("Try again", style: TextStyle(fontSize: 20)),
            ),
          ],
        ],
      ),
    );
  }
}
