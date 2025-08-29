import 'package:flutter/material.dart';
import 'note_model.dart';

class AddNoteDialogue extends StatefulWidget {
  const AddNoteDialogue({super.key, required this.onSave});

  final Function(NoteModel) onSave;

  @override
  State<AddNoteDialogue> createState() => AddNoteDialogueState();
}

class AddNoteDialogueState extends State<AddNoteDialogue> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  void Function()? get _onSave {
    String title = _titleController.text;
    String desc = _descController.text;

    if (title.isEmpty || desc.isEmpty) {
      return null;
    }

    return () {
      final note = NoteModel(
        id: DateTime.now().millisecondsSinceEpoch,
        title: _titleController.text,
        description: _descController.text,
      );

      widget.onSave(note);
      Navigator.of(context).pop();
    };
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("New Note"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
              controller: _titleController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Title",
              )),
          const SizedBox(height: 10),
          TextField(
            controller: _descController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Description",
            ),
            onChanged: (value) {
              setState(() {});
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _onSave,
          child: const Text("Save"),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text("Cancel"),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }
}
