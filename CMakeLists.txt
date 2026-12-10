cmake_minimum_required(VERSION 3.21)

project(Dnevvnick VERSION 0.1.0 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(Dnevvnick
    src/main.cpp
)

qt_add_qml_module(Dnevvnick
    URI Dnevvnick
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/GlassCard.qml
        qml/BottomNav.qml
        qml/IntroScreen.qml
)

target_link_libraries(Dnevvnick PRIVATE Qt6::Quick)

set_target_properties(Dnevvnick PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)
