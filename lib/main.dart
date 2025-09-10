import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Basic Row and Column"),
          centerTitle: true,
          backgroundColor: Colors.purple,
            actions: [
              IconButton(onPressed: (){}, icon: Icon(Icons.search)),
              IconButton(onPressed: (){}, icon: Icon(Icons.language))
            ],
            titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          )
        ),
        drawer: Drawer(
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8),
                      color: Colors.green[200],
                      width: double.infinity,
                      child: const Text(
                        "Strawberry Pavlova",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                    const Text(
                      "Pavlova is a meringue-based dessert named after the "
                          "Russian ballerina Anna Pavlova. Pavlova features a "
                          "crisp crust and soft, light inside, topped with fruit "
                          "and whipped cream.",
                      style: TextStyle(fontSize: 14),

                    ),

                    const SizedBox(height: 10),

                    Row(
                        children: const [
                          Icon(Icons.star, color: Colors.red, size: 18),
                          Icon(Icons.star, color: Colors.red, size: 18),
                          Icon(Icons.star, color: Colors.red, size: 18),
                          Icon(Icons.star, color: Colors.red, size: 18),
                          Icon(Icons.star_border, color: Colors.red, size: 18),
                          SizedBox(width: 8),
                          Text("170 Reviews"),
                        ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _InfoItem(label: "PREP:", value: "25 min"),
                        _InfoItem(label: "COOK:", value: "1 hr"),
                        _InfoItem(label: "FEEDS:", value: "4-6"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              // RIGHT SIDE: Image
              Expanded(
                flex: 1,
                child: Image.asset(
                  "/images/strawberries.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _InfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.red)),
      ],
    );
  }
}
