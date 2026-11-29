cmake_minimum_required(VERSION 3.20)
project(xImage VERSION 1.0.0 LANGUAGES C)

set(CMAKE_C_STANDARD 17)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

set(CORE_SOURCES
    src/settings.c
    src/theme.c
    src/img_core.c
    src/img_edit.c
    src/metadata.c
    src/batch.c
    src/slideshow_catalog.c
    src/tools_hw.c
    src/updater.c
)

set(UI_SOURCES
    src/ui_canvas.c
    src/ui_histogram.c
    src/ui_fullscreen.c
    src/ui_dialogs.c
    src/main.c
    src/ximage.rc
)

set(WIN_LIBS
    user32
    gdi32
    comctl32
    comdlg32
    shell32
    ole32
    oleaut32
    uuid
    windowscodecs
    dwmapi
    winhttp
    winmm
    msimg32
    shlwapi
    advapi32
    uxtheme
)

add_executable(xImage WIN32 ${CORE_SOURCES} ${UI_SOURCES})
target_include_directories(xImage PRIVATE src)
target_compile_definitions(xImage PRIVATE UNICODE _UNICODE WIN32_LEAN_AND_MEAN NOMINMAX _CRT_SECURE_NO_WARNINGS COBJMACROS CINTERFACE)
target_link_libraries(xImage PRIVATE ${WIN_LIBS})

if(MSVC)
    target_compile_options(xImage PRIVATE /TC /W3 /O2 /utf-8)
    target_link_options(xImage PRIVATE /MANIFEST:NO)
endif()

add_executable(ximage_tests ${CORE_SOURCES} tests/ximage_tests.c)
target_include_directories(ximage_tests PRIVATE src)
target_compile_definitions(ximage_tests PRIVATE UNICODE _UNICODE WIN32_LEAN_AND_MEAN NOMINMAX _CRT_SECURE_NO_WARNINGS COBJMACROS CINTERFACE)
target_link_libraries(ximage_tests PRIVATE ${WIN_LIBS})

if(MSVC)
    target_compile_options(ximage_tests PRIVATE /TC /W3 /O2 /utf-8)
endif()

enable_testing()
add_test(NAME xImageCoreTests COMMAND ximage_tests)
