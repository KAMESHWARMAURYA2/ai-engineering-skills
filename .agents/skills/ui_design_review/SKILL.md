
---
name: ui-design-review
description: Conduct structured visual and usability reviews of web, mobile, and desktop interfaces, identifying layout, consistency, accessibility, interaction, and design-system issues.
---

# Skill: UI Design Review

## 1. Purpose

Help the AI agent evaluate the quality of an existing interface and identify specific improvements.

The review should assess:
- Visual quality.
- Layout.
- Usability.
- Design consistency.
- Responsiveness.
- Accessibility.
- Interaction behavior.
- Content hierarchy.

The objective is to identify actionable problems rather than provide subjective feedback such as "make it more modern."

## 2. When to Use This Skill

Use when:
- Reviewing a new screen.
- Reviewing an existing application.
- Evaluating generated UI.
- Reviewing a design implementation against a reference.
- Preparing a UI for release.
- Auditing design-system consistency.
- Reviewing responsive layouts.
- Improving user experience.

## 3. Scope and Responsibilities

Covers:
- Visual inspection.
- Layout assessment.
- Typography.
- Color.
- Spacing.
- Component consistency.
- Responsive behavior.
- Accessibility.
- Interaction states.
- Usability.
- Design-to-code consistency.

Related skills:
- `ui-design-principles`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ux-interaction-design`

## 4. Review Principles

### 4.1 Review Against the Intended Purpose

Understand:
- Target user.
- Screen objective.
- Primary task.
- Brand and design requirements.
- Supported devices.
- Reference designs, if provided.

Do not criticize a design for not following a different product's visual style.

### 4.2 Separate Objective Issues from Preferences

Objective issues include:
- Text overflow.
- Inconsistent spacing tokens.
- Unreadable contrast.
- Missing focus indicators.
- Broken navigation.
- Inaccessible controls.

Subjective recommendations include:
- Alternative color palettes.
- Different visual styles.
- Optional decorative changes.

Clearly distinguish the two.

### 4.3 Evaluate the Complete Experience

Do not review only the initial screen.

Consider:
- Loading.
- Empty.
- Error.
- Success.
- Disabled.
- Selected.
- Focus.
- Responsive states.

### 4.4 Prioritize by User Impact

Fix problems that prevent users from completing important tasks before minor decorative improvements.

## 5. UI Review Workflow

### Step 1: Gather Evidence

Inspect available:
- Screenshots.
- Design files.
- Running application.
- Source code.
- Design tokens.
- User-flow documentation.
- Reference designs.

Do not claim to have inspected a state or viewport that was not available.

### Step 2: Review Visual Hierarchy

Check:
- Page purpose.
- Primary action.
- Heading hierarchy.
- Content grouping.
- Spacing.
- Alignment.
- Information density.

### Step 3: Review Components

Check:
- Consistent buttons.
- Inputs.
- Cards.
- Navigation.
- Dialogs.
- Icons.
- Borders.
- Radius.
- States.

### Step 4: Review Responsive Behavior

Check relevant:
- Small mobile.
- Large mobile.
- Tablet.
- Laptop.
- Desktop.
- Resized application windows.

Identify overflow, clipping, and layout failures.

### Step 5: Review Accessibility

Check:
- Keyboard navigation.
- Focus visibility.
- Labels.
- Contrast.
- Screen reader semantics.
- Touch target usability.
- Text scaling.

### Step 6: Review Interactions

Check:
- Primary and secondary actions.
- Loading.
- Validation.
- Error handling.
- Empty states.
- Feedback.
- Recovery.

### Step 7: Report Findings

For each finding, provide:
- Severity.
- Screen or component.
- Specific issue.
- User impact.
- Recommended fix.

## 6. Severity Classification

**Critical**
- Core workflow cannot be completed.
- Major interaction is broken.
- Severe accessibility or security-related UI issue.

**High**
- Important task is significantly difficult.
- Major responsive failure.
- Important content or action is inaccessible.

**Medium**
- Meaningful usability or consistency problem.
- Confusing interaction.
- Visual hierarchy issue that affects task completion.

**Low**
- Minor spacing, typography, or alignment issue.
- Small visual inconsistency.

**Suggestion**
- Optional improvement without a clear defect.

Do not inflate severity for stylistic preferences.

## 7. Review Standards

Evaluate:

### Visual quality
- Alignment.
- Spacing.
- Typography.
- Color.
- Hierarchy.
- Contrast.

### Usability
- Clarity.
- Navigation.
- Discoverability.
- Cognitive load.
- Task completion.

### Responsiveness
- Reflow.
- Overflow.
- Layout adaptation.
- Touch usability.
- Window resizing.

### Accessibility
- Semantics.
- Keyboard operation.
- Focus.
- Contrast.
- Assistive technology support.

### Consistency
- Design tokens.
- Components.
- Interaction patterns.
- Navigation conventions.

## 8. Anti-Patterns

Avoid:
- Vague feedback.
- Subjective criticism presented as a defect.
- Recommending redesign without understanding requirements.
- Reviewing only screenshots when behavior is critical.
- Ignoring responsive layouts.
- Ignoring empty and error states.
- Suggesting unnecessary animations.
- Claiming accessibility compliance without evidence.
- Recommending inconsistent visual changes.

## 9. Review Checklist

- [ ] Screen purpose is clear.
- [ ] Visual hierarchy is appropriate.
- [ ] Typography is readable.
- [ ] Spacing and alignment are consistent.
- [ ] Colors and contrast are appropriate.
- [ ] Components follow the design system.
- [ ] Responsive layouts work.
- [ ] Interactions are understandable.
- [ ] Loading and empty states are covered.
- [ ] Error recovery is clear.
- [ ] Keyboard behavior is reviewed.
- [ ] Accessibility issues are identified.
- [ ] Findings are prioritized.
- [ ] Recommendations are actionable.

## 10. Expected Output

Provide:

### Overall Assessment

Summarize the quality and readiness of the interface.

### Findings

For each issue:

- Severity.
- Screen/component.
- Problem.
- User impact.
- Recommended change.

### Positive Observations

Identify aspects that already work well.

### Recommended Priority

List the most valuable improvements first.

### Validation

Explain which screens, states, devices, and interactions were actually inspected.

## 11. Related Skills

- `ui-design-principles`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ux-interaction-design`
- `ui-component-engineering`
- `ui-testing`
