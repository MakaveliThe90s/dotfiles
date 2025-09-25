#!/bin/bash
set -e

echo "🚀 Caelestia Shell kurulumu başlıyor…"

# 1️⃣ Sistem güncelleme ve bağımlılıklar
sudo apt update && sudo apt upgrade -y
sudo apt install -y git cmake ninja-build build-essential \
    qt6-base-dev qt6-declarative-dev \
    network-manager lm-sensors brightnessctl ddcutil \
    libfftw3-dev libiniparser-dev libqalculate-dev \
    libaubio-dev libpipewire-0.3-dev pkg-config

# 2️⃣ Local dizinler
mkdir -p ~/.config/quickshell/caelestia
cd ~/.config/quickshell

# 3️⃣ Repo klonla
if [ ! -d caelestia ]; then
    git clone https://github.com/caelestia-dots/shell.git caelestia
fi
cd caelestia

# 4️⃣ Cava plugin’i devre dışı bırak
CMAKE_FILE="plugin/src/Caelestia/CMakeLists.txt"
if grep -q "PkgConfig::Cava" "$CMAKE_FILE"; then
    sed -i 's/pkg_check_modules(Cava IMPORTED_TARGET cava REQUIRED)/#pkg_check_modules(Cava IMPORTED_TARGET cava REQUIRED)/g' "$CMAKE_FILE"
    sed -i 's/target_link_libraries(caelestia-services PkgConfig::Cava)/#target_link_libraries(caelestia-services PkgConfig::Cava)/g' "$CMAKE_FILE"
fi

# 5️⃣ Build ve install
rm -rf build
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$HOME/.local -DINSTALL_QSCONFDIR=$HOME/.config/quickshell/caelestia
cmake --build build -j$(nproc)
cmake --install build --prefix $HOME/.local

echo "✅ Kurulum tamamlandı!"
echo "Terminalden çalıştırmak için:"
echo "$HOME/.local/bin/caelestia shell -d"
