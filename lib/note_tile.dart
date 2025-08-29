import 'package:flutter/material.dart';

import 'note_model.dart';

class NoteTile extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onDelete;
  final VoidCallback onView;

  const NoteTile(
      {super.key,
      required this.note,
      required this.onDelete,
      required this.onView});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onView,
      child: Container(
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.all(12),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.deepPurple[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  note.title,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.close_sharp),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              note.description,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
