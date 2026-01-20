import 'package:flutter/material.dart';
import 'supabase_service.dart';
import 'add_note_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List notes = [];

  void loadNotes() async {
    final user = SupabaseService.client.auth.currentUser!;
    final data = await SupabaseService.client
        .from('notes')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    setState(() => notes = data);
  }

  void deleteNote(String id) async {
    await SupabaseService.client.from('notes').delete().eq('id', id);
    loadNotes();
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Notes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await SupabaseService.client.auth.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          )
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
  onPressed: () async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddEditNoteScreen(),
      ),
    );
    loadNotes();
  },
  icon: const Icon(Icons.add),
  label: const Text("New Note"),
),

      body: ListView.builder(
  itemCount: notes.length,
  itemBuilder: (_, i) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          
          
          color: Colors.black.withOpacity(0.05),     // ignore: deprecated_member_use
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: InkWell(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddEditNoteScreen(note: notes[i]),
          ),
        );
        loadNotes();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notes[i]['title'],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            notes[i]['description'],
            style: TextStyle(color: Colors.grey.shade700),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => deleteNote(notes[i]['id']),
            ),
          ),
        ],
      ),
    ),
  ),
),
    );
  }
}
