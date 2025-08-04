import 'dart:io' show File; // Guarded import for non-web
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FeaturesScreen extends StatefulWidget {
  @override
  State<FeaturesScreen> createState() => _FeaturesScreenState();
}

class _FeaturesScreenState extends State<FeaturesScreen> {
  bool isDark = true;
  File? _imageFile;
  Uint8List? _webImageData;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      if (kIsWeb) {
        // For web: read bytes
        final bytes = await picked.readAsBytes();
        setState(() {
          _webImageData = bytes;
        });
      } else {
        // For mobile
        setState(() {
          _imageFile = File(picked.path);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark ? Color(0xFF344E41) : Color(0xFFDAD7CD);
    final textColor = isDark ? Colors.white : Color(0xFF344E41);
    final cardColor = isDark ? Color(0xFF3A5A40) : Colors.white;
    final buttonColor = isDark ? Color(0xFF588157) : Color(0xFFA3B18A);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('Image Picker App', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF3A5A40),
        actions: [
          Row(
            children: [
              Icon(Icons.dark_mode, color: Colors.white70),
              Switch(
                value: isDark,
                activeColor: Color(0xFFA3B18A),
                inactiveThumbColor: Colors.white,
                onChanged: (value) {
                  setState(() {
                    isDark = value;
                  });
                },
              ),
            ],
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: Duration(milliseconds: 400),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Center(
          child: Card(
            color: cardColor,
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.image, size: 50, color: buttonColor),
                  SizedBox(height: 16),
                  Text(
                    "Theme: ${isDark ? 'Dark Mode' : 'Light Mode'}",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 30),
                  ElevatedButton.icon(
                    icon: Icon(Icons.photo_library_outlined),
                    label: Text('Pick Image'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _pickImage,
                  ),
                  SizedBox(height: 30),
                  if (kIsWeb && _webImageData != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _webImageData!,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    )
                  else if (!kIsWeb && _imageFile != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        _imageFile!,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    Text(
                      'No image selected',
                      style: TextStyle(
                        color: isDark ? Colors.white60 : Colors.grey.shade600,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
