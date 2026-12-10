import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/widgets/app_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../projects/data/projects_repository.dart';
import '../../projects/models/project.dart';
import '../../projects/models/unit_type.dart';

/// Projects that have sample contracts, shown as picture cards with a search.
class SampleContractsView extends StatefulWidget {
  const SampleContractsView({super.key});

  @override
  State<SampleContractsView> createState() => _SampleContractsViewState();
}

class _SampleContractsViewState extends State<SampleContractsView> {
  List<Project>? _projects;
  bool _failed = false;
  String _term = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final result = await ProjectsRepository().getProjects();
      if (mounted) {
        setState(
          () => _projects = result.items
              .where((p) => p.unitTypes.any((t) => t.contractUrl != null))
              .toList(),
        );
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  bool _matches(Project project) {
    final term = _term.trim().toLowerCase();
    return term.isEmpty ||
        project.name.toLowerCase().contains(term) ||
        project.displayName.toLowerCase().contains(term) ||
        project.unitTypes.any(
          (t) => t.displayName.toLowerCase().contains(term),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final shown = _projects?.where(_matches).toList() ?? [];
    return AppPage(
      appBar: AppBar(title: Text(l.sampleContracts)),
      body: _failed
          ? AppEmptyState(
              message: l.detailLoadError,
              action: TextButton(onPressed: _load, child: Text(l.retry)),
            )
          : _projects == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                TextField(
                  onChanged: (value) => setState(() => _term = value),
                  decoration: InputDecoration(
                    hintText: l.searchProjectHint,
                    prefixIcon: const Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 14),
                if (shown.isEmpty) AppEmptyState(message: l.noContractsFound),
                for (final project in shown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _ProjectCard(project: project),
                  ),
              ],
            ),
    );
  }
}

String _projectName(BuildContext context, Project project) =>
    Localizations.localeOf(context).languageCode == 'km'
    ? project.name
    : project.displayName;

List<UnitType> _typesWithContract(Project project) =>
    project.unitTypes.where((t) => t.contractUrl != null).toList();

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final types = _typesWithContract(project);
    // The project's own picture, or else the first house picture.
    final cover =
        project.featureImageUrl ??
        types.map((t) => t.featureImageUrl).nonNulls.firstOrNull;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Get.to(() => ProjectContractsView(project: project)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppImage(url: cover, height: 130),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 10, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _projectName(context, project),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.picture_as_pdf_rounded,
                              size: 16,
                              color: Color(0xFFD32F2F),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                l.contractCount(types.length),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The house types of one project; tap a picture to open its contract.
class ProjectContractsView extends StatelessWidget {
  const ProjectContractsView({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final types = _typesWithContract(project);
    return AppPage(
      appBar: AppBar(title: Text(_projectName(context, project))),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = (constraints.maxWidth - 16 * 2 - 12) / 2;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final type in types)
                  SizedBox(
                    width: width,
                    child: Card(
                      margin: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () =>
                            Get.to(() => SampleContractView(type: type)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AppImage(url: type.featureImageUrl, height: 108),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.picture_as_pdf_rounded,
                                    size: 20,
                                    color: Color(0xFFD32F2F),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      type.displayName,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SampleContractView extends StatefulWidget {
  const SampleContractView({super.key, required this.type});

  final UnitType type;

  @override
  State<SampleContractView> createState() => _SampleContractViewState();
}

class _SampleContractViewState extends State<SampleContractView> {
  String? _path;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/sample_contract_${widget.type.id}.pdf');
      await Dio().download(
        ApiConstants.imageUrl(widget.type.contractUrl!),
        file.path,
        options: Options(receiveTimeout: const Duration(seconds: 90)),
      );
      final head = await file.openRead(0, 5).expand((b) => b).toList();
      if (String.fromCharCodes(head) != '%PDF-') throw const FormatException();
      if (mounted) setState(() => _path = file.path);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AppPage(
      appBar: AppBar(
        title: Text(widget.type.displayName),
        actions: [
          IconButton(
            tooltip: l.shareUnitLabel,
            icon: const Icon(Icons.share),
            onPressed: _path == null
                ? null
                : () => SharePlus.instance.share(
                    ShareParams(files: [XFile(_path!)]),
                  ),
          ),
        ],
      ),
      body: _failed
          ? AppEmptyState(
              message: l.failedToLoadContractPdf,
              action: TextButton(onPressed: _load, child: Text(l.retry)),
            )
          : _path == null
          ? const Center(child: CircularProgressIndicator())
          : PDFView(filePath: _path!),
    );
  }
}
