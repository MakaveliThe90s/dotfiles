cmake_minimum_required(VERSION 3.16)

project(Caelestia LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Qt6
find_package(Qt6 REQUIRED COMPONENTS Core Qml Quick)

# Paketleri bul
find_package(PkgConfig REQUIRED)

# Cava opsiyonel olarak ekle
pkg_check_modules(CAVA cava QUIET)  # <- Burada OPTIONAL yerine QUIET

# Include ve link dizinleri
include_directories(${CAVA_INCLUDE_DIRS})
link_directories(${CAVA_LIBRARY_DIRS})

# QML Modülleri
qt6_add_qml_module(Caelestia
    URI Caelestia
    VERSION 1.3
    QML_FILES
        main.qml
        # Diğer QML dosyalarını buraya ekle
)

qt6_add_qml_module(Caelestia.Internal
    URI Caelestia.Internal
    VERSION 1.3
    QML_FILES
        # Dosyalar
)

qt6_add_qml_module(Caelestia.Models
    URI Caelestia.Models
    VERSION 1.3
    QML_FILES
        # Dosyalar
)

qt6_add_qml_module(Caelestia.Services
    URI Caelestia.Services
    VERSION 1.3
    QML_FILES
        # Dosyalar
)

# Servisleri linkle
target_link_libraries(Caelestia.Services
    Qt6::Core
    Qt6::Qml
    Qt6::Quick
    ${CAVA_LIBRARIES}   # <- Cava kütüphanesi
)

# Include dizinlerini ekle
target_include_directories(Caelestia.Services PRIVATE ${CAVA_INCLUDE_DIRS})

# Eğer Cava bulunamazsa uyarı ver, ama derlemeyi bozma
if(NOT CAVA_FOUND)
    message(WARNING "Cava library not found. Audio visualization will be disabled.")
endif()
