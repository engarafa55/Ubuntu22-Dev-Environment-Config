#!/bin/bash

# ==============================================================================
# Ultimate Ubuntu 22.04 Setup Script (Robotics & Developer Edition)
# ==============================================================================

echo "🚀 Starting the ultimate Ubuntu setup..."

# ------------------------------------------------------------------------------
# 1. System Updates & Essential Packages
# ------------------------------------------------------------------------------
echo "🔄 Updating system and installing base tools..."
sudo add-apt-repository ppa:danielrichter2007/grub-customizer -y
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl zsh flatpak gnome-software gnome-software-plugin-flatpak \
    ubuntu-restricted-extras libfuse2 neofetch htop \
    chrome-gnome-shell gnome-shell-extension-prefs gnome-tweaks gnome-shell-extension-manager \
    lightdm slick-greeter lightdm-settings numlockx grub-customizer

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# ------------------------------------------------------------------------------
# 2.Install Google Chrome (Official & Auto-updating)
# ------------------------------------------------------------------------------
echo "🌐 Installing Google Chrome..."
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install ./google-chrome-stable_current_amd64.deb -y
rm google-chrome-stable_current_amd64.deb

# ------------------------------------------------------------------------------
# 3. ZSH, Oh My Zsh & Powerlevel10k (THE CORE SETUP)
# ------------------------------------------------------------------------------
echo "💻 Setting up ZSH as default shell..."
sudo chsh -s $(which zsh) $USER

echo "🚀 Installing Oh My Zsh..."
RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

echo "🔌 Cloning ZSH Plugins and P10K Theme..."
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

echo "🖋️ Downloading and Applying MesloLGS NF Fonts..."
mkdir -p ~/.local/share/fonts
curl -Lo ~/.local/share/fonts/"MesloLGS NF Regular.ttf" https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Regular.ttf
curl -Lo ~/.local/share/fonts/"MesloLGS NF Bold.ttf" https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Bold.ttf
curl -Lo ~/.local/share/fonts/"MesloLGS NF Italic.ttf" https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Italic.ttf
curl -Lo ~/.local/share/fonts/"MesloLGS NF Bold Italic.ttf" https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Bold%20Italic.ttf
fc-cache -f -v

PROFILE=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d \')
dconf write /org/gnome/terminal/legacy/profiles:/:${PROFILE}/use-system-font "false"
dconf write /org/gnome/terminal/legacy/profiles:/:${PROFILE}/font "'MesloLGS NF Bold 12'"

# ------------------------------------------------------------------------------
# 4. Modern LS (lsd) & Vivid Colors
# ------------------------------------------------------------------------------
echo "🌈 Installing LSDeluxe and Vivid colors..."
wget https://github.com/lsd-rs/lsd/releases/download/v1.1.5/lsd_1.1.5_amd64.deb
sudo apt install ./lsd_1.1.5_amd64.deb -y
rm lsd_1.1.5_amd64.deb

wget https://github.com/sharkdp/vivid/releases/download/v0.9.0/vivid_0.9.0_amd64.deb
sudo apt install ./vivid_0.9.0_amd64.deb -y
rm vivid_0.9.0_amd64.deb

# ------------------------------------------------------------------------------
# 5. Configuring .zshrc
# ------------------------------------------------------------------------------
echo "⚙️ Configuring .zshrc..."
sed -i 's/plugins=(git)/plugins=(git zsh-autosuggestions zsh-syntax-highlighting sudo web-search)/g' ~/.zshrc
sed -i 's|^ZSH_THEME=.*|ZSH_THEME="powerlevel10k/powerlevel10k"|' ~/.zshrc

cat <<EOF >> ~/.zshrc
export LS_COLORS="\$(vivid generate snazzy)"

# Custom Aliases
alias s='source ~/.zshrc'
alias c='clear'
alias ..='cd ..'
alias ...='cd ../..'
alias ls='lsd'
alias ll='lsd -l'
alias la='lsd -a'
alias lla='lsd -la'
alias tree='lsd --tree'

# System Updates
alias update='sudo apt update && sudo apt upgrade -y'
alias clean='sudo apt autoremove -y && sudo apt autoclean'

# Git Shortcuts
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'

# General Dev Aliases
alias sros='source /opt/ros/humble/setup.zsh'
alias sdev='source install/setup.zsh'
alias cb='colcon build --symlink-install'
alias cbp='colcon build --packages-select'
EOF

# ------------------------------------------------------------------------------
# 6. Battery Healthy Charging (80% Limit)
# ------------------------------------------------------------------------------
echo "🔋 Configuring Battery Charge Threshold (80%)..."
if [ -d "/sys/class/power_supply/BAT0" ]; then
    echo -e "\n# Battery Charge Threshold for BAT0\n@reboot root echo 80 > /sys/class/power_supply/BAT0/charge_control_end_threshold" | sudo tee -a /etc/crontab
    echo "✅ BAT0 detected and configured."
