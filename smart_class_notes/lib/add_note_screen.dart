import 'package:flutter/material.dart';
import 'supabase_service.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Map? note; 

  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final title = TextEditingController();
  final description = TextEditingController();

  @override
  void initState() {
    super.initState();

    
    if (widget.note != null) {
      title.text = widget.note!['title'];
      description.text = widget.note!['description'];
    }
  }

  void saveNote() async {
    final user = SupabaseService.client.auth.currentUser!;
    if (title.text.isEmpty || description.text.isEmpty) return;

    if (widget.note == null) {
     
      await SupabaseService.client.from('notes').insert({
        'title': title.text,
        'description': description.text,
        'user_id': user.id,
      });
    } else {
    
      await SupabaseService.client.from('notes').update({
        'title': title.text,
        'description': description.text,
      }).eq('id', widget.note!['id']);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Add Note" : "Edit Note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: description,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveNote,
              child: Text(widget.note == null ? "Save" : "Update"),
            ),
          ],
        ),
      ),
    );
  }
}
