# Dnevnik++

An independent, lightweight C++ client for Dnevnik.ru.

The first development target is Android. The application is built with **C++**, **Qt 6**, **Qt Quick / QML**, and **CMake**. The core is intended to remain portable so Linux and Windows clients can follow without rewriting application logic.

> The current screen uses demonstration data only. It does not connect to Dnevnik.ru and does not request or store account credentials.

## Project status

**0.1.0 — Android foundation**

- [x] Initial Qt Quick application
- [x] Dashboard layout prototype
- [ ] Dnevnik.ru access/API research
- [ ] Authentication through an authorized flow
- [ ] Real timetable data
- [ ] Grades
- [ ] Homework
- [ ] Linux and Windows builds

## Build

Requirements:

- Qt 6.5 or newer
- Qt Quick
- CMake 3.21 or newer
- A C++20-capable compiler

Open the project directory in Qt Creator, configure a Qt kit, then build and run.

For Android, install an Android Qt kit in Qt Maintenance Tool and configure the matching Android SDK, NDK, and JDK in Qt Creator.

## Principles

- Lightweight interface
- No unnecessary tracking or analytics
- Keep credentials out of logs and source code
- Use documented or otherwise authorized access methods
- Shared C++ application logic across platforms

## License

See [LICENSE](LICENSE).
