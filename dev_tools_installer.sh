#!/bin/bash

# =============================================================================
# Development Tools & Extensions Installer
# Covers: Software Development, Database, Ethical Hacking, Data Science, Electrical Programming
# DanHacker All in One VS Code extensions installer.././
# =============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')] $1${NC}"
}

error() {
    echo -e "${RED}[ERROR] $1${NC}"
}

warning() {
    echo -e "${YELLOW}[WARNING] $1${NC}"
}

info() {
    echo -e "${BLUE}[INFO] $1${NC}"
}

# Check if running as root
check_root() {
    if [[ $EUID -eq 0 ]]; then
        error "This script should not be run as root"
        exit 1
    fi
}

# Update system
update_system() {
    log "Updating system packages..."
    sudo apt update && sudo apt upgrade -y
}

# Install base development tools
install_base_tools() {
    log "Installing base development tools..."
    
    sudo apt install -y \
        curl \
        wget \
        git \
        vim \
        nano \
        htop \
        tree \
        unzip \
        build-essential \
        software-properties-common \
        apt-transport-https \
        ca-certificates \
        gnupg \
        lsb-release
}

# Install programming languages and runtimes
install_languages() {
    log "Installing programming languages..."
    
    # Python and pip
    sudo apt install -y python3 python3-pip python3-venv
    
    # Node.js and npm
    curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
    sudo apt install -y nodejs
    
    # Java
    sudo apt install -y openjdk-11-jdk
    
    # Go
    wget -q https://golang.org/dl/go1.21.0.linux-amd64.tar.gz
    sudo tar -C /usr/local -xzf go1.21.0.linux-amd64.tar.gz
    rm go1.21.0.linux-amd64.tar.gz
    echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
    
    # Rust
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    source ~/.cargo/env
    
    # C/C++ tools
    sudo apt install -y gcc g++ gdb cmake make
}

# Install VS Code and extensions
install_vscode() {
    log "Installing VS Code..."
    
    wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
    sudo install -o root -g root -m 644 packages.microsoft.gpg /etc/apt/trusted.gpg.d/
    sudo sh -c 'echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/trusted.gpg.d/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'
    rm -f packages.microsoft.gpg
    
    sudo apt update
    sudo apt install -y code
    
    log "Installing VS Code extensions..."
    
    # General Development
    code --install-extension ms-vscode.vscode-json
    code --install-extension ms-vscode-remote.remote-containers
    code --install-extension ms-vscode-remote.remote-ssh
    code --install-extension ms-vscode-remote.remote-wsl
    code --install-extension ms-vscode-remote.vscode-remote-extensionpack
    
    # Python & Data Science
    code --install-extension ms-python.python
    code --install-extension ms-python.vscode-pylance
    code --install-extension ms-python.black-formatter
    code --install-extension ms-toolsai.jupyter
    code --install-extension ms-toolsai.vscode-jupyter-cell-tags
    code --install-extension ms-toolsai.vscode-jupyter-slideshow
    code --install-extension ms-toolsai.jupyter-keymap
    code --install-extension ms-python.flake8
    code --install-extension ms-python.isort
    
    # Web Development
    code --install-extension ms-vscode.vscode-typescript-next
    code --install-extension bradlc.vscode-tailwindcss
    code --install-extension esbenp.prettier-vscode
    code --install-extension dbaeumer.vscode-eslint
    code --install-extension ms-vscode.vscode-html-css-support
    
    # Database
    code --install-extension ms-azuretools.vscode-cosmosdb
    code --install-extension ms-mssql.mssql
    code --install-extension ms-azuretools.vscode-docker
    code --install-extension mtxr.sqltools
    code --install-extension mtxr.sqltools-driver-pg
    code --install-extension mtxr.sqltools-driver-mysql
    
    # Git
    code --install-extension eamodio.gitlens
    code --install-extension github.vscode-pull-request-github
    code --install-extension github.copilot
    
    # Docker
    code --install-extension ms-vscode.vscode-docker
    
    # C/C++
    code --install-extension ms-vscode.cpptools
    code --install-extension ms-vscode.cpptools-extension-pack
    
    # Java
    code --install-extension redhat.java
    code --install-extension vscjava.vscode-java-pack
    
    # Go
    code --install-extension golang.go
    
    # Rust
    code --install-extension rust-lang.rust-analyzer
    
    # Markdown
    code --install-extension yzhang.markdown-all-in-one
    
    # YAML
    code --install-extension redhat.vscode-yaml
    
    # XML
    code --install-extension redhat.vscode-xml
    
    # JSON
    code --install-extension ms-vscode.vscode-json
}

