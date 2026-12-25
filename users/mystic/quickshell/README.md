# Learning Quickshell

In an Umbriel (or niri) session:

    qs -c learn

Leave that terminal open: it shows errors. Edit the files in `learn/` and save;
the bar reloads. No `nh os switch` is needed for QML changes.

## Things to try, in order

1. Change the bar's `color` and `implicitHeight`.
2. Make a right click reset the counter (`acceptedButtons`, `mouse.button`).
3. Move the clock `Text` into its own `ClockWidget.qml`.
4. Turn the counter into a `Rectangle` button that changes colour on hover.
5. Show the battery level (`Quickshell.Services.UPower`).
6. Run a command and show its output (`Process` + `StdioCollector`, `Quickshell.Io`).

## Docs

- Introduction: https://quickshell.org/docs/v0.3.0/guide/introduction/
- All types: https://quickshell.org/docs/

Examples written for Hyprland or Sway use `Quickshell.Hyprland` / `Quickshell.I3`,
which do not work on Umbriel.

## Another config

Add `<name>/shell.qml` next to `learn/` and run `qs -c <name>`.
For completion there too, create an empty `<name>/.qmlls.ini`.
