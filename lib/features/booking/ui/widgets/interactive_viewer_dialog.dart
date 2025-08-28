import 'dart:io';
import 'package:flutter/material.dart';

class InteractiveViewerDialog extends StatelessWidget {
  final String imagePath;
  final bool isLocal;

  const InteractiveViewerDialog({
    super.key,
    required this.imagePath,
    this.isLocal = false,
  });

  factory InteractiveViewerDialog.localImage(String filePath) {
    return InteractiveViewerDialog(
      imagePath: filePath,
      isLocal: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: InteractiveViewer(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: isLocal
              ? Image.file(
                  File(imagePath),
                  fit: BoxFit.contain,
                )
              : Image.network(
                  imagePath,
                  fit: BoxFit.contain,
                ),
        ),
      ),
    );
  }
}