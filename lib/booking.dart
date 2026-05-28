import 'package:flutter/material.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Suite Room"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [

            Image.asset(
              "images/kamarhotel.jpg",
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 15),

            const Text(
              "\$100",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              "Suite, 1 King Size Bed",
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  showDialog(
                    context: context,

                    builder: (context){
                      return AlertDialog(

                        title: const Text(
                          "Confirm Booking",
                        ),

                        content: const Text(
                          "Do you want to book this Suite Room for \$100/night ?",
                        ),

                        actions: [

                          TextButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },

                            child: const Text("No"),
                          ),

                          TextButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },

                            child: const Text("Book On"),
                          ),

                        ],
                      );
                    },
                  );
                },

                child: const Text(
                  "Book Now",
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}