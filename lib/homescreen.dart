import 'package:flutter/material.dart';
import 'package:notepad/model/notes_model.dart';
import 'notescreen.dart';
import 'package:uuid/uuid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Notes> notes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Notes"),
        centerTitle: true,
      ),

      body: notes.isEmpty
          ? Center(
              child: Text(
                "No notes yet.\nTap + to add one.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];

                return Dismissible(
                  key: ValueKey(note.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    padding: EdgeInsets.only(right: 20),
                    alignment: Alignment.centerRight,
                    color: Colors.red,
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    setState(() {
                      notes.removeAt(index);
                    });
                  },
                  child: ListTile(
                    title: Text(
                      note.content.split("\n").first,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      "${note.date.day}/${note.date.month}/${note.date.year}",
                    ),
                    onTap: () async {
                      final updatedNote = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Notescreen(
                            note: note, // pass existing note
                          ),
                        ),
                      );

                      if (updatedNote != null) {
                        setState(() {});
                      }
                    },
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newNote = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Notescreen(
                note: Notes(
                  id: Uuid().v4(),
                  content: "",
                  date: DateTime.now(),
                  isFavorite: false,
                ),
              ),
            ),
          );

          if (newNote != null) {
            setState(() {
              notes.add(newNote);
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
