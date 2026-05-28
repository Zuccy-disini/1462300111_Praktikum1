import 'package:flutter/material.dart';
import 'booking.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Xihire"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [

            Image.asset(
              "images/hotel.jpg",
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 15),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,

                children: [

                  kamarCard("Suite Room", "\$100"),
                  kamarCard("Villa Room", "\$200"),
                  kamarCard("VIP Room", "\$300"),
                  kamarCard("Family Room", "\$500"),

                ],
              ),
            ),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const BookingPage(),
                    ),
                  );

                },

                child: const Text("Book Now"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget kamarCard(String nama, String harga){

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(),
      ),

      child: Column(
        children: [

          Expanded(
            child: Image.asset(
              "images/kamarhotel.jpg",
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            nama,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(harga),

        ],
      ),
    );
  }
}