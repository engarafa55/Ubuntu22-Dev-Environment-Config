<div align="center">

# 🚀 Ultimate Ubuntu 22.04 Workstation — Developer Edition

**Fully Automated Setup Script**

![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04-E95420?style=for-the-badge\&logo=ubuntu\&logoColor=white) ![Bash](https://img.shields.io/badge/Script-Bash-4EAA25?style=for-the-badge\&logo=gnu-bash\&logoColor=white) ![ZSH](https://img.shields.io/badge/Shell-ZSH-171515?style=for-the-badge\&logo=terminal\&logoColor=white)

A clean, fast, fully automated configuration script for **Ubuntu 22.04**, turning a fresh install into a beautiful, optimized, productive environment for developers.

</div>

---

## 1. ✨ Key Features

### 💻 Terminal Upgrade (ZSH, P10K, Meslo Fonts)

Your terminal becomes **fast, modern, and beautiful**:

* ZSH as default
* Oh-My-Zsh
* Powerlevel10k
* Autosuggestions
* Syntax highlighting
* MesloLGS NF fonts applied automatically

📸 **Preview:**
<br>
<img src="./assets/terminal.png" width="80%" style="border-radius:10px;" />
<br>
---

### 1.1. 📁 Modern File Listing (`lsd` + vivid colors)

Replaces the standard `ls` with LSDeluxe and a Snazzy vivid color theme for an icon-rich directory view.

📸 **Preview:**
<br>
<img src="./assets/lsd.png" width="80%" style="border-radius:10px;" />
<br>
---

### 1.2. 🖥️ UI Enhancements (LightDM, macOS-style buttons, GRUB themes)

* **LightDM + Slick Greeter** replaces GDM for a faster, cleaner login screen.
* **Window buttons** with macOS-style colored controls.
* **GRUB theme enhancement** for a modern boot experience.

📸 **Preview:**
<br>
<img src="./assets/grub.png" width="80%" style="border-radius:10px;" />
<br>
---

### 1.3. 🔧 Developer Tools & System Optimization

* **Flatpak + Flathub** fully integrated.
* **Snap Firefox removed** completely for better performance.
* **Passwordless Sudo** configured for a seamless coding workflow.
* **🔋 Healthy Charging:** Automated 80% battery threshold configuration (BAT0/BAT1) to extend battery lifespan.
---

## 2. 🧩 Installation & Setup Guide

### 2.1. 🧰 Pre-Installation (Prerequisites)
On a completely fresh Ubuntu 22.04 installation, `git` might not be installed by default. You must install it first to clone this repository. Open your terminal and run:

```bash
sudo apt update && sudo apt install git -y
```

### 2.2. 🚀 Run the Automated Setup

* Run the following command in your terminal to completely set up your environment in one go:

```bash
rm -rf Ubuntu22-Dev-Environment-Config \
&& git clone https://github.com/engarafa55/Ubuntu22-Dev-Environment-Config.git \
&& cd Ubuntu22-Dev-Environment-Config \
&& chmod +x setup.sh \
&& ./setup.sh
```

---

### 2.3. ⚙️ Post-Installation Manual Tweaks


After the script finishes and your system reboots, you can easily customize your setup further using the newly installed GUI tools:

* **Terminal Prompt Wizard:** Upon entering the ZSH shell for the first time, the `p10k configure` wizard will automatically start. Answer the prompts to shape your terminal look.

* **Login Screen Customization:** Open the **Login Window** app from your application menu. Here, you can easily change the login background image, adjust the user box position, and activate the **NumLock** switch to be on by default.

* **Boot Menu (GRUB) Management:** Open the **Grub Customizer** app to manage your boot options. You can change the default OS, adjust the waiting time (timeout), and reorder the menu entries. *(Note: Be careful not to break the custom theme structure while editing).*
---

### 2.4. 🎨 Advanced Theming & GNOME Tweaks

Full support and pre-installation of **GNOME Tweaks**. Your system is completely prepped for custom themes, custom icons, and cursor modifications.

* macOS-style window controls (Close, Minimize, Maximize).
* LightDM + Slick Greeter replaces GDM3 for a faster, cleaner login experience.

📸 **Preview:**
<br>
<img src="./assets/gnome-tweaks.png" width="80%" style="border-radius:10px;" />
---

### 2.5. 🧩 GNOME Extensions Ready

The setup includes **Extension Manager**, empowering you to easily install and manage essential productivity extensions right out of the box, such as:

* Dash to Dock & Blur my Shell
* Caffeine & Clipboard History
* Just Perfection

📸 **Preview:**
<br>
<img src="./assets/extensions.png" width="80%" style="border-radius:10px;" />
---

## 3. 📚 Resources & References

This setup was inspired by and built using some of the best tutorials and tools available. Feel free to check out these videos for a deeper dive into customizing each component:

* 🥷 **[Bootloader Themes | Install & Configuration](https://www.youtube.com/watch?v=BAyzHP1Cqb0&t=465s)** - Customizing and installing modern GRUB bootloader themes.
* 🎨 **[Customizing GNOME Desktop | Gnome Customization Guide](https://www.youtube.com/watch?v=viffvWtMTdo)** - A comprehensive guide to theming and tweaking the GNOME desktop interface.
* 🔋 **[Enable Asus Battery Health Charging in Linux](https://www.youtube.com/watch?v=BacV_hvaXfU)** - Setting up the 80% charging threshold to extend laptop battery lifespan.
* 🧩 **[GNOME Extensions | Essential Add-ons](https://www.youtube.com/watch?v=jfQKuTqq6vE&t=801s)** - An overview of the most useful GNOME extensions for a better productivity workflow.
* 🌈 **[Terminal | Modern 'ls' Command & Customization](https://www.youtube.com/watch?v=m_QY91xo9F8)** - Customizing the terminal and using modern file listing tools like `lsd` and `vivid`.
* 🛠️ **[Ubuntu 22.04 | Top Things to Do After Install](https://www.youtube.com/watch?v=7eljgBxLWug&t=1282s)** - Essential system configurations and tweaks after a fresh Ubuntu installation.
---

## 4. 💡 Extra Tips: ROS 2 Humble Autocomplete Fix (ZSH)

If you're using **ROS 2 Humble** with **ZSH**, you might notice that TAB autocomplete for `ros2` and `colcon` doesn’t work out of the box. Here’s a clean and reliable fix 👇
---

### 🧩 Step 1: Install Required Dependency

Make sure `argcomplete` is installed system-wide:

```bash
sudo apt update && sudo apt install python3-argcomplete -y
```

---

### ⚙️ Step 2: Configure `~/.zshrc`

Open your `~/.zshrc`, **remove any existing ROS 2 sourcing lines**, then add this block **at the very bottom**:

```bash
# ==========================================
# 🚀 ROS 2 & Colcon Environment + Autocomplete
# ==========================================

# 1) Enable ZSH completion system
autoload -Uz compinit && compinit -u
autoload -U bashcompinit && bashcompinit

# 2) Source ROS 2
source /opt/ros/humble/setup.zsh
# 👉 Optional: your workspace
# source ~/ros2_ws/install/setup.zsh

# 3) Enable colcon autocomplete
if [ -f /usr/share/colcon_argcomplete/hook/colcon-argcomplete.zsh ]; then
    source /usr/share/colcon_argcomplete/hook/colcon-argcomplete.zsh
fi

# 4) Enable Python argcomplete for ROS 2 tools
if command -v register-python-argcomplete3 > /dev/null; then
    eval "$(register-python-argcomplete3 ros2)"
    eval "$(register-python-argcomplete3 colcon)"
elif command -v register-python-argcomplete > /dev/null; then
    eval "$(register-python-argcomplete ros2)"
    eval "$(register-python-argcomplete colcon)"
fi

# 5) Ensure local bin is in PATH
export PATH="$HOME/.local/bin:$PATH"
```

---

### 🔄 Step 3: Refresh ZSH Cache

Apply changes immediately:

```bash
rm -f ~/.zcompdump*
exec zsh
```

---

### ✅ Result

✨ Autocomplete is now fully working:

```bash
ros2 <TAB>
colcon <TAB>
```

---

### 📝 Notes

* ⚠️ Always place this block **at the end** of `.zshrc`
* 🔁 If autocomplete breaks again, just repeat Step 3
* 🧠 Works for both system ROS and local workspaces
---

## 4. 👨‍💻 Author

**Abdelrahman Arafa**
📧 [engarafa55@gmail.com](mailto:engarafa55@gmail.com)
---

## 5. ⭐ Contribute

Pull requests & issues are welcome.
---
