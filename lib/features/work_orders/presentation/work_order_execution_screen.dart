import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import '../../../app/theme/industrial_widgets.dart';
import '../../../core/providers/core_providers.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../offline_sync/presentation/sync_provider.dart';
import '../domain/work_order_models.dart';
import 'work_order_providers.dart';

/// SCREEN 3: Work Order Execution & Telemetry Log.
class WorkOrderExecutionScreen extends ConsumerStatefulWidget {
  const WorkOrderExecutionScreen({super.key, required this.workOrderId});

  final String workOrderId;

  @override
  ConsumerState<WorkOrderExecutionScreen> createState() =>
      _WorkOrderExecutionScreenState();
}

class _WorkOrderExecutionScreenState
    extends ConsumerState<WorkOrderExecutionScreen> {
  final _notesController = TextEditingController();
  final List<List<Offset>> _signatureStrokes = [];
  bool _notesInitialized = false;
  bool _isRecordingMemo = false;
  bool _isPlayingMemo = false;
  int _recordSeconds = 0;
  Timer? _recordTimer;

  @override
  void dispose() {
    _notesController.dispose();
    _recordTimer?.cancel();
    super.dispose();
  }

  void _toggleVoiceRecording(String technicianId, String? equipmentId) {
    if (_isRecordingMemo) {
      _recordTimer?.cancel();
      final duration = _recordSeconds == 0 ? 12 : _recordSeconds;
      setState(() {
        _isRecordingMemo = false;
        _recordSeconds = 0;
      });
      unawaited(
        ref
            .read(workOrderRepositoryProvider)
            .captureEvidenceAndQueue(
              workOrderId: widget.workOrderId,
              kind: 'voice_memo',
              label: 'Field Audio Memo (${duration}s)',
              technicianId: technicianId,
              equipmentId: equipmentId,
              durationSeconds: duration,
              byteSize: duration * 16000,
            ),
      );
      unawaited(ref.read(hapticServiceProvider).scanVerified());
    } else {
      setState(() {
        _isRecordingMemo = true;
        _recordSeconds = 0;
      });
      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _recordSeconds++);
      });
      unawaited(ref.read(hapticServiceProvider).checklistTick());
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderAsync = ref.watch(workOrderDetailProvider(widget.workOrderId));
    final tasksAsync = ref.watch(
      workOrderChecklistProvider(widget.workOrderId),
    );
    final evidenceAsync = ref.watch(
      workOrderEvidenceProvider(widget.workOrderId),
    );
    final authUser = ref.watch(authControllerProvider);
    final technicianId = authUser?.technicianId ?? 'TECH-409';

    return orderAsync.when(
      data: (order) {
        if (order == null) {
          return Scaffold(
            backgroundColor: FieldOpsColors.canvasVoid,
            appBar: AppBar(title: Text(widget.workOrderId)),
            body: const Center(
              child: Text('Work order not found in local SQLite cache.'),
            ),
          );
        }

        if (!_notesInitialized) {
          _notesController.text = order.notes;
          _notesInitialized = true;
        }

        return Scaffold(
          backgroundColor: FieldOpsColors.canvasVoid,
          appBar: AppBar(
            title: Text(
              '${order.id}: ${_shortTitle(order.title)}',
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              TextButton.icon(
                onPressed: () async {
                  await ref
                      .read(syncControllerProvider.notifier)
                      .processSyncQueue();
                  if (context.mounted) {
                    context.go(AppRoutes.syncInspector);
                  }
                },
                icon: Icon(
                  order.isSynced ? Icons.cloud_done : Icons.cloud_upload,
                  color: order.isSynced
                      ? FieldOpsColors.tacticalTeal
                      : FieldOpsColors.industrialAmber,
                ),
                label: Text(
                  order.isSynced ? 'Synced' : 'Upload',
                  style: TextStyle(
                    color: order.isSynced
                        ? FieldOpsColors.tacticalTeal
                        : FieldOpsColors.industrialAmber,
                  ),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Order Metadata Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: FieldOpsColors.surfaceBase,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: FieldOpsColors.surfaceBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        PriorityBadge(priority: order.priority),
                        const SizedBox(width: 8),
                        Text(
                          'REV v${order.version}',
                          style: FieldOpsTypography.mono.copyWith(
                            fontSize: 12,
                            color: FieldOpsColors.tacticalTeal,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          WorkOrderStatus.fromWire(order.status).label,
                          style: FieldOpsTypography.caption.copyWith(
                            color: FieldOpsColors.industrialAmber,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(order.title, style: FieldOpsTypography.headline),
                    const SizedBox(height: 6),
                    Text(
                      order.description,
                      style: FieldOpsTypography.body.copyWith(
                        color: FieldOpsColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Task Checklist
              const Text(
                'TASK CHECKLIST (INSTANT DRIFT PERSISTENCE)',
                style: FieldOpsTypography.sectionLabel,
              ),
              const SizedBox(height: 10),
              tasksAsync.when(
                data: (tasks) {
                  if (tasks.isEmpty) {
                    return const Text(
                      'No checklist steps attached.',
                      style: FieldOpsTypography.caption,
                    );
                  }
                  return Column(
                    children: [
                      for (final task in tasks)
                        _ChecklistRow(
                          task: task,
                          onToggle: (nextValue) async {
                            await ref
                                .read(hapticServiceProvider)
                                .checklistTick();
                            await ref
                                .read(workOrderRepositoryProvider)
                                .toggleTaskAndQueueMutation(
                                  workOrderId: order.id,
                                  taskId: task.id,
                                  isCompleted: nextValue,
                                  technicianId: technicianId,
                                );
                          },
                        ),
                    ],
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Checklist error: $e'),
              ),

              const SizedBox(height: 20),

              // Evidence Capture
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'EVIDENCE CAPTURE (EXIF + GPS STAMPED)',
                      style: FieldOpsTypography.sectionLabel,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      await ref.read(hapticServiceProvider).scanVerified();
                      await ref
                          .read(workOrderRepositoryProvider)
                          .captureEvidenceAndQueue(
                            workOrderId: order.id,
                            kind: 'photo',
                            label: 'Inspection Photo',
                            technicianId: technicianId,
                            equipmentId: order.equipmentId,
                          );
                    },
                    icon: const Icon(
                      Icons.add_a_photo_outlined,
                      size: 18,
                      color: FieldOpsColors.industrialAmber,
                    ),
                    label: const Text('Add Photo'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              evidenceAsync.when(
                data: (items) => SizedBox(
                  height: 112,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: items.length + 1,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      if (index == items.length) {
                        return InkWell(
                          onTap: () async {
                            await ref
                                .read(hapticServiceProvider)
                                .scanVerified();
                            await ref
                                .read(workOrderRepositoryProvider)
                                .captureEvidenceAndQueue(
                                  workOrderId: order.id,
                                  kind: 'photo',
                                  label: 'Bearing Photo',
                                  technicianId: technicianId,
                                  equipmentId: order.equipmentId,
                                );
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 108,
                            decoration: BoxDecoration(
                              color: FieldOpsColors.surfaceBase,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: FieldOpsColors.industrialAmber
                                    .withValues(alpha: 0.5),
                              ),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_circle_outline,
                                  color: FieldOpsColors.industrialAmber,
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Add Stamped',
                                  style: FieldOpsTypography.caption,
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return _EvidenceCard(attachment: items[index]);
                    },
                  ),
                ),
                loading: () => const SizedBox(height: 80),
                error: (e, _) => Text('Evidence error: $e'),
              ),

              const SizedBox(height: 20),

              // Voice Note Memo
              const Text(
                'VOICE NOTE MEMO',
                style: FieldOpsTypography.sectionLabel,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: FieldOpsColors.surfaceBase,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: FieldOpsColors.surfaceBorder),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => _toggleVoiceRecording(
                        technicianId,
                        order.equipmentId,
                      ),
                      icon: Icon(
                        _isRecordingMemo ? Icons.stop_circle : Icons.mic,
                        color: _isRecordingMemo
                            ? FieldOpsColors.criticalCrimson
                            : FieldOpsColors.industrialAmber,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isRecordingMemo
                                ? 'Recording field audio... 0:${_recordSeconds.toString().padLeft(2, '0')}'
                                : 'Acoustic Inspection Memo (0:14 / 1:32)',
                            style: FieldOpsTypography.mono.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: _isRecordingMemo
                                ? ((_recordSeconds % 10) / 10)
                                : (_isPlayingMemo ? 0.65 : 0.25),
                            backgroundColor: FieldOpsColors.surfaceBorder,
                            color: _isRecordingMemo
                                ? FieldOpsColors.criticalCrimson
                                : FieldOpsColors.tacticalTeal,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () =>
                          setState(() => _isPlayingMemo = !_isPlayingMemo),
                      icon: Icon(
                        _isPlayingMemo ? Icons.pause : Icons.play_arrow,
                        color: FieldOpsColors.tacticalTeal,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Field Notes & Sign-Off Signature
              const Text(
                'FIELD TELEMETRY NOTES & SIGNATURE',
                style: FieldOpsTypography.sectionLabel,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter field observations or OT notes...',
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: FieldOpsColors.surfaceBase,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: FieldOpsColors.surfaceBorder),
                ),
                child: Stack(
                  children: [
                    GestureDetector(
                      onPanStart: (details) {
                        setState(() {
                          _signatureStrokes.add([details.localPosition]);
                        });
                      },
                      onPanUpdate: (details) {
                        setState(() {
                          _signatureStrokes.last.add(details.localPosition);
                        });
                      },
                      child: CustomPaint(
                        painter: _SignaturePainter(_signatureStrokes),
                        size: Size.infinite,
                      ),
                    ),
                    Positioned(
                      left: 12,
                      top: 8,
                      child: Text(
                        _signatureStrokes.isEmpty
                            ? 'Sign here for LOTO clearance'
                            : 'Technician Signature Captured',
                        style: FieldOpsTypography.caption,
                      ),
                    ),
                    if (_signatureStrokes.isNotEmpty)
                      Positioned(
                        right: 4,
                        top: 4,
                        child: IconButton(
                          tooltip: 'Clear Signature',
                          onPressed: () =>
                              setState(() => _signatureStrokes.clear()),
                          icon: const Icon(Icons.clear, size: 18),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: () async {
                  await ref
                      .read(workOrderRepositoryProvider)
                      .saveWorkOrderNotesAndQueue(
                        workOrderId: order.id,
                        notes: _notesController.text,
                        status: order.status == 'pending'
                            ? 'in_progress'
                            : order.status,
                      );
                  if (_signatureStrokes.isNotEmpty) {
                    await ref
                        .read(workOrderRepositoryProvider)
                        .captureEvidenceAndQueue(
                          workOrderId: order.id,
                          kind: 'signature',
                          label: 'Technician Sign-Off',
                          technicianId: technicianId,
                          equipmentId: order.equipmentId,
                          byteSize: 24576,
                        );
                  }
                  await ref.read(hapticServiceProvider).scanVerified();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Saved to Drift SQLite & queued mutation for OT sync.',
                        ),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.save_outlined),
                label: const Text('Save & Queue Mutation'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: Text(widget.workOrderId)),
        body: Center(child: Text('Error loading order: $err')),
      ),
    );
  }

  String _shortTitle(String title) {
    return title.length > 22 ? '${title.substring(0, 22)}...' : title;
  }
}

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({required this.task, required this.onToggle});

  final WorkOrderTaskEntity task;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: FieldOpsColors.surfaceBase,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: task.isCompleted
                ? FieldOpsColors.tacticalTeal.withValues(alpha: 0.45)
                : FieldOpsColors.surfaceBorder,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: CheckboxListTile(
          value: task.isCompleted,
          activeColor: FieldOpsColors.tacticalTeal,
          checkColor: FieldOpsColors.canvasVoid,
          onChanged: (value) => onToggle(value ?? false),
          title: Text(
            '${task.sortOrder}. ${task.title}',
            style: FieldOpsTypography.body.copyWith(
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
              color: task.isCompleted
                  ? FieldOpsColors.textSecondary
                  : FieldOpsColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _EvidenceCard extends StatelessWidget {
  const _EvidenceCard({required this.attachment});

  final EvidenceEntity attachment;

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> meta = const {};
    try {
      meta = jsonDecode(attachment.metadataJson) as Map<String, dynamic>;
    } catch (_) {}

    final icon = switch (attachment.kind) {
      'voice_memo' => Icons.graphic_eq,
      'signature' => Icons.draw,
      _ => Icons.photo_camera_back,
    };

    return Container(
      width: 142,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: FieldOpsColors.surfaceBase,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FieldOpsColors.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: FieldOpsColors.tacticalTeal),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  attachment.kind.toUpperCase(),
                  style: FieldOpsTypography.caption.copyWith(
                    color: FieldOpsColors.tacticalTeal,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Text(
            attachment.label,
            style: FieldOpsTypography.body.copyWith(fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            meta['gpsLat'] != null
                ? 'GPS ${double.parse(meta['gpsLat'].toString()).toStringAsFixed(3)}'
                : 'EXIF Stamped',
            style: FieldOpsTypography.mono.copyWith(
              fontSize: 10,
              color: FieldOpsColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SignaturePainter extends CustomPainter {
  _SignaturePainter(this.strokes);

  final List<List<Offset>> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = FieldOpsColors.tacticalTeal
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (var i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}
