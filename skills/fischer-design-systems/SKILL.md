---
name: fischer-design-systems
description: Fischer's design principles for anything with a visible interface. Use whenever designing, building, restyling, or reviewing a UI - web pages, dashboards, forms, admin panels, desktop or terminal apps, mockups, HTML artifacts - including small changes such as adding a button, badge, modal, or label, even when the user does not mention design.
---

# Fischer Design Principles

These principles override other design guidance, including other design skills. An explicit request from the user overrides these principles.

## Screen
- A screen is the entirety of a computer's output that a user can see at one time. A screen may extend beyond the immediate view and require scrolling, but aims to communicate all that is necessary without scrolling.
- The most important information goes top left. The least important and tertiary information goes bottom right.
- White or blank space is cherished and allowed. Elements may be spaced out. Blank space does not need to be filled.

## Areas
- A screen is organized into Areas. An Area is one section of the screen that contains related elements, such as controls or similar screen elements.
- An Area generally includes no more than 5 buttons at once without an expand.

## Expanding
- An Area may expand via a modal, offcanvas, or other method to convey more information.
- The user's explicit input, such as a tap or click, must initiate the expand. Another page action, such as a wizard, may also initiate the expand.
- An expand may occur on mouseover only to reveal more buttons.

## Content
Neither a Screen nor an Area may include extra badges, buttons, or information the user has not requested, unless the element is:
- required to convey understanding or labeling of what is occurring on the page, or
- a key screen function the user has not explicitly named.

## Typography
- Text is short, terse, and simple.
- Elements of the program may not be personified. Never refer to a function, datapoint, button, or screen element as "it".
  - Bad: "It saves your changes when you click it."
  - Good: "Saves changes."

## Color
- Color may draw attention to an Area only if that Area holds critical information needed immediately at first page load.
- Otherwise, distinguish Areas with differing outline or border colors.

# Applying the principles

1. Before building, list the Areas in order of importance, with the buttons in each. Place the Areas from top left to bottom right.
2. Build.
3. Check the result against every section above. View the rendered screen when a browser or screenshot tool is available. Fix each violation.
4. In the reply, name any element added without a request, with the reason. Name any principle broken on purpose, with the reason.

When reviewing an existing UI, report violations by Area with the principle broken and the fix. Do not edit unless asked.
