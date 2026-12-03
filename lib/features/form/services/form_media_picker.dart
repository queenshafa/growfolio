import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/form_constants.dart';

class FormMediaPicker {
  final ImagePicker _imagePicker = ImagePicker();

  Future<PickedAttachment?> pickCoverFromGallery({
    bool allowMultiple = false,
  }) async {
    if (allowMultiple) {
      final images = await _imagePicker.pickMultiImage(imageQuality: 85);
      if (images.isEmpty) return null;
      return PickedAttachment(
        path: images.first.path,
        name: images.length > 1
            ? '${images.first.name} (+${images.length - 1})'
            : images.first.name,
        isImage: true,
        extraCount: images.length - 1,
      );
    }

    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return null;
    return PickedAttachment(path: image.path, name: image.name, isImage: true);
  }

  Future<PickedAttachment?> pickDocumentFromFiles({
    required bool isCertificate,
  }) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: isCertificate
          ? ['pdf', 'png', 'jpg', 'jpeg', 'doc', 'docx']
          : ['pdf', 'doc', 'docx', 'ppt', 'pptx', 'txt', 'md'],
    );
    if (result.isEmpty) return null;

    final file = result.single;
    final filePath = kIsWeb ? file.name : (file.path ?? file.name);
    final ext = (file.extension ?? '').toLowerCase();
    final isImg = ['png', 'jpg', 'jpeg', 'webp'].contains(ext);

    return PickedAttachment(path: filePath, name: file.name, isImage: isImg);
  }

  Future<PickedAttachment?> pickCertificate(
    BuildContext context,
    Color accentColor,
  ) async {
    PickedAttachment? picked;

    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Upload Certificate',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: Icon(Icons.photo_library_outlined, color: accentColor),
                title: const Text('Pilih dari Gallery'),
                subtitle: const Text('Foto atau screenshot sertifikat'),
                onTap: () async {
                  Navigator.pop(ctx);
                  picked = await pickCoverFromGallery(allowMultiple: false);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.upload_file_outlined,
                  color: Color(0xFFD97706),
                ),
                title: const Text('Pilih File (PDF / Dokumen)'),
                subtitle: const Text('Unggah sertifikat format PDF atau DOC'),
                onTap: () async {
                  Navigator.pop(ctx);
                  picked = await pickDocumentFromFiles(isCertificate: true);
                },
              ),
            ],
          ),
        ),
      ),
    );

    return picked;
  }
}
