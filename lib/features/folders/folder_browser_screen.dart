import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

class FolderBrowserScreen extends StatefulWidget {
  const FolderBrowserScreen({super.key});

  @override
  State<FolderBrowserScreen> createState() => _FolderBrowserScreenState();
}

class _FolderBrowserScreenState extends State<FolderBrowserScreen> {
  late String _current = _initialRoot();

  static String _initialRoot() {
    if (Platform.isAndroid) {
      final ext = Directory('/storage/emulated/0');
      if (ext.existsSync()) return ext.path;
    }
    if (Platform.isWindows) {
      final u = Platform.environment['USERPROFILE'];
      if (u != null) return u;
    }
    return Directory.current.path;
  }

  void _openParent() {
    final parent = p.dirname(_current);
    if (parent == _current) return;
    setState(() => _current = parent);
  }

  @override
  Widget build(BuildContext context) {
    final dir = Directory(_current);
    List<FileSystemEntity> children = [];
    try {
      if (dir.existsSync()) {
        children = dir.listSync(followLinks: false)..sort((a, b) => a.path.toLowerCase().compareTo(b.path.toLowerCase()));
      }
    } catch (e) {
      return Scaffold(
        appBar: AppBar(title: const Text('Folders')),
        body: Center(child: Text('Cannot open: $e')),
      );
    }

    final dirs = children.whereType<Directory>().toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('Folders'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_upward_rounded),
              onPressed: _openParent,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                _current,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white54),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: dirs.length,
            itemBuilder: (context, i) {
              final d = dirs[i];
              final name = p.basename(d.path);
              return ListTile(
                leading: const Icon(Icons.folder_rounded),
                title: Text(name),
                onTap: () => setState(() => _current = d.path),
              );
            },
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}
