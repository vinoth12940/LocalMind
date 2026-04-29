---
version: alpha
name: LocalMind
description: Privacy-first local AI assistant for iPhone — run LLMs on-device with thinking, tool calling, and vision. No cloud, no data leaves your phone.
colors:
  primary: "#0A0A0A"
  secondary: "#8E8E93"
  tertiary: "#0A84FF"
  accent-green: "#30D158"
  accent-orange: "#FF9F0A"
  accent-red: "#FF453A"
  accent-purple: "#BF5AF2"
  neutral: "#F2F2F7"
  surface: "#FFFFFF"
  surface-elevated: "#FFFFFF"
  on-primary: "#FFFFFF"
  on-surface: "#0A0A0A"
  on-surface-secondary: "#8E8E93"
  thinking-bg: "#1C1C1E"
  thinking-text: "#98989D"
  user-bubble: "#0A84FF"
  user-bubble-text: "#FFFFFF"
  assistant-bubble: "#F2F2F7"
  assistant-bubble-text: "#0A0A0A"
  tool-call-bg: "#E8F5E9"
  tool-call-border: "#30D158"
  vision-indicator: "#BF5AF2"
typography:
  h1:
    fontFamily: SF Pro Display
    fontSize: 34px
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: "0.37px"
  h2:
    fontFamily: SF Pro Display
    fontSize: 22px
    fontWeight: 700
    lineHeight: 1.27
    letterSpacing: "0.35px"
  h3:
    fontFamily: SF Pro Display
    fontSize: 20px
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: "0.38px"
  body:
    fontFamily: SF Pro Text
    fontSize: 17px
    fontWeight: 400
    lineHeight: 1.41
    letterSpacing: "-0.41px"
  body-sm:
    fontFamily: SF Pro Text
    fontSize: 15px
    fontWeight: 400
    lineHeight: 1.4
    letterSpacing: "-0.24px"
  caption:
    fontFamily: SF Pro Text
    fontSize: 13px
    fontWeight: 400
    lineHeight: 1.38
    letterSpacing: "-0.08px"
  label-caps:
    fontFamily: SF Pro Text
    fontSize: 11px
    fontWeight: 600
    letterSpacing: "0.06px"
  mono:
    fontFamily: SF Mono
    fontSize: 15px
    fontWeight: 400
    lineHeight: 1.4
  token-counter:
    fontFamily: SF Mono
    fontSize: 11px
    fontWeight: 500
    lineHeight: 1.0
rounded:
  sm: 8px
  md: 12px
  lg: 16px
  xl: 20px
  bubble: 20px
  full: 9999px
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  xxl: 48px
elevation:
  sm: "0 1px 3px rgba(0,0,0,0.08)"
  md: "0 4px 12px rgba(0,0,0,0.12)"
  lg: "0 8px 24px rgba(0,0,0,0.16)"
