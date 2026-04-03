import 'dart:async';
import 'dart:io';

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Email wajib diisi';
  }

  final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (!emailRegex.hasMatch(value.trim())) {
    return 'Format email tidak valid';
  }

  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password wajib diisi';
  }

  if (value.length < 8) {
    return 'Password minimal 8 karakter';
  }

  return null;
}

String? validateDescription(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Deskripsi wajib diisi';
  }
  return null;
}

bool isValidImageFile(String filePath) {
  const validExtensions = ['jpg', 'jpeg', 'png', 'gif', 'webp'];
  final extension = filePath.split('.').last.toLowerCase();

  if (!validExtensions.contains(extension)) {
    return false;
  }

  return true;
}

bool isImageSizeValid(String filePath) {
  final file = File(filePath);
  final fileSizeInBytes = file.lengthSync();
  final maxSizeInBytes = 1048576; // 1MB

  return fileSizeInBytes <= maxSizeInBytes;
}

String parseErrorMessage(dynamic error) {
  if (error is SocketException) {
    if (error.osError?.message.contains('Name or service not known') ?? false) {
      return 'noInternetConnection';
    }
    if (error.osError?.message.contains('Host lookup failed') ?? false) {
      return 'noInternetConnection';
    }
    if (error.osError?.message.contains('Connection refused') ?? false) {
      return 'serverError';
    }
    return 'noInternetConnection';
  }

  if (error is TimeoutException) {
    return 'serverError';
  }

  final errorString = error.toString().toLowerCase();

  if (errorString.contains('socket') ||
      errorString.contains('connection') ||
      errorString.contains('network') ||
      errorString.contains('host lookup') ||
      errorString.contains('failed host lookup')) {
    return 'noInternetConnection';
  }

  if (errorString.contains('token') || errorString.contains('401')) {
    return 'tokenNotFound';
  }

  if (errorString.contains('server') ||
      errorString.contains('500') ||
      errorString.contains('timeout')) {
    return 'serverError';
  }

  return 'unknownError';
}
