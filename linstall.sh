cat <<'EOF'
 _      _           _        _ _
| |    (_)         | |      | | |
| |     _ _ __  ___| |_ __ _| | |
| |    | | '_ \/ __| __/ _` | | |
| |____| | | | \__ \ || (_| | | |
|______|_|_| |_|___/\__\__,_|_|_|
EOF

read -r -p "Install the recommended packages? (Y/N): " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    sudo apt update
    sudo add-apt-repository ppa:lutris-team/lutris
    sudo apt update
    sudo apt upgrade
    sudo apt install -y pip python3 snapd steam lutris gimp inkscape nodejs npm
    sudo apt-get cmake
    echo "Packages installed. Enjoy!"
else
    echo "Skipped package installation."
fi
