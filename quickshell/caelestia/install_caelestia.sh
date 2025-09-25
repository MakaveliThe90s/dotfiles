#!/bin/bash
set -e

echo "🚀 Caelestia Shell Kurulumuna Başlıyoruz…"

# 1️⃣ Sistem güncelleme ve temel bağımlılıklar
sudo apt update && sudo apt upgrade -y
sudo apt install -y git cmake ninja-build build-essential \
    qt6-base-dev qt6-declarative-dev \
    network-manager lm-sensors brightnessctl ddcutil \
    libfftw3-dev libiniparser-dev libqalculate-dev \
    libaubio-dev libpipewire-0.3-dev pkg-config

# 2️⃣ libcava GitHub’dan klonla ve derle
mkdir -p ~/.local/src
cd ~/.local/src
if [ ! -d libcava ]; then
    git clone https://github.com/LukashonakV/cava.git
fi
cd libcava
./autogen.sh
./configure --prefix=$HOME/.local --enable-pkgconfig
make -j$(nproc)
make install

# 3️⃣ PKG_CONFIG_PATH’i ayarla
export PKG_CONFIG_PATH=$HOME/.local/lib/pkgconfig:$PKG_CONFIG_PATH
echo 'export PKG_CONFIG_PATH=$HOME/.local/lib/pkgconfig:$PKG_CONFIG_PATH' >> ~/.zshrc

# 4️⃣ Caelestia Shell’i klonla ve derle
mkdir -p ~/.config/quickshell
cd ~/.config/quickshell
if [ ! -d caelestia ]; then
    git clone https://github.com/caelestia-dots/shell.git caelestia
fi
cd caelestia

# ⚠️ Cava plugin’i optional; build hatası varsa atla
sed -i 's/pkg_check_modules(Cava IMPORTED_TARGET cava REQUIRED)/#pkg_check_modules(Cava IMPORTED_TARGET cava REQUIRED)/g' plugin/src/Caelestia/CMakeLists.txt
sed -i 's/target_link_libraries(caelestia-services PkgConfig::Cava)/#target_link_libraries(caelestia-services PkgConfig::Cava)/g' plugin/src/Caelestia/CMakeLists.txt

# 5️⃣ Build ve install
rm -rf build
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$HOME/.local
cmake --build build -j$(nproc)
cmake --install build --prefix $HOME/.local

echo "✅ Kurulum tamamlandı! Çalıştırmak için:"
echo "$HOME/.local/bin/caelestia shell -d"
