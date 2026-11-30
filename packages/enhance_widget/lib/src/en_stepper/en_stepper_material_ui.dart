import 'package:material_ui/material_ui.dart' as material_ui;

import 'en_stepper.dart' as legacy;

/// The enhanced horizontal stepper title position.
typedef HorizontalTitlePosition = legacy.HorizontalTitlePosition;

/// The enhanced horizontal stepper connector line position.
typedef HorizontalLinePosition = legacy.HorizontalLinePosition;

/// A material step whose design-system types come from `material_ui`.
@material_ui.immutable
class EnStep {
  const EnStep({
    this.icon,
    required this.title,
    this.subtitle,
    required this.content,
    this.state = material_ui.StepState.indexed,
    this.isActive = false,
  });

  final material_ui.Widget? icon;
  final material_ui.Widget title;
  final material_ui.Widget? subtitle;
  final material_ui.Widget content;
  final material_ui.StepState state;
  final bool isActive;
}

/// A stepper whose public Material types are from the standalone `material_ui`
/// package. The horizontal title and line position properties are retained for
/// API compatibility; the underlying Material stepper controls their layout.
class EnStepper extends material_ui.StatelessWidget {
  const EnStepper({
    super.key,
    required this.steps,
    this.physics,
    this.stepIconSize = 24.0,
    this.type = material_ui.StepperType.vertical,
    this.horizontalTitlePosition = HorizontalTitlePosition.inline,
    this.horizontalLinePosition = HorizontalLinePosition.top,
    this.currentStep = 0,
    this.onStepTapped,
    this.onStepContinue,
    this.onStepCancel,
    this.controlsBuilder,
    this.stepIconBuilder,
  }) : assert(0 <= currentStep && currentStep < steps.length);

  final List<EnStep> steps;
  final material_ui.ScrollPhysics? physics;
  final double? stepIconSize;
  final material_ui.StepperType type;
  final HorizontalTitlePosition horizontalTitlePosition;
  final HorizontalLinePosition horizontalLinePosition;
  final int currentStep;
  final material_ui.ValueChanged<int>? onStepTapped;
  final material_ui.VoidCallback? onStepContinue;
  final material_ui.VoidCallback? onStepCancel;
  final material_ui.ControlsWidgetBuilder? controlsBuilder;
  final material_ui.StepIconBuilder? stepIconBuilder;

  @override
  material_ui.Widget build(material_ui.BuildContext context) {
    return material_ui.Stepper(
      steps: [
        for (final step in steps)
          material_ui.Step(
            title: step.title,
            subtitle: step.subtitle,
            content: step.content,
            state: step.state,
            isActive: step.isActive,
          ),
      ],
      physics: physics,
      stepIconHeight: stepIconSize,
      stepIconWidth: stepIconSize,
      type: type,
      currentStep: currentStep,
      onStepTapped: onStepTapped,
      onStepContinue: onStepContinue,
      onStepCancel: onStepCancel,
      controlsBuilder: controlsBuilder,
      stepIconBuilder: stepIconBuilder,
    );
  }
}
