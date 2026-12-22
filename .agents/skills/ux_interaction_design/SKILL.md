
---
name: ux-interaction-design
description: Design user journeys, interaction flows, navigation, feedback, forms, loading states, empty states, error recovery, and intuitive user experiences.
---

# Skill: UX and Interaction Design

## 1. Purpose

Help the AI agent design interfaces around user goals and tasks rather than focusing only on visual appearance.

The agent should understand how users move through an application, make decisions, interact with controls, receive feedback, and recover from mistakes.

## 2. When to Use This Skill

Use when:
- Designing user journeys.
- Creating onboarding flows.
- Building forms and multi-step processes.
- Designing navigation.
- Implementing dialogs and menus.
- Creating interactive editors.
- Designing loading and error states.
- Improving task completion.
- Reducing user friction.
- Reviewing usability.

## 3. Scope and Responsibilities

Covers:
- User journeys.
- User flows.
- Information architecture.
- Navigation.
- Interaction patterns.
- Feedback.
- Form behavior.
- Loading states.
- Empty states.
- Error states.
- Confirmation.
- Undo and recovery.
- Progressive disclosure.
- Interaction consistency.

Related skills:
- `ui-design-principles`
- `design-system`
- `accessibility-review`
- `ui-component-engineering`
- `ui-design-review`

## 4. Engineering Principles

### 4.1 Design Around User Goals

Understand what the user wants to accomplish.

Examples:
- Create an account.
- Make a payment.
- Submit a claim.
- Upload a document.
- Edit an image.
- Find a transaction.

Design the shortest understandable workflow that safely achieves the goal.

### 4.2 Make System Status Visible

Users should understand what the application is doing.

Provide appropriate feedback for:
- Loading.
- Processing.
- Saving.
- Uploading.
- Success.
- Failure.
- Background operations.

### 4.3 Prefer Familiar Interaction Patterns

Use established conventions unless there is a strong reason to introduce a different interaction.

Predictability reduces the learning effort.

### 4.4 Prevent Errors Before They Happen

Use:
- Input constraints.
- Inline validation.
- Clear instructions.
- Appropriate defaults.
- Confirmation for destructive actions.
- Duplicate submission protection.

Do not rely exclusively on showing errors after users submit incorrect data.

### 4.5 Make Recovery Easy

When an operation fails, explain:
- What happened.
- What was affected.
- Whether data was saved.
- What the user can do next.

Provide retry or recovery actions when safe.

### 4.6 Use Progressive Disclosure

Show the information and controls users need at the current step.

Reveal advanced or secondary options when necessary.

Do not hide essential functionality behind confusing navigation.

### 4.7 Respect User Control

Avoid surprising:
- Automatic navigation.
- Destructive actions.
- Unexpected modal dialogs.
- Unrequested background operations.
- Lost unsaved changes.

Provide cancellation or recovery where appropriate.

## 5. UX Design Workflow

### Step 1: Understand the User Journey

Identify:
- Starting point.
- User goal.
- Required information.
- Decision points.
- Completion state.
- Failure scenarios.

### Step 2: Map the User Flow

Document:
- Screens.
- Actions.
- Decisions.
- System responses.
- Alternate paths.
- Error paths.

### Step 3: Reduce Friction

Evaluate:
- Unnecessary steps.
- Repeated information.
- Confusing terminology.
- Excessive form fields.
- Unclear navigation.
- Unnecessary confirmations.

### Step 4: Define Interaction States

For every important interaction, define:

- Initial.
- Hover, where applicable.
- Focus.
- Pressed.
- Loading.
- Success.
- Error.
- Disabled.
- Selected.

Not every component needs every state.

### Step 5: Design Feedback

Specify what happens after:
- A button click.
- A form submission.
- A save operation.
- A file upload.
- A network failure.
- A background process.

### Step 6: Design Error Recovery

Define:
- Error message.
- Recovery action.
- Data preservation.
- Retry behavior.
- Escalation path when recovery is unavailable.

### Step 7: Validate the Journey

Walk through the entire workflow as a user.

Check whether each step is understandable and whether users can recover from common mistakes.

## 6. Interaction Pattern Guidelines

### Forms

- Group related fields.
- Use clear labels.
- Explain unusual requirements.
- Validate at appropriate times.
- Preserve entered data after errors.
- Prevent accidental duplicate submissions.

### Dialogs

Use dialogs for focused decisions or tasks.

Avoid opening dialogs for every minor action.

### Notifications

Choose feedback according to importance:
- Inline messages for local field feedback.
- Toasts for brief operation feedback.
- Persistent banners for important ongoing conditions.
- Dialogs for decisions requiring user attention.

### Loading

Use an appropriate loading indicator for operations that take noticeable time.

For longer operations, communicate progress when meaningful progress information is available.

### Empty States

Explain:
- Why content is absent.
- What the user can do.
- How to get started.

### Destructive Actions

Make consequences clear.

Use confirmation when the action is significant and difficult to reverse.

Offer undo when the operation can safely support it.

## 7. Complex Interaction Workflows

For editors, dashboards, and administrative applications, consider:

- Selection state.
- Keyboard shortcuts.
- Drag-and-drop behavior.
- Undo and redo.
- Autosave.
- Conflict resolution.
- Multi-step operations.
- Progress indicators.
- Recovery after interruption.

Document state transitions explicitly.

## 8. Anti-Patterns

Avoid:
- Dead-end screens.
- Ambiguous actions.
- Missing feedback.
- Unnecessary confirmation dialogs.
- Forms that clear user input after errors.
- Loading indicators with no useful context.
- Error messages without recovery guidance.
- Unexpected navigation.
- Hidden primary actions.
- Inconsistent interaction behavior.
- Blocking users with avoidable steps.

## 9. Review Checklist

- [ ] User goal is clearly identified.
- [ ] User journey is documented.
- [ ] Navigation is understandable.
- [ ] Primary actions are obvious.
- [ ] Feedback is provided.
- [ ] Loading and error states exist.
- [ ] Empty states are useful.
- [ ] Forms preserve user input.
- [ ] Destructive actions are handled safely.
- [ ] Recovery paths are defined.
- [ ] Interaction patterns are consistent.
- [ ] Keyboard and accessibility requirements are considered.

## 10. Expected Output

Provide:
1. User goal and journey.
2. User-flow diagram where useful.
3. Screen and navigation structure.
4. Interaction specifications.
5. State-transition definitions.
6. Feedback and error behavior.
7. Recovery strategy.
8. Usability risks.
9. Recommendations.

## 11. Related Skills

- `ui-design-principles`
- `design-system`
- `accessibility-review`
- `ui-component-engineering`
- `ui-testing`
- `ui-design-review`
