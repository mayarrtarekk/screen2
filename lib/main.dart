import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    List<String> names = [
      'mayar','mohammed','malak','ali','mai',
      'mayar','mohammed','malak','ali','mai',
      'manar','nesmaa','ghada','fatma'
    ];

    List<String> message = [
      'hello','hi','how are you','hi','hello',
      'hello','hi','how are you','hi','hello',
      'helooooooooooo','how are you','i luv u ','hi'
    ];


    List<String> filters = [
      "All",
      "Unread",
      "Groups",
      "Friends",
      "College"
      "Family",
      "Community"
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text(
            'WhatsApp',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 10),
            Icon(Icons.more_vert, color: Colors.white),
          ],
        ),

        body: Column(
          children: [



            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(

                children: List.generate(
                  filters.length,
                      (index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Chip(
                      label: Text(filters[index]),
                      backgroundColor: index == 0
                          ? Colors.green.shade200
                          : Colors.grey.shade200,
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: names.length,
                itemBuilder: (context, index) => ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.green,
                    foregroundImage: AssetImage('images/mayar.webp',),
                  ),
                  title: Text(
                    names[index],
                    style: const TextStyle(fontSize: 20),
                  ),
                  subtitle: Text(
                    message[index],
                    style: const TextStyle(fontSize: 16),
                  ),
                  trailing: const Text('10:30 pm'),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          onPressed: (){},child: Icon(Icons.message),),
      ),
    );
  }
}