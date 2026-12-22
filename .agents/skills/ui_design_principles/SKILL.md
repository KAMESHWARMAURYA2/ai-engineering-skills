
---
name: ui-design-principles
description: Apply professional user interface design principles to create visually clear, consistent, usable, accessible, and user-centered web, mobile, and desktop interfaces.
---

# Skill: UI Design Principles

## 1. Purpose

Help the AI agent design interfaces that are visually appealing, understandable, predictable, and easy to use.

The agent must consider both visual quality and usability.

A good interface should help users understand:
- Where they are.
- What they can do.
- What action to take next.
- What happened after an action.
- How to recover from an error.

## 2. When to Use This Skill

Use when:
- Designing a new application.
- Creating screens or page layouts.
- Improving an existing UI.
- Establishing visual direction.
- Reviewing visual consistency.
- Designing dashboards.
- Building forms and workflows.
- Creating mobile or desktop interfaces.
- Evaluating usability.

## 3. Scope and Responsibilities

Covers:
- Visual hierarchy.
- Layout composition.
- Typography.
- Color systems.
- Spacing.
- Alignment.
- Contrast.
- Information density.
- Component consistency.
- Visual feedback.
- User-centered design.
- Design critique.

This skill provides platform-independent principles. Use platform-specific skills for implementation details.

## 4. Engineering and Design Principles

### 4.1 Understand the User Before Designing

Identify:
- Target users.
- Their goals.
- Their technical familiarity.
- Their environment.
- Their most frequent tasks.
- Their accessibility needs.
- Their constraints.

Design around user tasks rather than simply arranging available data.

### 4.2 Establish Visual Hierarchy

The most important information should be easiest to notice.

Use:
- Typography.
- Size.
- Weight.
- Contrast.
- Spacing.
- Alignment.
- Position.
- Grouping.

A screen should communicate its primary purpose without requiring users to inspect every element.

### 4.3 Maintain Consistency

Use consistent:
- Buttons.
- Input fields.
- Typography.
- Colors.
- Spacing.
- Navigation.
- Icons.
- Interaction patterns.

Consistency reduces the effort required to learn an application.

### 4.4 Apply Gestalt Principles

Consider:
- Proximity: related elements should be visually grouped.
- Similarity: similar elements should look and behave similarly.
- Continuity: layouts should guide visual movement naturally.
- Common region: related information can share a container.
- Figure-ground: important content must remain distinguishable from its background.

### 4.5 Use White Space Intentionally

White space improves:
- Readability.
- Focus.
- Separation.
- Visual balance.
- Information comprehension.

Do not fill every available space with cards, borders, icons, or labels.

### 4.6 Prioritize Content

Every element should serve a user goal.

Avoid:
- Decorative information competing with primary actions.
- Excessive dashboard cards.
- Unnecessary labels.
- Repeated explanations.
- Too many simultaneous visual accents.

## 5. Visual Design Workflow

### Step 1: Understand the Screen's Purpose

Define:
- Primary user goal.
- Primary action.
- Supporting information.
- Secondary actions.
- Important states.

### Step 2: Organize Information

Group related information into meaningful sections.

Decide:
- What must be visible immediately?
- What can be progressively disclosed?
- What should be secondary?
- What requires emphasis?

### Step 3: Establish Layout

Choose a layout appropriate to the content:
- Single column.
- Multi-column.
- Sidebar.
- Master-detail.
- Grid.
- Dashboard.
- Full-screen workspace.

### Step 4: Define Visual Hierarchy

Establish:
- Page title.
- Section headings.
- Supporting text.
- Primary actions.
- Secondary actions.
- Metadata.

### Step 5: Define Visual Language

Select:
- Typography scale.
- Color palette.
- Spacing scale.
- Border and radius conventions.
- Elevation.
- Icon style.

Prefer semantic design tokens over arbitrary values.

### Step 6: Review Interaction Clarity

Ensure that:
- Interactive elements look interactive.
- Disabled states are understandable.
- Primary actions are obvious.
- Feedback is visible.
- Destructive actions are distinguishable.

### Step 7: Evaluate the Result

Review the screen at realistic content lengths, different viewport sizes, and important interaction states.

## 6. Visual Design Standards

### Typography

Use a deliberate hierarchy for:
- Display headings.
- Page titles.
- Section titles.
- Body text.
- Supporting text.
- Labels.
- Metadata.

Keep body text readable and avoid excessive font styles.

### Color

Use colors with semantic meaning:
- Primary.
- Secondary.
- Background.
- Surface.
- Text.
- Muted text.
- Border.
- Success.
- Warning.
- Error.
- Information.

Do not communicate critical information through color alone.

### Spacing

Use a consistent spacing scale.

Keep related elements closer together than unrelated sections.

### Components

Components should have:
- Clear purpose.
- Consistent visual behavior.
- Predictable interaction.
- Appropriate states.
- Reusable styling.

### Information Density

Choose density according to the user task.

A data-heavy administration screen may need more information than a consumer onboarding screen.

Do not apply the same density to every interface.

## 7. Design Trade-offs

Evaluate:
- Simplicity versus information density.
- Visual emphasis versus distraction.
- Customization versus consistency.
- Familiar patterns versus novelty.
- Compactness versus readability.
- Progressive disclosure versus discoverability.

A visually impressive design is not successful if users struggle to complete their tasks.

## 8. Anti-Patterns

Avoid:
- Too many colors.
- Too many font sizes.
- Inconsistent spacing.
- Excessive card-based layouts.
- Unnecessary gradients and shadows.
- Poor contrast.
- Overloaded dashboards.
- Ambiguous buttons.
- Decorative animations that interrupt tasks.
- Using icons without clear meaning.
- Copying a visual trend without considering the user.

## 9. Review Checklist

- [ ] Screen purpose is clear.
- [ ] Primary action is obvious.
- [ ] Information hierarchy is understandable.
- [ ] Related content is grouped.
- [ ] Typography is consistent.
- [ ] Colors have semantic meaning.
- [ ] Contrast is sufficient.
- [ ] Spacing is consistent.
- [ ] Components are visually coherent.
- [ ] Information density suits the task.
- [ ] Interaction states are clear.
- [ ] Layout works with realistic content.

## 10. Expected Output

Provide:
1. Screen purpose and target user.
2. Content hierarchy.
3. Recommended layout.
4. Visual direction.
5. Typography and color guidance.
6. Component recommendations.
7. Interaction considerations.
8. Usability issues.
9. Design improvements.

When useful, provide a wireframe or structured screen specification before implementation.

## 11. Related Skills

- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ux-interaction-design`
- `ui-design-review`
- `ui-architecture`
