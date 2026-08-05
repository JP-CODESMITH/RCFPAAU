import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  bool showDetails = false;

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (showDetails) {
      content = const Center(
        child: Text(
          """Brief History Of RCF-PAAU 

It all started in the year 2000, in Kogi State University. By the Grace of God, we started in the lecturer's quarters in the living room of Mr. Sola Owolabi, who was in the faculty of Arts and Humanities Kogi State University, Anyigba. We were ten in number that started the fellowship and we are: 
1. Pastor Adeolu O.F
2. Mr. Sola Owonbi
3. Mrs. Owonbi 
4. Sis. Lara Adeyemi 
5. Sis. Seyi
6. Bro Ibukun
7. Bro Joseph 
8. Bro Rasheed 
9. Bro Peter 
10. Mrs. Awoniyi
    The fellowship was formally called the Redeemed Campus Fellowship, but later changed to the Redeemed Christian Fellowship. Bro Ibukun took it upon himself, to visit the RCF of the Federal Polytechnic, Idah and got the details on how the fellowship should be run. He later became the first president of RCF, Anyigba. 
Pastor Adeolu Oluwagbenga stopped as a pioneer, also, the spiritual father if the fellowship. 
The pioneer and spiritual father , Pastor Adeolu Oluwagbenga used to encourage us with these words: "Despise not the days of little beginnings". God showed pastor Adeolu Oluwagbenga many glorious visions concerning the fellowship, including that of RCF structure and how it will look like. The visions came to pass during the 7th tenure of the fellowship's Executive House. Ever since then God has been moving mightily in the Fellowship, and the fellowship, and the fellowship has been experiencing tremendous growth in every aspect. 
TO GOD BE THE GLORY. AMEN.""",
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.justify,
        ),
      );
    } else {
      content = const Center(
        child: Text(
          """RCF CONFESSION PIDGIN

I be RCFITE
I be pikin of baba God 
Dem don wire me to make am
My horn dey twale like horse wey get horn 
I no dey carry last unto say I dey gallant gidigba
No shaking 
No moving 
No lele
Correct role model

RCF CONFESSION 

I am an RCFITE, I am a breed of the Lord
I am configured for success my horn is exalted like that of a unicorn
I can never be disadvantaged because I am an unbeatable role model
""",
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.justify,
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => setState(() => showDetails = false),
                    child: const Text('RCF Confession'),
                  ),
                  ElevatedButton(
                    onPressed: () => setState(() => showDetails = true),
                    child: const Text('History'),
                  ),
                ],
              ),
              Expanded(child: SingleChildScrollView(child: content)),
            ],
          ),
        ),
      ),
    );
  }
}
