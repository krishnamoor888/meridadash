import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:meridadash/sticky/note_model.dart';


class StickyPage extends StatefulWidget {
  @override
  State<StickyPage> createState() => _StickyPageState();
}

class _StickyPageState extends State<StickyPage> {
  final String empCode = "MTM24EMP6E";
  final dio = Dio();
  List<NoteModel> notes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    setState(() => isLoading = true);
    try {
      final response = await dio.get('https://dasbackendapi.meridahr.com/api2/NotesViewSet/$empCode/');
      if (response.statusCode == 200) {
        setState(() {
          notes = (response.data as List).map((e) => NoteModel.fromJson(e)).toList();
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to load notes: $e')));
    }
  }

  Future<void> addNote(String text) async {
    try {
      await dio.post(
        'https://dasbackendapi.meridahr.com/api2/NotesViewSet/$empCode/',
        data: {
          "note": text,
          "employee_id": 6,
        },
      );
      await loadNotes();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add note: $e')));
    }
  }

  Future<void> editNote(int id, String text) async {
    try {
      await dio.put(
        'https://dasbackendapi.meridahr.com/api2/NotesViewSet/$id/',
        data: {
          "note": text,
          "employee_id": 6,
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );
      await loadNotes();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to edit note: $e')));
    }
  }

  Future<void> deleteNote(int id) async {
    try {
      await dio.delete('https://dasbackendapi.meridahr.com/api2/NotesViewSet/$id/');
      await loadNotes();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to delete note: $e')));
    }
  }

  void showNoteSheet({NoteModel? note}) {
    final controller = TextEditingController(text: note?.note ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(note == null ? 'Add Note' : 'Edit Note', style: TextStyle(fontSize: 18)),
            TextField(
              controller: controller,
              maxLines: 4,
              decoration: InputDecoration(hintText: "Enter note"),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                final text = controller.text.trim();
                if (text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please enter some text')));
                  return;
                }
                Navigator.pop(context);
                if (note == null) {
                  addNote(text);
                } else {
                  editNote(note.id, text);
                }
              },
              child: Text(note == null ? 'Add' : 'Update'),
            ),
          ]),
        ),
      ),
    );
  }

  void confirmDelete(NoteModel note) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Confirm Delete'),
        content: Text('Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              deleteNote(note.id);
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showNoteSheet(),
        child: Icon(Icons.add),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : notes.isEmpty
              ? Center(child: Text("No notes found"))
              : ListView.builder(
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final note = notes[index];
                    return Card(
                      margin: EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(note.note.trim().isEmpty ? "(Empty Note)" : note.note),
                        subtitle: Text("ID: ${note.id}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => showNoteSheet(note: note),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => confirmDelete(note),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
