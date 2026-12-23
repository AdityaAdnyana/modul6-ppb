import 'package:flutter/material.dart';
import 'package:jurnal_modul_6/tech_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<TechModel> dataTech = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: dataTech.isEmpty
          ? const Center(child: Text("Belum ada data teknologi"))
          : ListView.builder(
              itemCount: dataTech.length,
              itemBuilder: (context, index) {
                final TechModel item = dataTech[index];

                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(
                      item.color ?? Colors.blue.toARGB32(),
                    ),
                  ),
                  title: Text(item.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Platform: ${item.platform} | Lang: ${item.lang}"),
                      Text(
                        "${item.date?.day}/${item.date?.month}/${item.date?.year}",
                      ),
                    ],
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${item.name} Clicked"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text("FAB Clicked"),
              action: SnackBarAction(
                label: "Add",
                onPressed: () {
                  _showAddFormDialog(context);
                },
              ),
              duration: const Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showAddFormDialog(BuildContext context) async {
    final TechModel? newTech = await showDialog<TechModel>(
      context: context,
      builder: (BuildContext context) => const _AddTechDialog(),
    );

    if (newTech != null && mounted) {
      setState(() {
        dataTech.add(newTech);
      });
    }
  }
}

class _AddTechDialog extends StatefulWidget {
  const _AddTechDialog();

  @override
  State<_AddTechDialog> createState() => _AddTechDialogState();
}

class _AddTechDialogState extends State<_AddTechDialog> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController platformController = TextEditingController();
  final TextEditingController langController = TextEditingController();

  DateTime? selectedDate;
  int? selectedColors;

  final List<Color> listWarna = [
    Colors.red,
    Colors.deepPurple,
    Colors.blue,
    Colors.green,
    Colors.greenAccent,
    Colors.black,
    Colors.white,
    Colors.indigo,
  ];

  @override
  void dispose() {
    nameController.dispose();
    platformController.dispose();
    langController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Add New Tech",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(hintText: "Tech Name"),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: platformController,
                decoration: const InputDecoration(hintText: "Platform"),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: langController,
                decoration: const InputDecoration(hintText: "Lang"),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedDate == null
                        ? "No Date Selected"
                        : "${selectedDate?.day}/${selectedDate?.month}/${selectedDate?.year}",
                  ),
                  OutlinedButton(
                    onPressed: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(9999),
                      );

                      if (picked != null && mounted) {
                        setState(() {
                          selectedDate = picked;
                        });
                      }
                    },
                    child: const Text("Select Date"),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<Color>(
                hint: const Text("Select Color"),
                items: listWarna.map((Color color) {
                  return DropdownMenuItem<Color>(
                    value: color,
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: color,
                            border: Border.all(color: Colors.black26),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (color) {
                  setState(() {
                    selectedColors = color?.toARGB32();
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () {
                      if (nameController.text.isEmpty ||
                          langController.text.isEmpty ||
                          platformController.text.isEmpty ||
                          selectedColors == null ||
                          selectedDate == null) {
                        return;
                      }

                      Navigator.pop(
                        context,
                        TechModel(
                          name: nameController.text,
                          platform: platformController.text,
                          lang: langController.text,
                          date: selectedDate,
                          color: selectedColors,
                        ),
                      );
                    },
                    child: const Text("Save"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
