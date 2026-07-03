import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/wall_of_fame_entry.dart';
import '../services/wall_of_fame_repository.dart';
import '../widgets/comic_panel.dart';
import '../widgets/halftone_background.dart';
import '../widgets/language_dropdown.dart';

enum _LoadStatus { loading, loaded, empty, error }

class WallOfFameScreen extends StatefulWidget {
  final WallOfFameRepository repository;

  const WallOfFameScreen({super.key, required this.repository});

  @override
  State<WallOfFameScreen> createState() => _WallOfFameScreenState();
}

class _WallOfFameScreenState extends State<WallOfFameScreen> {
  static const List<Color> _panelColors = [
    Colors.white,
    AppTheme.comicYellow,
    AppTheme.comicBlue,
    AppTheme.comicRed,
  ];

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
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.wallOfFameTitle),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: LanguageDropdown(),
          ),
        ],
      ),
      body: HalftoneBackground(
        child: RefreshIndicator(
          onRefresh: _load,
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final l = AppLocalizations.of(context);
    switch (_status) {
      case _LoadStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case _LoadStatus.error:
        return ListView(
          children: [
            const SizedBox(height: 120),
            const Icon(Icons.cloud_off_rounded, size: 56, color: AppTheme.inkBlack),
            const SizedBox(height: 12),
            Center(child: Text(l.wallOfFameLoadError)),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: _load,
                child: Text(l.retry),
              ),
            ),
          ],
        );
      case _LoadStatus.empty:
        return ListView(
          children: [
            const SizedBox(height: 120),
            const Text('🌟', style: TextStyle(fontSize: 48), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            Center(child: Text(l.wallOfFameEmpty)),
          ],
        );
      case _LoadStatus.loaded:
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.0,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: _entries.length,
          itemBuilder: (context, index) {
            final entry = _entries[index];
            final panelColor = _panelColors[index % _panelColors.length];
            return ComicPanel(
              backgroundColor: panelColor,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Center(
                child: Text(
                  entry.username,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            );
          },
        );
    }
  }
}
