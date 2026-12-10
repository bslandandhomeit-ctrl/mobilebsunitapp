import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:path_provider/path_provider.dart';

import '../data/book_audio.dart';

import 'package:get/get.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/widgets/app_ui.dart';
import '../data/book_repository.dart';
import '../models/project_book.dart';

/// The list of project books (cover pictures).
class ProjectBooksView extends StatefulWidget {
  const ProjectBooksView({super.key});

  @override
  State<ProjectBooksView> createState() => _ProjectBooksViewState();
}

class _ProjectBooksViewState extends State<ProjectBooksView> {
  late Future<List<ProjectBook>> _books = BookRepository().getBooks();
  int? _opening;

  Future<void> _reload() async {
    final books = BookRepository().getBooks();
    setState(() {
      _books = books;
    });
    await books.catchError((_) => <ProjectBook>[]);
  }

  Future<void> _open(ProjectBook book) async {
    if (_opening != null) return;
    setState(() => _opening = book.id);
    try {
      final full = await BookRepository().getBook(book.id);
      if (mounted && full.pages.isNotEmpty) {
        Get.to(() => BookReaderView(book: full));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('មិនអាចបើកសៀវភៅបានទេ សូមព្យាយាមម្តងទៀត'),
          ),
        );
      }
    }
    if (mounted) setState(() => _opening = null);
  }

  @override
  Widget build(BuildContext context) => AppPage(
    appBar: AppBar(title: const Text('សៀវភៅគម្រោង')),
    body: RefreshIndicator(
      onRefresh: _reload,
      child: FutureBuilder<List<ProjectBook>>(
        future: _books,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final books = snapshot.data ?? const [];
          if (books.isEmpty) {
            return ListView(
              padding: const EdgeInsets.all(32),
              children: [
                Text(
                  snapshot.hasError
                      ? 'មិនអាចទាញយកសៀវភៅបានទេ'
                      : 'មិនទាន់មានសៀវភៅទេ',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Center(
                  child: OutlinedButton(
                    onPressed: _reload,
                    child: const Text('ព្យាយាមម្តងទៀត'),
                  ),
                ),
              ],
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              for (final book in books)
                Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _open(book),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppImage(url: book.coverUrl, height: 200),
                        ListTile(
                          title: Text(book.titleKm),
                          subtitle: Text(
                            [
                              if (book.titleEn.isNotEmpty) book.titleEn,
                              '${book.pageCount} ទំព័រ',
                            ].join(' · '),
                          ),
                          trailing: _opening == book.id
                              ? const SizedBox.square(
                                  dimension: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.headphones_rounded),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    ),
  );
}

/// A brochure page picture from the server, kept on the phone after first view.
class _PagePicture extends StatelessWidget {
  const _PagePicture(this.url);

  final String url;

  @override
  Widget build(BuildContext context) => CachedNetworkImage(
    imageUrl: ApiConstants.imageUrl(url),
    fit: BoxFit.fitWidth,
    placeholder: (_, _) => const AspectRatio(
      aspectRatio: 1.41,
      child: Center(child: CircularProgressIndicator()),
    ),
    errorWidget: (_, _, _) => const AspectRatio(
      aspectRatio: 1.41,
      child: Icon(Icons.broken_image_outlined, size: 40),
    ),
  );
}

/// Reads a book like a book: swipe the pages, or press Listen and the phone
/// reads each page in Khmer and turns to the next one by itself.
class BookReaderView extends StatefulWidget {
  const BookReaderView({super.key, required this.book});

  final ProjectBook book;

  @override
  State<BookReaderView> createState() => _BookReaderViewState();
}

class _BookReaderViewState extends State<BookReaderView> {
  final _tts = FlutterTts();
  final _audio = BookAudio();
  bool _voiceReady = false;

  /// Sounds sent to the server while this book is open, by page id.
  final _made = <int, String>{};

  /// How many sounds are made so far; null when not making any.
  int? _making;

  String _audioUrl(BookPage page) => _made[page.id] ?? page.audioUrl;

  List<BookPage> get _silentPages => widget.book.pages
      .where((p) => p.spoken.isNotEmpty && _audioUrl(p).isEmpty)
      .toList();
  final _pages = PageController();
  int _page = 0;
  bool _playing = false;
  bool _turning = false;
  // Each Listen / Stop / page swipe starts a new run; older loops then quit.
  int _run = 0;

  /// False when this phone has no Khmer voice.
  Future<bool> _prepareVoice() async {
    if (Platform.isAndroid) {
      // Samsung's own voice (often the default) has no Khmer; Google's does.
      final engines = List<dynamic>.from(await _tts.getEngines ?? []);
      if (engines.contains('com.google.android.tts')) {
        await _tts.setEngine('com.google.android.tts');
      }
    } else if (Platform.isIOS) {
      await _tts.setSharedInstance(true);
      await _tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playback, []);
    }
    if (await _tts.isLanguageAvailable('km-KH') != true) return false;
    await _tts.setLanguage('km-KH');
    await _tts.setSpeechRate(0.45);
    await _tts.awaitSpeakCompletion(true);
    return true;
  }

  Future<void> _listen() async {
    final run = ++_run;
    setState(() => _playing = true);
    try {
      while (mounted && run == _run) {
        final page = widget.book.pages[_page];
        final words = page.spoken;
        var played = false;
        final sound = _audioUrl(page);
        if (sound.isNotEmpty) {
          played = await _audio.play(
            ApiConstants.imageUrl(sound),
            stillWanted: () => mounted && run == _run,
          );
          if (!mounted || run != _run) return;
        }
        if (!played && words.isEmpty) {
          // A picture-only page: leave time to look at it.
          await Future<void>.delayed(const Duration(seconds: 3));
        } else if (!played) {
          // No sound file: the phone's own Khmer voice, if it has one.
          _voiceReady = _voiceReady || await _prepareVoice();
          if (!_voiceReady) {
            _noVoice();
            return;
          }
          if (!mounted || run != _run) return;
          await _tts.speak(words);
        }
        if (!mounted || run != _run) return;
        if (_page >= widget.book.pages.length - 1) break;
        await Future<void>.delayed(const Duration(milliseconds: 600));
        if (!mounted || run != _run) return;
        await _goTo(_page + 1);
      }
    } catch (_) {
      _noVoice();
    }
    if (mounted && run == _run) setState(() => _playing = false);
  }

  void _noVoice() {
    if (!mounted) return;
    setState(() => _playing = false);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ទូរស័ព្ទនេះមិនទាន់មានសំឡេងខ្មែរ'),
        content: Text(
          Platform.isAndroid
              ? 'សូមដំឡើងកម្មវិធី "Speech Services by Google" ពី Play Store '
                    'រួចទាញយកសំឡេងភាសាខ្មែរ។'
              : 'ទំព័រនេះមិនទាន់មានឯកសារសំឡេងទេ។',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _stop() async {
    _run++;
    setState(() => _playing = false);
    await _silence();
  }

  Future<void> _silence() async {
    await _audio.stop();
    await _tts.stop();
  }

  /// Staff button, Android only: this phone's Khmer voice makes the missing
  /// sounds and sends them, so iPhones can play them too.
  Future<void> _makeSound() async {
    final pages = _silentPages;
    await _stop();
    setState(() => _making = 0);
    var sent = 0;
    String? problem;
    try {
      _voiceReady = _voiceReady || await _prepareVoice();
      if (!_voiceReady) {
        _noVoice();
        return;
      }
      await _tts.awaitSynthCompletion(true);
      final folder = await getTemporaryDirectory();
      for (final page in pages) {
        if (!mounted) return;
        final path = '${folder.path}/make_sound_${page.id}.wav';
        await _tts.synthesizeToFile(page.spoken, path, true);
        _made[page.id] = await BookRepository().uploadAudio(
          bookId: widget.book.id,
          page: page,
          path: path,
        );
        await File(path).delete();
        sent++;
        if (mounted) setState(() => _making = sent);
      }
    } catch (_) {
      problem = 'មានបញ្ហា សូមបើកសៀវភៅម្តងទៀត ហើយព្យាយាមម្តងទៀត';
    } finally {
      if (mounted) setState(() => _making = null);
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(problem ?? 'បានបង្កើតសំឡេង $sent ទំព័រ')),
      );
    }
  }

  Future<void> _goTo(int page) async {
    _turning = true;
    await _pages.animateToPage(
      page,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
    _turning = false;
  }

  Future<void> _onPageChanged(int page) async {
    setState(() => _page = page);
    // A swipe by hand while listening: read the new page instead.
    if (!_turning && _playing) {
      _run++;
      await _silence();
      if (mounted) _listen();
    }
  }

  void _zoom(String image) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        body: InteractiveViewer(
          maxScale: 6,
          child: Center(child: _PagePicture(image)),
        ),
      ),
    ),
  );

  @override
  void dispose() {
    _run++;
    _tts.stop();
    _audio.dispose();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = widget.book.pages.length;
    return AppPage(
      appBar: AppBar(title: Text(widget.book.titleKm)),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LinearProgressIndicator(value: (_page + 1) / total),
              const SizedBox(height: 6),
              Text('ទំព័រ ${_page + 1} / $total'),
              const SizedBox(height: 8),
              if (widget.book.canMakeSound &&
                  Platform.isAndroid &&
                  (_making != null || _silentPages.isNotEmpty)) ...[
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _making == null ? _makeSound : null,
                    icon: const Icon(Icons.record_voice_over_rounded),
                    label: Text(
                      _making == null
                          ? 'បង្កើតសំឡេង (${_silentPages.length} ទំព័រ)'
                          : 'កំពុងបង្កើតសំឡេង... $_making',
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  IconButton.outlined(
                    onPressed: _page == 0
                        ? null
                        : () => _pages.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          ),
                    icon: const Icon(Icons.chevron_left_rounded),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _making != null
                          ? null
                          : _playing
                          ? _stop
                          : widget.book.pages.any((p) => p.spoken.isNotEmpty)
                          ? _listen
                          : null,
                      icon: Icon(
                        _playing ? Icons.stop_rounded : Icons.volume_up_rounded,
                      ),
                      label: Text(_playing ? 'ឈប់' : 'ស្តាប់'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton.outlined(
                    onPressed: _page == total - 1
                        ? null
                        : () => _pages.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          ),
                    icon: const Icon(Icons.chevron_right_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: PageView.builder(
        controller: _pages,
        onPageChanged: _onPageChanged,
        itemCount: total,
        itemBuilder: (context, i) {
          final page = widget.book.pages[i];
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              GestureDetector(
                onTap: () => _zoom(page.imageUrl),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: _PagePicture(page.imageUrl),
                ),
              ),
              const SizedBox(height: 16),
              Text(page.title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                page.text,
                style: const TextStyle(fontSize: 17, height: 1.8),
              ),
            ],
          );
        },
      ),
    );
  }
}
