import 'dart:io';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late WebSocketChannel channel;
  final controller = TextEditingController();

  List<String> message = [];

  @override
  void initState() {
    super.initState();

    channel = WebSocketChannel.connect(Uri.parse("wss://wssimple.arinov.com"));

    channel.stream.listen((event) {
      setState(() {
        message.add(event.toString());
      });
    });
  }
  @override
void dispose() {
  channel.sink.close();
  controller.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context) {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text("WebSocket ListView Example")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: message.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(message[index]),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Kirim pesan",
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final text = controller.text;
                if (text.isNotEmpty) {
                  channel.sink.add(text);
                  controller.clear();
                }
              },
              child: Text("Kirim"),
            ),
          ],
        ),
      ),
    ),
  );
}

}