import 'package:calculator_app/components/buttons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:math_expressions/math_expressions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> buttons = [
    'C',
    'DEL',
    '%',
    '/',
    '9',
    '8',
    '7',
    'x',
    '6',
    '5',
    '4',
    '-',
    '3',
    '2',
    '1',
    '+',
    '0',
    '.',
    'ANS',
    '=',
  ];

  final myTextStyle = TextStyle(fontSize: 30, color: Colors.deepPurple[900]);

  var userQuestion = '';
  var userAnswer = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],
      body: Column(
        children: [
          Expanded(
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(height: 50),
                  Container(
                    padding: EdgeInsets.all(20),
                    alignment: Alignment.centerLeft,
                    child: Text(userQuestion, style: TextStyle(fontSize: 20)),
                  ),
                  Container(
                    padding: EdgeInsets.all(20),
                    alignment: Alignment.centerRight,
                    child: Text(userAnswer, style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                ),
                itemCount: buttons.length,
                itemBuilder: (BuildContext context, int index) {
                  //CLEAR BUTTON
                  if (index == 0) {
                    return AppButton(
                      buttonTapped: () {
                        setState(() {
                          userQuestion = '';
                        });
                      },
                      butttonText: buttons[index],
                      color: Colors.green,
                      textColor: Colors.white,
                    );
                    // DELETE BUTTON
                  } else if (index == 1) {
                    return AppButton(
                      buttonTapped: () {
                        setState(() {
                          userQuestion = userQuestion.substring(
                            0,
                            userQuestion.length - 1,
                          );
                        });
                      },
                      butttonText: buttons[index],
                      color: Colors.red,
                      textColor: Colors.white,
                    );

                    // EQUAL BUTTON
                  } else if (index == buttons.length - 1) {
                    return AppButton(
                      buttonTapped: () {
                        setState(() {
                          equalPressed();
                        });
                      },
                      butttonText: buttons[index],
                      color: Colors.deepPurple,
                      textColor: Colors.white,
                    );
                    // REST OF THE BUTTONS
                  } else {
                    return AppButton(
                      buttonTapped: () {
                        setState(() {
                          userQuestion += buttons[index];
                        });
                      },
                      butttonText: buttons[index],
                      color: isOperator(buttons[index])
                          ? Colors.deepPurple
                          : Colors.deepPurple[50],
                      textColor: isOperator(buttons[index])
                          ? Colors.white
                          : Colors.deepPurple,
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool isOperator(String x) {
    if (x == '%' || x == '/' || x == 'x' || x == '-' || x == '+' || x == '=') {
      return true;
    }
    return false;
  }

  void equalPressed() {
    String finalQusetion = userQuestion;
    finalQusetion = finalQusetion.replaceAll('x', '*');

    ExpressionParser p = GrammarParser();
    Expression exp = p.parse(finalQusetion);

    var context = ContextModel();

    var evaluator = RealEvaluator(context);
    num eval = evaluator.evaluate(exp);

    userAnswer = eval.toString();
  }
}
