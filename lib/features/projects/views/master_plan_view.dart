import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/widgets/app_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/projects_repository.dart';
import '../models/project.dart';
import '../models/unit.dart';
import 'floor_plan_view.dart';
import 'unit_detail_view.dart';

/// Same colours as the web master plan.
const masterPlanColors = {
  'AVAILABLE': '#38C172',
  'UNAVAILABLE': '#FF6347',
  'HOLD': '#6C757D',
  'DEPOSIT': '#FFA500',
  'PENDING CONTRACT': '#FFCC2E',
  'CONTRACT': '#3490DC',
  'HANDOVERED': '#4744E1',
};

/// The page shown in the web view: the project's SVG plan with every unit block
/// (`data-object="ub"`, `data-id` = unit code) filled with its status colour.
String masterPlanHtml(String svg, Map<String, String> colorByCode) {
  final colors = jsonEncode(colorByCode).replaceAll('<', r'<');
  final drawing = svg.replaceFirst(RegExp(r'^\s*<\?xml[^>]*\?>'), '');
  return '''
<!DOCTYPE html><html><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=25">
<style>html,body{margin:0;background:#fff}svg{width:100%;height:auto}</style>
</head><body>$drawing<script>
var colors = $colors;
document.querySelectorAll('[data-object="ub"]').forEach(function (block) {
  block.style.fill = colors[block.getAttribute('data-id')] || '#FFF';
});
document.addEventListener('click', function (event) {
  var target = event.target.closest('[data-id]');
  if (target) Unit.postMessage(target.getAttribute('data-id'));
});
</script></body></html>''';
}

class MasterPlanView extends StatefulWidget {
  const MasterPlanView({super.key, required this.project});

  final Project project;

  @override
  State<MasterPlanView> createState() => _MasterPlanViewState();
}

class _MasterPlanViewState extends State<MasterPlanView> {
  WebViewController? _web;
  final _units = <String, Unit>{};
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final url = widget.project.masterPlanUrl;
    if (url == null) {
      setState(() => _loading = false);
      return;
    }
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final svg = Dio().get<String>(
        ApiConstants.imageUrl(url),
        options: Options(responseType: ResponseType.plain),
      );
      final byStatus = await ProjectsRepository().getUnitsForFloorPlan(
        widget.project.id,
      );
      final colors = <String, String>{};
      for (final entry in byStatus.entries) {
        for (final unit in entry.value) {
          _units[unit.code] = unit;
          final color = masterPlanColors[entry.key.toUpperCase()];
          if (color != null) colors[unit.code] = color;
        }
      }
      final html = masterPlanHtml((await svg).data!, colors);
      final web = WebViewController();
      await web.setJavaScriptMode(JavaScriptMode.unrestricted);
      await web.addJavaScriptChannel(
        'Unit',
        onMessageReceived: (message) => _open(message.message),
      );
      await web.loadHtmlString(html);
      if (mounted) setState(() => _web = web);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _open(String code) {
    final unit = _units[code];
    if (unit != null && mounted) Get.to(() => UnitDetailView(unit: unit));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AppPage(
      appBar: AppBar(
        title: Text(widget.project.displayName),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view_outlined),
            tooltip: l.unitsByStatus,
            onPressed: () =>
                Get.to(() => FloorPlanView(project: widget.project)),
          ),
        ],
      ),
      bottomNavigationBar: _web == null
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    for (final entry in masterPlanColors.entries)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            color: Color(
                              int.parse(
                                'FF${entry.value.substring(1)}',
                                radix: 16,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(entry.key, style: const TextStyle(fontSize: 11)),
                        ],
                      ),
                  ],
                ),
              ),
            ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _failed
          ? AppEmptyState(
              message: l.detailLoadError,
              action: TextButton(onPressed: _load, child: Text(l.retry)),
            )
          : _web == null
          ? AppEmptyState(message: l.noMasterPlan)
          : WebViewWidget(controller: _web!),
    );
  }
}
