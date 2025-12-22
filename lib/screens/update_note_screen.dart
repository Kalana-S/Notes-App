import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/category_predictor.dart';

class UpdateNoteScreen extends StatefulWidget {
  final Note note;

  const UpdateNoteScreen({super.key, required this.note});

  @override
  State<UpdateNoteScreen> createState() => _UpdateNoteScreenState();
}

class _UpdateNoteScreenState extends State<UpdateNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  String? _autoCategory;
  String? _selectedCategory;

  bool _mlReady = false;
  bool _userManuallySelected = false;

  final List<String> categories = [
    "Finance",
    "Ideas",
    "Personal",
    "Study",
    "Work",
  ];

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content ?? "");
    _selectedCategory = widget.note.category;

    _initializeML();

    _titleController.addListener(_predictCategory);
    _contentController.addListener(_predictCategory);
  }

  Future<void> _initializeML() async {
    await CategoryPredictor.initialize();
    setState(() {
      _mlReady = true;
    });
    _predictCategory();
  }

  Future<void> _predictCategory() async {
    if (!_mlReady) return;

    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    if (title.isEmpty && content.isEmpty) return;

    final predicted = await CategoryPredictor.predictCategory(title, content);

    setState(() {
      _autoCategory = predicted;

      if (!_userManuallySelected) {
        _selectedCategory = predicted;
      }
    });
  }

  void _updateNote() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Title cannot be empty")));
      return;
    }

    final updatedNote = Note(
      id: widget.note.id,
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdTime: widget.note.createdTime,
      category: _selectedCategory ?? _autoCategory ?? "Personal",
    );

    Navigator.pop(context, updatedNote);
  }

  @override
  Widget build(BuildContext context) {
    final autoText = _mlReady
        ? (_autoCategory ?? "Analyzing...")
        : "Loading ML Model...";

    return Scaffold(
      appBar: AppBar(title: const Text("Update Note")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Title",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _contentController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Content",
              ),
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Auto Category: $autoText",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  DropdownButton<String>(
                    value: _selectedCategory,
                    hint: const Text("Override Category"),
                    isExpanded: true,
                    items: categories
                        .map(
                          (c) => DropdownMenuItem<String>(
                            value: c,
                            child: Text(c),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCategory = value;
                        _userManuallySelected = true;
                      });
                    },
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _updateNote,
                    child: const Text("Update"),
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