elif [ -d "/sys/class/power_supply/BAT1" ]; then
    echo -e "\n# Battery Charge Threshold for BAT1\n@reboot root echo 80 > /sys/class/power_supply/BAT1/charge_control_end_threshold" | sudo tee -a /etc/crontab
    echo "✅ BAT1 detected and configured."
else
    echo "⚠️ No BAT0 or BAT1 found. Skipping battery threshold setup."
fi

# ------------------------------------------------------------------------------
# 7. Cleaning & Passwordless Sudo
# ------------------------------------------------------------------------------
echo "🔓 Configuring Passwordless Sudo & Purging Snaps..."
sudo snap remove --purge firefox
sudo apt remove --purge firefox gdm3 -y
sudo apt autoremove -y

echo "$USER ALL=(ALL:ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/$USER
sudo bash -c 'cat <<EOF > /etc/polkit-1/localauthority/50-local.d/10-nopasswd.pkla
[No password prompt]
Identity=unix-group:sudo
Action=*
ResultActive=yes
EOF'

# ------------------------------------------------------------------------------
# 8. UI, GRUB & Themes
# ------------------------------------------------------------------------------
echo "🎨 Applying UI styles & GRUB configurations..."

# macOS Buttons (Right-aligned)
mkdir -p ~/.config/gtk-3.0
cat <<EOF > ~/.config/gtk-3.0/gtk.css
button.titlebutton { border-radius: 50%; min-height: 14px; min-width: 14px; padding: 0; margin: 0 4px; border: none; color: transparent; }
button.titlebutton.close { background-color: #CC3333; }
button.titlebutton.minimize { background-color: #D68A00; }
button.titlebutton.maximize { background-color: #1E9E26; }
button.titlebutton.close:hover { background-color: #A32929; color: rgba(0, 0, 0, 0.7); }
button.titlebutton.minimize:hover { background-color: #AB6E00; color: rgba(0, 0, 0, 0.7); }
button.titlebutton.maximize:hover { background-color: #167A1D; color: rgba(0, 0, 0, 0.7); }
headerbar button:not(.titlebutton) { background: transparent; border: none; box-shadow: none; }
headerbar button:not(.titlebutton):hover { background: rgba(255, 255, 255, 0.1); border-radius: 6px; }
EOF

# Window controls on the right, Dash to Dock minimize click
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close'
gsettings set org.gnome.shell.extensions.dash-to-dock click-action 'minimize'

# Keyboard shortcuts & Templates
touch ~/Templates/new
gsettings set org.gnome.desktop.wm.keybindings switch-input-source "['<Shift>Alt_L']"
gsettings set org.gnome.desktop.wm.keybindings switch-input-source-backward "['<Alt>Shift_L']"

# Installing Orchis Theme
echo "🖌️ Downloading and Installing Orchis Theme..."
git clone https://github.com/vinceliuice/Orchis-theme.git
cd Orchis-theme
./install.sh -t all
cd ..
rm -rf Orchis-theme # التنضيف بعد التسطيب

# GRUB Customization
sudo sed -i 's/GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"/GRUB_CMDLINE_LINUX_DEFAULT=""/g' /etc/default/grub
git clone https://github.com/ChrisTitusTech/Top-5-Bootloader-Themes
cd Top-5-Bootloader-Themes && sudo ./install.sh && cd ..

# ------------------------------------------------------------------------------
# 9. FINISH & DISPLAY LOGO
# ------------------------------------------------------------------------------
clear
echo -e "\e[1;32m"
echo "  _   _ ____  _   _ _   _ _____ _   _   __        _____  ____  _  ______ _____  _  _____ ___ ___  _   _ "
echo " | | | | __ )| | | | \ | |_   _| | | |  \ \      / / _ \|  _ \| |/ / ___|_   _|/ \|_   _|_ _/ _ \| \ | |"
echo " | | | |  _ \| | | |  \| | | | | | | |   \ \ /\ / / | | | |_) | ' /\___ \ | | / _ \ | |  | | | | |  \| |"
echo " | |_| | |_) | |_| | |\  | | | | |_| |    \ V  V /| |_| |  _ <| . \ ___) || |/ ___ \| |  | | |_| | |\  |"
echo "  \___/|____/ \___/|_| \_| |_|  \___/      \_/\_/  \___/|_| \_\_|\_\____/ |_/_/   \_\_| |___\___/|_| \_|"
echo -e "\e[0m"
echo -e "\e[1;34m✅ Setup Complete! Entering ZSH... Follow the P10k Wizard.\e[0m"

exec zsh
