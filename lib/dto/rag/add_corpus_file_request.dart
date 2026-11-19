import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';

class AddCorpusFileRequest {
  final String corpusName;
  final PlatformFile file;

  AddCorpusFileRequest({
    required this.corpusName,
    required this.file,
  });

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'corpusName': corpusName,
      'file': MultipartFile.fromBytes(await file.readAsBytes(), filename: file.name),
    });
  }
}