components:
  chat-input-bar:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.on-surface}"
    borderColor: "#C7C7CC"
    rounded: "{rounded.lg}"
    padding: "12px 16px"
    placeholderColor: "{colors.on-surface-secondary}"
  send-button:
    backgroundColor: "{colors.tertiary}"
    textColor: "{colors.on-primary}"
    rounded: "{rounded.full}"
    size: 32px
  send-button-disabled:
    backgroundColor: "#C7C7CC"
    textColor: "{colors.on-primary}"
  user-message-bubble:
    backgroundColor: "{colors.user-bubble}"
    textColor: "{colors.user-bubble-text}"
    rounded: "{rounded.bubble}"
    padding: "10px 16px"
    maxWidth: "80%"
    align: right
  assistant-message-bubble:
    backgroundColor: "{colors.assistant-bubble}"
    textColor: "{colors.assistant-bubble-text}"
    rounded: "{rounded.bubble}"
    padding: "10px 16px"
    maxWidth: "85%"
    align: left
  thinking-bubble:
    backgroundColor: "{colors.thinking-bg}"
    textColor: "{colors.thinking-text}"
    rounded: "{rounded.md}"
    padding: "8px 14px"
    borderColor: "#38383A"
  tool-call-card:
    backgroundColor: "{colors.tool-call-bg}"
    textColor: "{colors.on-surface}"
    rounded: "{rounded.md}"
    padding: "10px 14px"
    borderColor: "{colors.tool-call-border}"
  vision-preview:
    backgroundColor: "{colors.neutral}"
    rounded: "{rounded.md}"
    padding: 0
    overlayColor: "rgba(0,0,0,0.4)"
  model-selector:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.on-surface}"
    borderColor: "#C7C7CC"
    rounded: "{rounded.sm}"
    padding: "6px 12px"
    iconColor: "{colors.on-surface-secondary}"
  nav-tab-active:
    backgroundColor: transparent
    textColor: "{colors.tertiary}"
    indicatorColor: "{colors.tertiary}"
  nav-tab-inactive:
    backgroundColor: transparent
    textColor: "{colors.on-surface-secondary}"
  progress-ring:
    trackColor: "{colors.neutral}"
    fillColor: "{colors.tertiary}"
  settings-group:
    backgroundColor: "{colors.surface}"
    rounded: "{rounded.md}"
    padding: 0
  settings-row:
    backgroundColor: transparent
    textColor: "{colors.on-surface}"
    secondaryColor: "{colors.on-surface-secondary}"
    padding: "11px 16px"
  toggle-on:
    fillColor: "{colors.tertiary}"
    knobColor: "{colors.surface}"
  toggle-off:
    fillColor: "#E5E5EA"
    knobColor: "{colors.surface}"
  error-banner:
    backgroundColor: "{colors.accent-red}"
    textColor: "{colors.on-primary}"
    rounded: "{rounded.sm}"
    padding: "12px 16px"
  model-download-card:
    backgroundColor: "{colors.surface}"
    rounded: "{rounded.md}"
    padding: "16px"
    borderColor: "#E5E5EA"
  model-download-progress:
    trackColor: "{colors.neutral}"
    fillColor: "{colors.accent-green}"
---

## Overview

LocalMind is a privacy-first AI chat assistant that runs entirely on-device using Apple's MLX framework. No data ever leaves the iPhone. The design language follows Apple Human Interface Guidelines closely — native iOS feel with SF Pro typography, system colors where possible, and familiar interaction patterns. The personality is calm, capable, and private — like a personal notebook that thinks.

Dark mode is the default (on-device AI feels techy and focused), with light mode support. The UI should feel like a blend between Apple's Messages app and the ChatGPT iOS app, but with distinctive signals for on-device features: thinking indicators, tool execution cards, and vision input.

The primary differentiator visually: subtle visual cues that reinforce "this is running on YOUR phone" — a local indicator badge, model size info, token counters, and memory usage stats that build trust and transparency.

## Colors

