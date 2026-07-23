qt_add_executable(modern-shell
    src/main.cpp
)

target_include_directories(modern-shell PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/src"
)

set_source_files_properties(qml/Theme.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
    QT_RESOURCE_ALIAS Theme.qml
)
set_source_files_properties(qml/Main.qml PROPERTIES QT_RESOURCE_ALIAS Main.qml)
set_source_files_properties(qml/components/ArchitectureCard.qml PROPERTIES
    QT_RESOURCE_ALIAS components/ArchitectureCard.qml
)
set_source_files_properties(qml/components/StatusPill.qml PROPERTIES
    QT_RESOURCE_ALIAS components/StatusPill.qml
)
set_source_files_properties(qml/components/ShellIcon.qml PROPERTIES
    QT_RESOURCE_ALIAS components/ShellIcon.qml
)
set_source_files_properties(qml/components/ShellButton.qml PROPERTIES
    QT_RESOURCE_ALIAS components/ShellButton.qml
)
set_source_files_properties(qml/components/DockItem.qml PROPERTIES
    QT_RESOURCE_ALIAS components/DockItem.qml
)
set_source_files_properties(qml/surfaces/PanelSurface.qml PROPERTIES
    QT_RESOURCE_ALIAS surfaces/PanelSurface.qml
)
set_source_files_properties(qml/surfaces/DockSurface.qml PROPERTIES
    QT_RESOURCE_ALIAS surfaces/DockSurface.qml
)
set_source_files_properties(qml/surfaces/LaboratorySurface.qml PROPERTIES
    QT_RESOURCE_ALIAS surfaces/LaboratorySurface.qml
)

qt_add_qml_module(modern-shell
    URI ModernLinux.Shell
    VERSION 1.0
    RESOURCE_PREFIX /qt/qml
    QML_FILES
        qml/Main.qml
        qml/Theme.qml
        qml/components/ArchitectureCard.qml
        qml/components/StatusPill.qml
        qml/components/ShellIcon.qml
        qml/components/ShellButton.qml
        qml/components/DockItem.qml
        qml/surfaces/PanelSurface.qml
        qml/surfaces/DockSurface.qml
        qml/surfaces/LaboratorySurface.qml
    SOURCES
        src/outputmodel.cpp
        src/outputmodel.h
        src/outputprovider.cpp
        src/outputprovider.h
        src/runtimecontext.cpp
        src/runtimecontext.h
)

target_compile_definitions(modern-shell PRIVATE
    MODERN_LINUX_VERSION="${PROJECT_VERSION}"
)

target_link_libraries(modern-shell PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    LayerShellQt::Interface
)

install(TARGETS modern-shell
    RUNTIME DESTINATION bin
)

if(BUILD_TESTING)
    qt_add_executable(modern-shell-outputmodel-test
        tests/outputmodeltest.cpp
        src/outputmodel.cpp
        src/outputmodel.h
        src/outputprovider.cpp
        src/outputprovider.h
    )
    target_include_directories(modern-shell-outputmodel-test PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}/src"
    )
    target_link_libraries(modern-shell-outputmodel-test PRIVATE
        Qt6::Core
        Qt6::Gui
        Qt6::Test
    )

    add_test(
        NAME modern-shell-outputmodel-unit
        COMMAND $<TARGET_FILE:modern-shell-outputmodel-test>
    )
    add_test(
        NAME modern-shell-laboratory-smoke
        COMMAND $<TARGET_FILE:modern-shell> --self-test
    )
    add_test(
        NAME modern-shell-panel-smoke
        COMMAND $<TARGET_FILE:modern-shell> --self-test --panel
    )
    add_test(
        NAME modern-shell-dock-smoke
        COMMAND $<TARGET_FILE:modern-shell> --self-test --dock
    )
    set_tests_properties(
        modern-shell-laboratory-smoke
        modern-shell-panel-smoke
        modern-shell-dock-smoke
        PROPERTIES
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QSG_RHI_BACKEND=software"
        TIMEOUT 20
    )
endif()
