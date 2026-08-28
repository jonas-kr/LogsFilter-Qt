# LogsFilter

LogsFilter is a small desktop log-analysis application built with **Qt 6**, **Qt Quick/QML**, **C++17**, and **CMake**. It lets you select a local log file, choose a log level, and display only the matching log messages in a read-only output panel.

The application presents itself as **Logscope**, an offline workspace for quickly inspecting local log files.

![Logscope home screen](home.png)

## Features

- Open `.log` and `.txt` files through a file picker.
- Open a file with `Ctrl+O`.
- Drag and drop a log file into the workspace.
- Filter entries by `INFO`, `ERROR`, or `WARNING`.
- Display filtered messages in a scrollable, read-only text area.
- Process files locally without a network connection.

## Requirements

- Qt 6.10 or later
- CMake 3.16 or later
- A C++17-compatible compiler
- Qt components:
  - Qt Quick
  - Qt QML
  - Qt Quick Controls
  - Qt Quick Dialogs

## Project Structure

```text
.
├── Core/
│   ├── LogsFilter.cpp       # File loading and filtering implementation
│   ├── LogsFilter.h         # QObject/QML-facing filter API
│   └── CMakeLists.txt
├── Ui/
│   ├── Main.qml             # Application window and user interface
│   ├── assets.qrc           # UI resources
│   └── CMakeLists.txt
├── main.cpp                 # Qt application entry point
├── logs.txt                 # Example log file
├── CMakeLists.txt           # Root build configuration
└── README.md
```

## Build

Configure and build from the project root:

```bash
cmake -S . -B build
cmake --build build --config Release
```

To use a specific Qt installation, provide its CMake package location when configuring:

```bash
cmake -S . -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.10.x/<kit>
cmake --build build --config Release
```

On Windows with a Qt MinGW kit, the generated executable is typically located at:

```text
build/Release/app.exe
```

The exact output path depends on the selected CMake generator and compiler.

## Run

After building, launch the generated `app` executable. Select `logs.txt` from the project directory, choose a level, and click **FILTER LOGS**.

For example, selecting `ERROR` with the included sample file displays messages such as:

```text
Failed to retrieve GPU temperature.
Network interface disconnected.
Unable to access system sensor data.
```

## Log Format

Each entry is expected to start with one of the supported levels, followed by a colon and a space:

```text
INFO: Application started successfully.
WARNING: CPU usage is above 80%.
ERROR: Failed to retrieve GPU temperature.
```

The filter matches lines whose prefix starts with the selected level and removes the level prefix before displaying the result. Lines using a different format may not be recognized.

## Architecture

- `main.cpp` creates the `QGuiApplication` and loads the `Ui.Main` QML module.
- `Ui/Main.qml` defines the desktop interface, file selection, drag-and-drop behavior, and filter controls.
- `Core/LogsFilter` is a QML-registered `QObject` singleton that exposes the selected file, file name, and filtered output to QML.
- CMake builds the application and the `Core` and `Ui` Qt QML modules.

## License

No license has been specified for this project yet.
