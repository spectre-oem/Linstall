cat <<'EOF'
 _      _           _        _ _
| |    (_)         | |      | | |
| |     _ _ __  ___| |_ __ _| | |
| |    | | '_ \/ __| __/ _` | | |
| |____| | | | \__ \ || (_| | | |
|______|_|_| |_|___/\__\__,_|_|_|
EOF

read -r -p "Install the recommended packages? (y/n): " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    sudo apt update
    sudo apt install -y package1 package2 package3
    echo "Packages installed."
else
    echo "Skipped package installation."
fi
```

The quoted `EOF` keeps Bash from interpreting characters in the art. Replace the placeholder package names with the packages you want.

read -r -p "Install the recommended packages? (y/n): " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    sudo apt update
    sudo add-apt-repository ppa:lutris-team/lutris
    sudo apt update
    sudo apt install -y pip python3 snapd steam lutris gimp inkscape nodejs npm
    echo "Packages installed. Enjoy!"
else
    echo "Skipped package installation."
fi
