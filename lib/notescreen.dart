import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:notepad/components/voice_recorder.dart';
import 'package:notepad/model/notes_model.dart';

class Notescreen extends StatefulWidget {
  final Notes note;

  const Notescreen({super.key, required this.note});

  @override
  State<Notescreen> createState() => _NotescreenState();
}

class _NotescreenState extends State<Notescreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController textController;
  late bool isFavorite;
  late String? audioPath;

  final player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    textController = TextEditingController(text: widget.note.content);
    isFavorite = widget.note.isFavorite;
    audioPath = widget.note.audioPath;   // LOAD RECORDED AUDIO
  }

  void saveNote() {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) return;

    _formKey.currentState!.save();

    widget.note.content = textController.text;
    widget.note.isFavorite = isFavorite;
    widget.note.audioPath = audioPath;       // SAVE AUDIO
    widget.note.date = DateTime.now();

    Navigator.pop(context, widget.note);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back),
          ),
          title: Text("Note"),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  isFavorite = !isFavorite;
                });
              },
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
            ),
          ],
        ),

        body: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // NOTE TEXT
                Expanded(
                  child: TextFormField(
                    controller: textController,
                    maxLines: null,
                    decoration: InputDecoration(
                      hintText: "Write your note...",
                      border: InputBorder.none,
                    ),
                    validator: (value) =>
                        value == null || value.trim().isEmpty
                            ? "Note cannot be empty"
                            : null,
                  ),
                ),

                const SizedBox(height: 10),

                // 🎤 AUDIO RECORDER
                VoiceRecorder(
                  onSaved: (path) {
                    setState(() {
                      audioPath = path; // STORE AUDIO PATH
                    });
                  },
                ),

                const SizedBox(height: 10),

                // ▶ AUDIO PLAYBACK (only if audio exists)
                if (audioPath != null)
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.play_arrow, size: 35),
                        onPressed: () {
                          player.play(DeviceFileSource(audioPath!));
                        },
                      ),
                      Text(
                        "Play recording",
                        style: TextStyle(fontSize: 16),
                      )
                    ],
                  ),
              ],
            ),
          ),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: saveNote,
          child: Icon(Icons.check),
        ),
      ),
    );
  }
}
