import 'package:flutter/material.dart';
import 'stateless_page.dart';

class StatefulPage extends StatefulWidget {
  @override
  _StatefulPageState createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  List<String> tugas = [
    "Belajar Flutter",
    "Kerjakan Laporan",
  ];

  TextEditingController controller = TextEditingController();

  void tambahTugas() {
    if (controller.text.isNotEmpty) {
      setState(() {
        tugas.add(controller.text);
        controller.clear();
      });
    }
  }

  void hapusTugas(int index) {
    setState(() {
      tugas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Manajemen Tugas")),
      drawer: buildDrawer(context),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade200, Colors.red.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        labelText: "Tambah tugas",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: tambahTugas,
                    child: Text("Tambah"),
                  )
                ],
              ),
              SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: tugas.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        title: Text(tugas[index]),
                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () => hapusTugas(index),
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}