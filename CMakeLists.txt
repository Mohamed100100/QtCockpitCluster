cmake_minimum_required(VERSION 3.16)

project(QtCockpitCluster VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2 QuickLayouts)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appCockpitCluster
    main.cpp
)

qt_add_qml_module(appCockpitCluster
    URI QtCockpitCluster
    VERSION 1.0
    QML_FILES
        Main.qml
        SystemCheckScreen.qml
        DriveScreen.qml
        GaugeArc.qml
        CarVisual.qml
        SeatVisual.qml
        RoadView.qml
    SOURCES
        clusterbackend.h
        clusterbackend.cpp
)

set_target_properties(appCockpitCluster PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appCockpitCluster
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
        Qt6::QuickLayouts
)

include(GNUInstallDirs)
install(TARGETS appCockpitCluster
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
