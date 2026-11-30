import 'package:material_ui/material_ui.dart' as material_ui;

import 'en_stepper.dart' as legacy;

/// A material step whose state uses the standalone `material_ui` package.
@immutable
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

/// Callback for building the stepper's continue and cancel controls.
typedef EnStepperControlsBuilder = material_ui.Widget Function(
  material_ui.BuildContext context,
  material_ui.ControlsDetails details,
);

/// A stepper that accepts types from the standalone `material_ui` package.
class EnStepper extends material_ui.StatelessWidget {
  const EnStepper({
    super.key,
    required this.steps,
    this.physics,
    this.stepIconSize = 24.0,
    this.type = material_ui.StepperType.vertical,
    this.horizontalTitlePosition = legacy.HorizontalTitlePosition.inline,
    this.horizontalLinePosition = legacy.HorizontalLinePosition.top,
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
  final legacy.HorizontalTitlePosition horizontalTitlePosition;
  final legacy.HorizontalLinePosition horizontalLinePosition;
  final int currentStep;
  final material_ui.ValueChanged<int>? onStepTapped;
  final material_ui.VoidCallback? onStepContinue;
  final material_ui.VoidCallback? onStepCancel;
  final EnStepperControlsBuilder? controlsBuilder;
  final material_ui.Widget Function(int index, material_ui.StepState state)?
      stepIconBuilder;

  @override
  material_ui.Widget build(material_ui.BuildContext context) {
    return legacy.EnStepper(
      steps: [
        for (final step in steps)
          legacy.EnStep(
            icon: step.icon,
            title: step.title,
            subtitle: step.subtitle,
            content: step.content,
            state: legacy.StepState.values.byName(step.state.name),
            isActive: step.isActive,
          ),
      ],
      physics: physics,
      stepIconSize: stepIconSize,
      type: legacy.StepperType.values.byName(type.name),
      horizontalTitlePosition: horizontalTitlePosition,
      horizontalLinePosition: horizontalLinePosition,
      currentStep: currentStep,
      onStepTapped: onStepTapped,
      onStepContinue: onStepContinue,
      onStepCancel: onStepCancel,
      controlsBuilder: controlsBuilder == null
          ? null
          : (context, details) => controlsBuilder!(
                context,
                material_ui.ControlsDetails(
                  currentStep: details.currentStep,
                  onStepContinue: details.onStepContinue,
                  onStepCancel: details.onStepCancel,
                  stepIndex: details.stepIndex,
                ),
              ),
      stepIconBuilder: stepIconBuilder == null
          ? null
          : (index, state) => stepIconBuilder!(
                index,
                material_ui.StepState.values.byName(state.name),
              ),
    );
  }
}