- **Primary (#0A0A0A):** Core text in light mode. Near-black for maximum readability.
- **Secondary (#8E8E93):** Apple system gray — metadata, timestamps, disabled states, secondary text.
- **Tertiary (#0A84FF):** Apple system blue — primary actions (send button, links, active tabs, selection). Familiar and native.
- **Accent Green (#30D158):** Success states, tool call completion, model ready indicator, download complete.
- **Accent Orange (#FF9F0A):** Warnings, model loading, thinking in progress.
- **Accent Purple (#BF5AF2):** Vision mode indicator — camera icon, image previews, multimodal state.
- **Neutral (#F2F2F7):** Light mode background, assistant bubbles, grouped backgrounds. Matches iOS system grouped background.
- **Thinking Background (#1C1C1E):** Dark surface for collapsible thinking/reasoning blocks. Visually distinct from chat bubbles.

### Dark Mode Overrides

In dark mode, swap:
- primary ↔ #F2F2F7 (text becomes light)
- secondary ↔ #636366
- neutral → #1C1C1E (background becomes dark)
- surface → #1C1C1E
- assistant-bubble → #2C2C2E
- user-bubble stays #0A84FF

## Typography

SF Pro family throughout (native iOS). No custom fonts — maximum performance and native feel.

- **SF Pro Display** for headings (h1, h2, h3) — used in nav titles, settings headers.
- **SF Pro Text** for body, captions, labels — all chat content, UI chrome.
- **SF Mono** for code blocks, token counters, technical metadata — signals "this is technical/AI."

iOS dynamic type must be supported. Font sizes scale with user preference. The layout must not break at accessibility sizes.

## Layout

**Three-tab navigation** (standard iOS tab bar):
1. Chats — main chat interface
2. Models — model management (download, delete, select)
3. Settings — app configuration

**Chat screen layout (top to bottom):**
- Navigation bar: model name + "Local" badge + settings gear
- Chat messages area (scrollable)
- Vision preview strip (when image attached, horizontal scroll)
- Input bar: text field + camera button + send button
- Safe area bottom padding

**Message spacing:**
- Between message groups: 16px
- Between messages in same group: 4px
- Bubble max width: 80% (user), 85% (assistant)
- Thinking block: 8px below assistant message

## Elevation & Depth

Minimal shadows — iOS convention. Use system materials where possible:
- Input bar: .systemMaterial background (frosted glass effect)
- Navigation bar: .systemMaterial with thin separator
- Modal sheets: .systemMaterial with medium elevation
- Cards in settings/model views: no shadow, subtle 1px border (#E5E5EA)

## Shapes

- Rounded corners follow iOS conventions closely
- Bubbles: 20px (matches iMessage style)
- Cards: 12px (standard iOS card radius)
- Buttons: varies — pill for send, 8px for secondary
- Toggle switches: native UISwitch

## Components

**Chat Input Bar:**
Frosted glass material background. Text field grows to 4 lines max, then scrolls. Camera button (left) triggers image picker. Send button (right) shows blue circle, greyed when empty. Voice input via system dictation button.

**Message Bubbles:**
User messages: right-aligned, blue background. Assistant messages: left-aligned, light gray background. Both use 20px border radius with tail (matching Messages). Timestamp appears below assistant messages in caption style.

**Thinking Block:**
Collapsible section below assistant response. Dark background (#1C1C1E) with orange thinking icon and "Thinking..." or "Thought for X seconds". Expands to show reasoning chain in monospace gray text. Default: collapsed.

**Tool Call Card:**
Green-bordered card showing tool name, icon, and status (calling/completed/error). Shows input params in mono, result summary below. Collapsible by default.

**Vision Preview:**
When user attaches an image: horizontal strip above input bar with thumbnail + remove button. Purple camera icon indicates vision mode is active. In the message bubble, image appears full-width with caption.

**Model Selector:**
Tap the model name in nav bar to open a bottom sheet with available models. Shows: model name, parameter count, disk size, and checkmark for active. "Download more" button opens Models tab.

**"Local" Badge:**
Small green pill badge next to model name: "Local" with a lock icon. Reinforces privacy. Always visible in chat nav bar.

**Token Counter:**
Small SF Mono text below input bar showing "X/Y tokens" or memory usage. Dismissable in settings.

## Do's and Don'ts

- **Do** follow Apple HIG strictly — native iOS feel is paramount
- **Do** support dynamic type and accessibility (VoiceOver, large text)
- **Do** show model loading progress with clear time estimates
- **Do** handle memory pressure gracefully (warn before iOS kills the app)
- **Do** support both dark and light mode
- **Do** use haptics for send, tool completion, and errors
- **Don't** use custom fonts or non-native UI elements
- **Don't** add cloud features or account/sign-in flows — this is local-only
- **Don't** show raw JSON or technical errors to users — wrap in friendly messages
- **Don't** block the UI during model loading — show progress and allow cancellation
- **Don't** nest component variants — `send-button-disabled` is a sibling, not a child
- **Don't** use shadows for elevation on iOS — use system materials and borders instead
