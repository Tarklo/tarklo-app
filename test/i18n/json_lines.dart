import 'dart:convert';
import 'dart:io';

/// Every line of one page in one language, read straight from `lib/i18n/<language>/<page>/**.json`
/// (page is a path such as `auth` or `student/work`), as `topic.path.to.key` to its text.
/// Lists give `key[0]`, `key[1]`. Lets tests check the files themselves, not the generated code.
Map<String, String> jsonLines(String language, String page) => _read(Directory('lib/i18n/$language/$page'), language, page);

/// Every line of every page in one language, keyed `page/topic.key`.
Map<String, String> jsonLinesAll(String language) => _read(Directory('lib/i18n/$language'), language, '');

Map<String, String> _read(Directory root, String language, String page) {
  final out = <String, String>{};
  if (!root.existsSync()) return out;
  final base = Directory('lib/i18n/$language').absolute.path;
  for (final file in root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.json'))) {
    // The topic is the file's path under the page folder, without .json.
    final under = file.absolute.path.substring((page.isEmpty ? base : Directory('lib/i18n/$language/$page').absolute.path).length + 1);
    final topic = under.replaceAll('.json', '').replaceAll(Platform.pathSeparator, '/');
    void walk(String prefix, Object? node) {
      if (node is Map<String, dynamic>) {
        node.forEach((k, v) => walk('$prefix.$k', v));
      } else if (node is List) {
        for (var i = 0; i < node.length; i++) {
          walk('$prefix[$i]', node[i]);
        }
      } else if (node is String) {
        out[prefix] = node;
      }
    }

    walk(topic, jsonDecode(file.readAsStringSync()));
  }
  return out;
}
