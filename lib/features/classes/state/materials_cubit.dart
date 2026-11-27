import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'load_status.dart';

class MaterialsState {
  const MaterialsState({this.status = LoadStatus.loading, this.items = const [], this.error, this.notice});

  final LoadStatus status;

  /// Newest first.
  final List<ClassMaterial> items;
  final String? error;
  final String? notice;

  MaterialsState copyWith({LoadStatus? status, List<ClassMaterial>? items, String? error, String? notice, bool clearNotice = false}) => MaterialsState(
    status: status ?? this.status,
    items: items ?? this.items,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    notice: clearNotice ? null : (notice ?? this.notice),
  );
}

/// A file picked for a new material.
class PickedFile {
  const PickedFile({required this.name, required this.bytes});

  final String name;
  final List<int> bytes;
}

/// Checks a link: null when fine, else what to fix.
String? linkProblem(String url) {
  final u = Uri.tryParse(url.trim());
  if (url.trim().isEmpty) return 'Paste the link.';
  if (u == null || !(u.scheme == 'http' || u.scheme == 'https') || u.host.isEmpty) return 'Paste a full link, starting with https://';
  return null;
}

/// Checks a picked file: null when the server will take it, else what to do instead.
String? fileProblem(String name, int size) {
  if (UploadsApi.mimeTypeFor(name) == null) return 'Choose an image (PNG, JPEG, WebP or HEIC) or a PDF.';
  if (size > UploadsApi.maxBytes) return 'That file is over 8 MB. Choose a smaller one.';
  return null;
}

/// "Lens diagram.pdf" → "Lens diagram".
String titleFromFileName(String name) {
  final dot = name.lastIndexOf('.');
  return (dot > 0 ? name.substring(0, dot) : name).replaceAll(RegExp(r'[_]+'), ' ').trim();
}

/// One class's materials: files, videos and links for students, with Add and Delete.
class MaterialsCubit extends Cubit<MaterialsState> {
  MaterialsCubit({required this.classId, TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const MaterialsState());

  final int classId;
  final TarkloApi _api;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, clearNotice: true));
    try {
      final items = await _api.classes.listMaterials(classId);
      if (!isClosed) emit(state.copyWith(status: LoadStatus.loaded, items: items));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load the materials. Check your connection and try again."));
    }
  }

  /// Adds a link or video. Returns null when it went through, else the message.
  Future<String?> addLink({required String title, required MaterialKind kind, required String url}) async {
    try {
      final made = await _api.classes.createMaterial(classId, title: title.trim(), kind: kind, url: url.trim());
      _prepend(made);
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't add it. Check your connection and try again.";
    }
  }

  /// Uploads [file] for the class, then adds it. Returns null when it went through, else the message.
  Future<String?> addFile({required String title, required PickedFile file}) async {
    try {
      final upload = await _api.uploads.upload(file.bytes, file.name, classId: classId, visibility: UploadVisibility.classMembers);
      final made = await _api.classes.createMaterial(classId, title: title.trim(), kind: MaterialKind.file, uploadId: upload.id);
      _prepend(made);
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't upload the file. Check your connection and try again.";
    }
  }

  /// Removes it at once; puts it back with a notice if the server refuses.
  Future<void> delete(int materialId) async {
    final index = state.items.indexWhere((m) => m.id == materialId);
    if (index < 0) return;
    final removed = state.items[index];
    emit(state.copyWith(items: [...state.items]..removeAt(index), clearNotice: true));
    try {
      await _api.classes.deleteMaterial(materialId);
    } catch (_) {
      if (isClosed) return;
      final list = [...state.items]..insert(index.clamp(0, state.items.length), removed);
      emit(state.copyWith(items: list, notice: "Couldn't delete ${removed.title}. Check your connection and try again."));
    }
  }

  void dismissNotice() => emit(state.copyWith(clearNotice: true));

  void _prepend(ClassMaterial m) {
    if (!isClosed) emit(state.copyWith(items: [m, ...state.items.where((x) => x.id != m.id)], clearNotice: true));
  }
}