# Install database tools
install_database_tools() {
    log "Installing database tools..."
    
    # PostgreSQL
    sudo apt install -y postgresql postgresql-contrib
    
    # MySQL
    sudo apt install -y mysql-server mysql-client
    
    # MongoDB
    wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -
    echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list
    sudo apt update
    sudo apt install -y mongodb-org
    
    # Redis
    sudo apt install -y redis-server
    
    # SQLite
    sudo apt install -y sqlite3 libsqlite3-dev
    
    # DBeaver (Database GUI)
    wget -O - https://dbeaver.io/debs/dbeaver.gpg.key | sudo apt-key add -
    echo "deb https://dbeaver.io/debs/dbeaver-ce /" | sudo tee /etc/apt/sources.list.d/dbeaver.list
    sudo apt update
    sudo apt install -y dbeaver-ce
    
    # pgAdmin
    curl https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo apt-key add
    sudo sh -c 'echo "deb https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(lsb_release -cs) pgadmin4 main" > /etc/apt/sources.list.d/pgadmin4.list'
    sudo apt update
    sudo apt install -y pgadmin4-desktop
}

# Install ethical hacking tools
install_hacking_tools() {
    log "Installing ethical hacking tools..."
    
    # Kali Linux repositories for additional tools
    sudo apt install -y kali-linux-headless
    
    # Network tools
    sudo apt install -y nmap
    sudo apt install -y wireshark
    sudo apt install -y tcpdump
    
    # Vulnerability scanners
    sudo apt install -y nikto
    sudo apt install -y sqlmap
    
    # Password tools
    sudo apt install -y john
    sudo apt install -y hashcat
    
    # Web testing
    sudo apt install -y burpsuite
    
    # Forensics
    sudo apt install -y autopsy
    sudo apt install -y sleuthkit
    
    # Wireless tools
    sudo apt install -y aircrack-ng
    
    # Social engineering
    sudo apt install -y set
    
    # Metasploit
    curl https://raw.githubusercontent.com/rapid7/metasploit-omnibus/master/config/templates/metasploit-framework-wrappers/msfupdate.erb > msfinstall
    chmod 755 msfinstall
    ./msfinstall
    rm msfinstall
}

# Install data science tools
install_data_science_tools() {
    log "Installing data science tools..."
    
    # Python data science packages
    pip3 install --user \
        numpy \
        pandas \
        matplotlib \
        seaborn \
        scikit-learn \
        tensorflow \
        keras \
        pytorch \
        jupyter \
        jupyterlab \
        scipy \
        plotly \
        opencv-python \
        pillow \
        requests \
        beautifulsoup4
    
    # R
    sudo apt install -y r-base r-base-dev
    
    # RStudio
    wget -qO- https://download1.rstudio.org/electron/jammy/amd64/rstudio-2023.09.1-494-amd64.deb > rstudio.deb
    sudo apt install -y ./rstudio.deb
    rm rstudio.deb
    
    # Anaconda
    wget https://repo.anaconda.com/archive/Anaconda3-2023.09-0-Linux-x86_64.sh
    bash Anaconda3-2023.09-0-Linux-x86_64.sh -b
    rm Anaconda3-2023.09-0-Linux-x86_64.sh
    
    # Jupyter extensions
    pip3 install --user jupyter_contrib_nbextensions
    jupyter contrib nbextension install --user
    
    # Apache Spark
    wget https://downloads.apache.org/spark/spark-3.4.1/spark-3.4.1-bin-hadoop3.tgz
    tar -xzf spark-3.4.1-bin-hadoop3.tgz
    sudo mv spark-3.4.1-bin-hadoop3 /opt/spark
    echo 'export SPARK_HOME=/opt/spark' >> ~/.bashrc
    echo 'export PATH=$PATH:$SPARK_HOME/bin:$SPARK_HOME/sbin' >> ~/.bashrc
    rm spark-3.4.1-bin-hadoop3.tgz
}

