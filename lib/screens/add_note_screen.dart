import 'package:flutter/material.dart';
import '../models/note.dart';
import '../db/database_helper.dart';
import '../services/category_predictor.dart';

class AddNoteScreen extends StatefulWidget {
  @override
  _AddNoteScreenState createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  String? _autoCategory;
  String? _selectedCategory;
  bool _userOverride = false;

  final List<String> categories = [
    "Finance",
    "Ideas",
    "Personal",
    "Study",
    "Work",
  ];

  bool _mlReady = false;

  @override
  void initState() {
    super.initState();
    _initializeML();

    _titleController.addListener(_predictCategory);
    _contentController.addListener(_predictCategory);
  }

  Future<void> _initializeML() async {
    await CategoryPredictor.initialize();
    setState(() {
      _mlReady = true;
    });
  }

  Future<void> _predictCategory() async {
    if (!_mlReady) return;

    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty && content.isEmpty) return;

    final predicted = await CategoryPredictor.predictCategory(title, content);

    setState(() {
      _autoCategory = predicted;

      if (!_userOverride) {
        _selectedCategory = predicted;
      }
    });
  }

  Future<void> _saveNote() async {
    final newNote = Note(
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdTime: DateTime.now().toString(),
      category: _selectedCategory ?? _autoCategory ?? "Personal",
    );

    await DatabaseHelper.instance.insertNote(newNote);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final autoText = _mlReady
        ? (_autoCategory ?? "Analyzing...")
        : "Loading ML Model...";

    return Scaffold(
      appBar: AppBar(title: Text("Add Note")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Title",
              ),
            ),

            SizedBox(height: 12),

            TextField(
              controller: _contentController,
              decoration: InputDecoration(
                labelText: "Content",
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),

            SizedBox(height: 20),

            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Auto Category: $autoText",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  DropdownButton<String>(
                    value: _selectedCategory,
                    hint: Text("Override Category"),
                    isExpanded: true,
                    items: categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCategory = value;
                        _userOverride = true;
                      });
                    },
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _saveNote,
                    child: Text("Save Note"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
