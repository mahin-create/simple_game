import 'package:flutter/material.dart';
import 'package:sample_game/result_page.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  double bluecardbutton = 0;
  double redcardbutton = 0;
  bool init = false;

  int playerA = 0;
  int playerB = 0;

  @override
  Widget build(BuildContext context) {
    if (init == false) {
      bluecardbutton = MediaQuery.of(context).size.height / 2;
      redcardbutton = MediaQuery.of(context).size.height / 2;

      init = true;
    }
    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            padding:  const EdgeInsets.all(0),
            onPressed: () {
              setState(() {
                bluecardbutton = bluecardbutton + 20;
                redcardbutton = redcardbutton - 20;
                playerB = playerB + 5;
                double winheight = MediaQuery.of(context).size.height - 70;
                if (bluecardbutton > winheight) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(score: playerB,player:  "Player B Win",),
                    ),
                  );
                }
              });
            },
            child: Container(
              color: Colors.blueAccent,
              height: bluecardbutton,
              width: double.infinity,
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 50, 10, 0),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'playerB',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      playerB.toString(),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          MaterialButton(
            padding: const EdgeInsets.all(0),
            onPressed: () {
              setState(() {
                redcardbutton = redcardbutton + 20;
                bluecardbutton = bluecardbutton - 20;
                playerA = playerA + 5;
                double winheight = MediaQuery.of(context).size.height - 70;
                if (redcardbutton > winheight) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(score: playerA,player: "Player A Win",),
                    ),
                  );
                }
              });
            },
            child: Container(
              color: Colors.redAccent,
              height: redcardbutton,
              width: double.infinity,
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Player A',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      playerA.toString(),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