# Install electrical programming tools
install_electrical_tools() {
    log "Installing electrical programming tools..."
    
    # Arduino
    sudo apt install -y arduino
    
    # PlatformIO
    pip3 install --user platformio
    
    # KiCad
    sudo add-apt-repository ppa:kicad/kicad-7.0-releases -y
    sudo apt update
    sudo apt install -y kicad
    
    # Fritzing
    wget https://github.com/fritzing/fritzing-app/releases/download/CD-498/fritzing-0.9.6-linux-AMD64.tar.bz2
    tar -xjf fritzing-0.9.6-linux-AMD64.tar.bz2
    sudo mv Fritzing /opt/fritzing
    echo 'export PATH=$PATH:/opt/fritzing' >> ~/.bashrc
    rm fritzing-0.9.6-linux-AMD64.tar.bz2
    
    # Eagle
    wget https://eagle-updates.circuits.io/downloads/latest/eagle-linux-x64.run
    chmod +x eagle-linux-x64.run
    ./eagle-linux-x64.run
    rm eagle-linux-x64.run
    
    # LTspice
    sudo apt install -y wine
    wget https://ltspice.analog.com/software/LTspice64.exe
    wine LTspice64.exe
    rm LTspice64.exe
    
    # Circuit simulation tools
    sudo apt install -y ngspice
    sudo apt install -y gnucap
    
    # MATLAB (Octave alternative)
    sudo apt install -y octave
    
    # Simulink alternative
    sudo apt install -y scilab
}

# Install Docker and container tools
install_docker() {
    log "Installing Docker..."
    
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    
    sudo apt update
    sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
    
    # Add user to docker group
    sudo usermod -aG docker $USER
    
    # Docker Compose
    sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
}

# Install additional development tools
install_additional_tools() {
    log "Installing additional development tools..."
    
    # Postman
    wget https://dl.pstmn.io/download/latest/linux64 -O postman.tar.gz
    sudo tar -xzf postman.tar.gz -C /opt
    sudo ln -s /opt/Postman/Postman /usr/local/bin/postman
    rm postman.tar.gz
    
    # Git GUI
    sudo apt install -y git-gui
    
    # Filezilla
    sudo apt install -y filezilla
    
    # VirtualBox
    sudo apt install -y virtualbox
    
    # VLC
    sudo apt install -y vlc
    
    # Slack
    wget https://downloads.slack-edge.com/releases/linux/4.33.90/prod/x64/slack-desktop-4.33.90-amd64.deb
    sudo apt install -y ./slack-desktop-4.33.90-amd64.deb
    rm slack-desktop-4.33.90-amd64.deb
    
    # Zoom
    wget https://zoom.us/client/latest/zoom_amd64.deb
    sudo apt install -y ./zoom_amd64.deb
    rm zoom_amd64.deb
    
    # Chrome
    wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | sudo apt-key add -
    sudo sh -c 'echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list'
    sudo apt update
    sudo apt install -y google-chrome-stable
}

# Main installation function
main() {
    log "Starting development tools installation..."
    
    check_root
    update_system
    install_base_tools
    install_languages
    install_vscode
    install_database_tools
    install_hacking_tools
    install_data_science_tools
    install_electrical_tools
    install_docker
    install_additional_tools
    
    log "Installation complete! Please restart your terminal or run 'source ~/.bashrc' to apply all changes."
    log "Some tools may require additional configuration. Check the individual tool documentation for setup instructions."
    
    # Display installed tools summary
    echo ""
    info "=== Installed Tools Summary ==="
    info "Programming Languages: Python, Node.js, Java, Go, Rust, C/C++"
    info "IDE/Editors: VS Code, RStudio, Arduino IDE"
    info "Databases: PostgreSQL, MySQL, MongoDB, Redis, SQLite"
    info "Security Tools: Metasploit, Nmap, Wireshark, Burp Suite"
    info "Data Science: Jupyter, Anaconda, R, TensorFlow, PyTorch"
    info "Electrical: KiCad, Arduino, PlatformIO, Fritzing"
    info "Containers: Docker, Docker Compose"
    info "Additional: Postman, Chrome, Slack, Zoom"
}

# Run main function
main "$@"
