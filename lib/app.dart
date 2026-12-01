import 'package:flutter/material.dart';

import 'ui/core/theme/app_theme.dart';
import 'ui/features/tutor/view_models/tutor_view_model.dart';
import 'ui/features/tutor/views/tutor_workspace_screen.dart';

/// Root ShikshAI application widget wired to the fixed `DESIGN.md` theme.
class ShikshAiApp extends StatelessWidget {
  const ShikshAiApp({
    super.key,
    required this.viewModel,
    this.useGoogleFonts = true,
  });

  final TutorViewModel viewModel;
  final bool useGoogleFonts;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShikshAI — Regional STEM Tutor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(useGoogleFonts: useGoogleFonts),
      home: TutorWorkspaceScreen(viewModel: viewModel),
    );
  }
}
