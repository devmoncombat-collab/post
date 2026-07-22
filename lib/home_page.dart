import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  final Dio dio = Dio();

  final String url = "https://6a2f4979c9776ca6c0c55d96.mockapi.io/posts";

  String result = "Résultat ici...";

  // ---------------- DIO GET
  Future<void> dioGet() async {
    final res = await dio.get(url);

    setState(() {
      result = "DIO GET:\n${res.data}";
    });
  }

  // ---------------- HTTP GET
  Future<void> httpGet() async {
    final res = await http.get(Uri.parse(url));

    setState(() {
      result = "HTTP GET:\n${jsonDecode(res.body)}";
    });
  }

  // ---------------- DIO POST
  Future<void> dioPost() async {
    final res = await dio.post(
      url,
      data: {"title": "Post Dio", "body": "Créé avec Dio"},
    );

    setState(() {
      result = "DIO POST:\n${res.data}";
    });
  }

  // ---------------- HTTP POST
  Future<void> httpPost() async {
    final res = await http.post(
      Uri.parse(url),
      body: {"title": "Post HTTP", "body": "Créé avec HTTP"},
    );

    setState(() {
      result = "HTTP POST:\n${res.body}";
    });
  }

  // ---------------- DIO DELETE
  Future<void> dioDelete() async {
    final res = await dio.delete("$url/1");

    setState(() {
      result = "DIO DELETE:\n${res.data}";
    });
  }

  // ---------------- HTTP DELETE
  Future<void> httpDelete() async {
    final res = await http.delete(Uri.parse("$url/1"));

    setState(() {
      result = "HTTP DELETE:\n${res.body}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API HTTP vs DIO")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(child: SingleChildScrollView(child: Text(result))),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(onPressed: dioGet, child: const Text("DIO GET")),
                ElevatedButton(
                  onPressed: httpGet,
                  child: const Text("HTTP GET"),
                ),
                ElevatedButton(
                  onPressed: dioPost,
                  child: const Text("DIO POST"),
                ),
                ElevatedButton(
                  onPressed: httpPost,
                  child: const Text("HTTP POST"),
                ),
                ElevatedButton(
                  onPressed: dioDelete,
                  child: const Text("DIO DELETE"),
                ),
                ElevatedButton(
                  onPressed: httpDelete,
                  child: const Text("HTTP DELETE"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
