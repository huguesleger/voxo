import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

class DictationSettingsWatcher extends StatefulWidget {
  const DictationSettingsWatcher({required this.child, super.key});

  final Widget child;

  @override
  State<DictationSettingsWatcher> createState() => _DictationSettingsWatcherState();
}

class _DictationSettingsWatcherState extends State<DictationSettingsWatcher> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () => context.read<DictationCubit>().recheck());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
