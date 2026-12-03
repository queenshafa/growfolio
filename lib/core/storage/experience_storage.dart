import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/growfolio_models.dart';

class ExperienceStorageException implements Exception {
  final Object? cause;

  const ExperienceStorageException({this.cause});

  @override
  String toString() => 'Could not save experiences on this device.';
}

class ExperienceStorage {
  static const _experiencesKey = 'growfolio.experiences.v1';

  final SharedPreferences _preferences;

  const ExperienceStorage(this._preferences);

  List<ExperienceItem>? loadExperiences() {
    final value = _preferences.getString(_experiencesKey);
    if (value == null) return null;

    final decoded = jsonDecode(value);
    if (decoded is! List) {
      throw const FormatException('Saved experiences are not a list.');
    }

    return decoded.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('A saved experience is invalid.');
      }
      return ExperienceItem.fromJson(item);
    }).toList();
  }

  Future<void> saveExperiences(List<ExperienceItem> experiences) async {
    final value = jsonEncode(experiences.map((item) => item.toJson()).toList());

    try {
      final saved = await _preferences.setString(_experiencesKey, value);
      if (!saved) throw const ExperienceStorageException();
    } on PlatformException catch (error) {
      throw ExperienceStorageException(cause: error);
    } on MissingPluginException catch (error) {
      throw ExperienceStorageException(cause: error);
    }
  }
}
