import 'dart:io';

import 'package:dio/dio.dart';
import 'package:synclist/src/core/network/config.dart';

class Utils {
  Future<dynamic> uploadFile(File file, String token) async {
    final dio = Dio();

    var formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: file.path.split('/').last),
      'filename': file.path.split('/').last
    });
    final response = await dio.post('${Config.fileUrl}api/fileserver/uploadFileNoSave',
        options: Options(
          headers: {'Authorization': ' Bearer $token', 'Content-Type': 'multipart/form-data'},
        ),
        data: formData);

    return response.data;
  }
}
