import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';

class ScanScreen extends StatefulWidget {
  final String language;

  const ScanScreen({Key? key, required this.language}) : super(key: key);

  @override
  _ScanScreenState createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  File? _image;
  bool _isAnalyzing = false;
  String? _disease;
  double? _confidence;
  Map<String, dynamic>? _diseaseInfo;
  final ImagePicker _picker = ImagePicker();

  Future<void> _getImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _disease = null;
        _confidence = null;
        _diseaseInfo = null;
      });
      _analyzeImage();
    }
  }

  Future<void> _analyzeImage() async {
    if (_image == null) return;

    setState(() {
      _isAnalyzing = true;
    });

    try {
      final languageCode = Provider.of<LanguageProvider>(context, listen: false)
          .currentLocale
          .languageCode;

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('http://192.168.0.105:8003/predict'),
      );

      request.files.add(
        await http.MultipartFile.fromPath('file', _image!.path),
      );
      
      request.fields['lang'] = languageCode;

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var result = json.decode(responseData);

      setState(() {
        _disease = result['disease'];
        _confidence = result['confidence'];
        _diseaseInfo = result['info'];
        _isAnalyzing = false;
      });
    } catch (e) {
      setState(() {
        _isAnalyzing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error analyzing image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.0),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Preview Container
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFF81C784),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFF9CF5D).withOpacity(0.15),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: _image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.file(_image!, fit: BoxFit.cover),
                      )
                    : Center(
                        child: Text(
                          localizations.scanInstructions,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF234823),
                            fontSize: 16,
                          ),
                        ),
                      ),
              ),
              SizedBox(height: 24),
              // Camera and Gallery Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.camera_alt, color: Colors.white),
                    label: Text(
                      localizations.takePhoto,
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF234823),
                      foregroundColor: Color(0xFF234823),
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () => _getImage(ImageSource.camera),
                  ),
                  ElevatedButton.icon(
                    icon: Icon(Icons.photo_library, color: Colors.white),
                    label: Text(
                      localizations.selectPhoto,
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF234823),
                      foregroundColor: Color(0xFF234823),
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () => _getImage(ImageSource.gallery),
                  ),
                ],
              ),
              SizedBox(height: 24),
              // Analysis Results
              if (_isAnalyzing)
                Center(
                  child: Column(
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF234823)),
                      ),
                      SizedBox(height: 10),
                      Text(
                        localizations.analyzing,
                        style: TextStyle(
                          color: Color(0xFF234823),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              if (_disease != null && !_isAnalyzing)
                Container(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xFFF5F5F5),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Color(0xFF234823),
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFFF9CF5D).withOpacity(0.4), // yellow accent
                        blurRadius: 18,
                        spreadRadius: 2,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          _disease!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF234823),
                          ),
                        ),
                        if (_diseaseInfo != null) ...[
                          SizedBox(height: 16),
                          Text(
                            _diseaseInfo!['description'] ?? '',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF234823),
                            ),
                          ),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.water_drop, color: Color(0xFF234823)),
                            title: Text(
                              _diseaseInfo!['watering'] ?? '',
                              style: TextStyle(color: Color(0xFF234823)),
                            ),
                          ),
                          ListTile(
                            leading: Icon(Icons.wb_sunny, color: Color(0xFF234823)),
                            title: Text(
                              _diseaseInfo!['sunlight'] ?? '',
                              style: TextStyle(color: Color(0xFF234823)),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
} 