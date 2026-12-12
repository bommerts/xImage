cmake_minimum_required(VERSION 3.20)
project(xImage VERSION 1.5.0 LANGUAGES C)

set(CMAKE_C_STANDARD 17)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

enable_testing()

if(WIN32)
    set(CORE_SOURCES
        src/settings.c
        src/thumb_cache.c
        src/theme.c
        src/psd_codec.c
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
        winsqlite3
        bcrypt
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

    add_test(NAME xImageCoreTests COMMAND ximage_tests)
elseif(APPLE)
    add_executable(xImage
        src/linux/ximage_linux_core.c
        src/macos/ximage_macos_main.c
    )
    target_include_directories(xImage PRIVATE src)
    target_compile_definitions(xImage PRIVATE _DARWIN_C_SOURCE)
    target_compile_options(xImage PRIVATE -Wall -Wextra -O2)
    target_link_libraries(xImage PRIVATE
        "-framework Cocoa"
        "-framework CoreGraphics"
        "-framework ImageIO"
        "-framework CoreFoundation"
        curl
        m
    )

    add_executable(ximage_macos_tests
        src/linux/ximage_linux_core.c
        tests/ximage_linux_tests.c
    )
    target_include_directories(ximage_macos_tests PRIVATE src)
    target_compile_definitions(ximage_macos_tests PRIVATE _DARWIN_C_SOURCE)
    target_compile_options(ximage_macos_tests PRIVATE -Wall -Wextra -O2)
    target_link_libraries(ximage_macos_tests PRIVATE m)

    add_test(NAME xImageMacOSCoreTests COMMAND ximage_macos_tests)
else()
    find_package(PkgConfig REQUIRED)
    find_package(Threads REQUIRED)
    pkg_check_modules(GTK3 REQUIRED gtk+-3.0)
    pkg_check_modules(CURL REQUIRED libcurl)

    add_executable(ximage
        src/psd_codec.c
        src/linux/ximage_linux_core.c
        src/linux/ximage_linux_main.c
    )
    target_include_directories(ximage PRIVATE src ${GTK3_INCLUDE_DIRS} ${CURL_INCLUDE_DIRS})
    target_compile_definitions(ximage PRIVATE _GNU_SOURCE)
    target_compile_options(ximage PRIVATE -Wall -O2 ${GTK3_CFLAGS_OTHER} ${CURL_CFLAGS_OTHER})
    target_link_directories(ximage PRIVATE ${GTK3_LIBRARY_DIRS} ${CURL_LIBRARY_DIRS})
    target_link_libraries(ximage PRIVATE ${GTK3_LIBRARIES} ${CURL_LIBRARIES} Threads::Threads m)

    add_executable(ximage_linux_tests
        src/linux/ximage_linux_core.c
        tests/ximage_linux_tests.c
    )
    target_include_directories(ximage_linux_tests PRIVATE src)
    target_compile_definitions(ximage_linux_tests PRIVATE _GNU_SOURCE)
    target_compile_options(ximage_linux_tests PRIVATE -Wall -O2)
    target_link_libraries(ximage_linux_tests PRIVATE m)

    add_test(NAME xImageLinuxCoreTests COMMAND ximage_linux_tests)

    install(TARGETS ximage RUNTIME DESTINATION bin)
endif()
