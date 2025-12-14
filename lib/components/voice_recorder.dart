import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'dart:io';

class VoiceRecorder extends StatefulWidget {
  final Function(String path) onSaved;
  const VoiceRecorder({super.key, required this.onSaved});

  @override
  State<VoiceRecorder> createState() => _VoiceRecorderState();
}

class _VoiceRecorderState extends State<VoiceRecorder> {
  final recorder = AudioRecorder();
  bool isRecording = false;
  String? recordedPath;

  Future<String> getSavePath() async {
    final dir = Directory('/storage/emulated/0/Notepad/records');

    if (!(await dir.exists())) {
      await dir.create(recursive: true);
    }
    final filePath =
        '${dir.path}//rec_${DateTime.now().microsecondsSinceEpoch}.m4a';
    return filePath;
  }

  Future<void> startRecording() async {
    if (await recorder.hasPermission()) {
      final path = await getSavePath();

      await recorder.start(const RecordConfig(), path: path);

      setState(() {
        isRecording = true;
        recordedPath = path;
      });
    }
  }

  Future<void> stopRecording() async {
    await recorder.stop();
    setState(() {
      isRecording = false;
    });

    if (recordedPath != null) {
      widget.onSaved(recordedPath!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isRecording ? Icons.stop_circle_outlined : Icons.mic_none,
        color: isRecording ? Colors.red : Colors.black,
        size: 32,
      ),

      onPressed: () async {
        if (isRecording) {
          await stopRecording();
        } else {
          await startRecording();
        }
      },
    );
  }
}
