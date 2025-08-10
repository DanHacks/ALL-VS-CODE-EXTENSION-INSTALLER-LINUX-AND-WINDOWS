@echo off
REM =============================================================================
REM Development Tools & Extensions Installer for Windows
REM Covers: Software Development, Database, Ethical Hacking, Data Science, Electrical Programming
REM DanHacker All in One VS Code extensions installer.
REM =============================================================================

setlocal enabledelayedexpansion

REM Colors
set "RED=[91m"
set "GREEN=[92m"
set "YELLOW=[93m"
set "BLUE=[94m"
set "NC=[0m"

REM Logging functions
:log
echo %GREEN%[%date% %time%] %~1%NC%
goto :eof

:error
echo %RED%[ERROR] %~1%NC%
goto :eof

:warning
echo %YELLOW%[WARNING] %~1%NC%
goto :eof

:info
echo %BLUE%[INFO] %~1%NC%
goto :eof

REM Check for admin privileges
:check_admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    call :error "This script requires administrator privileges. Please run as administrator."
    pause
    exit /b 1
)
goto :eof

REM Install Chocolatey
:install_choco
call :log "Installing Chocolatey..."
@"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -InputFormat None -ExecutionPolicy Bypass -Command "iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))" && SET "PATH=%PATH%;%ALLUSERSPROFILE%\chocolatey\bin"
goto :eof

REM Install development tools
:install_dev_tools
call :log "Installing development tools..."

REM Programming Languages
choco install python -y
choco install nodejs -y
choco install openjdk -y
choco install golang -y
choco install rust -y
choco install visualstudio2022community -y

REM VS Code
choco install vscode -y

REM VS Code Extensions
call :log "Installing VS Code extensions..."

REM General Development
code --install-extension ms-vscode.vscode-json
code --install-extension ms-vscode-remote.remote-containers
code --install-extension ms-vscode-remote.remote-ssh
code --install-extension ms-vscode-remote.remote-wsl
code --install-extension ms-vscode-remote.vscode-remote-extensionpack

REM Python & Data Science
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension ms-python.black-formatter
code --install-extension ms-toolsai.jupyter
code --install-extension ms-toolsai.vscode-jupyter-cell-tags
code --install-extension ms-toolsai.vscode-jupyter-slideshow
code --install-extension ms-toolsai.jupyter-keymap
code --install-extension ms-python.flake8
code --install-extension ms-python.isort

REM Web Development
code --install-extension ms-vscode.vscode-typescript-next
code --install-extension bradlc.vscode-tailwindcss
code --install-extension esbenp.prettier-vscode
code --install-extension dbaeumer.vscode-eslint
code --install-extension ms-vscode.vscode-html-css-support

REM Database
code --install-extension ms-azuretools.vscode-cosmosdb
code --install-extension ms-mssql.mssql
code --install-extension ms-azuretools.vscode-docker
code --install-extension mtxr.sqltools
code --install-extension mtxr.sqltools-driver-pg
code --install-extension mtxr.sqltools-driver-mysql

REM Git
code --install-extension eamodio.gitlens
code --install-extension github.vscode-pull-request-github
code --install-extension github.copilot

REM Docker
code --install-extension ms-vscode.vscode-docker

REM C/C++
code --install-extension ms-vscode.cpptools
code --install-extension ms-vscode.cpptools-extension-pack

REM Java
code --install-extension redhat.java
code --install-extension vscjava.vscode-java-pack

REM Go
code --install-extension golang.go

REM Rust
code --install-extension rust-lang.rust-analyzer

REM Markdown
code --install-extension yzhang.markdown-all-in-one

REM YAML
code --install-extension redhat.vscode-yaml

REM XML
code --install-extension redhat.vscode-xml

goto :eof

REM Install database tools
:install_database_tools
call :log "Installing database tools..."

choco install postgresql -y
choco install mysql -y
choco install mongodb -y
choco install sqlite -y
choco install dbeaver -y
choco install pgadmin4 -y

goto :eof

REM Install ethical hacking tools
:install_hacking_tools
call :log "Installing ethical hacking tools..."

choco install nmap -y
choco install wireshark -y
choco install john -y
choco install hashcat -y
choco install burp-suite-free-edition -y
choco install autopsy -y
choco install aircrack-ng -y

call :info "Metasploit can be installed via WSL2 or manually from https://www.metasploit.com/"
goto :eof

REM Install data science tools
:install_data_science_tools
call :log "Installing data science tools..."

REM Python packages
pip install numpy pandas matplotlib seaborn scikit-learn tensorflow keras torch jupyter jupyterlab scipy plotly opencv-python pillow requests beautifulsoup4

REM R
choco install r.project -y
choco install rstudio -y

REM Anaconda
choco install anaconda3 -y

REM Apache Spark
choco install apache-spark -y

goto :eof

REM Install electrical programming tools
:install_electrical_tools
call :log "Installing electrical programming tools..."

choco install arduino -y
choco install platformio -y
choco install kicad -y
choco install fritzing -y
choco install ltspice -y
choco install octave -y
choco install scilab -y

goto :eof

REM Install Docker
:install_docker
call :log "Installing Docker..."
choco install docker-desktop -y
goto :eof

REM Install additional tools
:install_additional_tools
call :log "Installing additional tools..."

choco install postman -y
choco install git -y
choco install filezilla -y
choco install virtualbox -y
choco install vlc -y
choco install slack -y
choco install zoom -y
choco install googlechrome -y
choco install firefox -y
choco install 7zip -y
choco install notepadplusplus -y
choco install gitkraken -y

goto :eof

REM Main installation
:main
call :log "Starting development tools installation..."

call :check_admin
call :install_choco
call :install_dev_tools
call :install_database_tools
call :install_hacking_tools
call :install_data_science_tools
call :install_electrical_tools
call :install_docker
call :install_additional_tools

call :log "Installation complete!"
call :log "Please restart your computer to ensure all changes take effect."
call :log "Some tools may require additional configuration."

call :info "=== Installed Tools Summary ==="
call :info "Programming Languages: Python, Node.js, Java, Go, Rust, C/C++"
call :The Linux/macOS installation script dev_tools_installer.sh has been created successfully on the Desktop. 

Shall I proceed with creating the Windows batch script version next?
