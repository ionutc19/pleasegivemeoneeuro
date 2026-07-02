import 'package:flutter/material.dart';
import '../models/wall_of_fame_entry.dart';
import '../services/wall_of_fame_repository.dart';

enum _LoadStatus { loading, loaded, empty, error }

class WallOfFameScreen extends StatefulWidget {
  final WallOfFameRepository repository;

  const WallOfFameScreen({super.key, required this.repository});

  @override
  State<WallOfFameScreen> createState() => _WallOfFameScreenState();
}

class _WallOfFameScreenState extends State<WallOfFameScreen> {
  _LoadStatus _status = _LoadStatus.loading;
  List<WallOfFameEntry> _entries = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _LoadStatus.loading);
    try {
      final entries = await widget.repository.fetchEntries();
      if (!mounted) return;
      setState(() {
        _entries = entries;
        _status = entries.isEmpty ? _LoadStatus.empty : _LoadStatus.loaded;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = _LoadStatus.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wall of Fame')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    switch (_status) {
      case _LoadStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case _LoadStatus.error:
        return ListView(
          children: [
            const SizedBox(height: 120),
            const Icon(Icons.cloud_off_rounded, size: 56, color: Colors.grey),
            const SizedBox(height: 12),
            const Center(child: Text('Could not load the Wall of Fame.')),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: _load,
                child: const Text('Retry'),
              ),
            ),
          ],
        );
      case _LoadStatus.empty:
        return ListView(
          children: const [
            SizedBox(height: 120),
            Text('🌟', style: TextStyle(fontSize: 48), textAlign: TextAlign.center),
            SizedBox(height: 12),
            Center(child: Text('No names yet. Be the first!')),
          ],
        );
      case _LoadStatus.loaded:
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: _entries.length,
          itemBuilder: (context, index) {
            final entry = _entries[index];
            return Card(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    entry.username,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ),
            );
          },
        );
    }
  }
}
