# Development Tools & Extensions Installer

This repository contains comprehensive installation scripts for setting up a complete development environment covering all major domains of software development.

## 🚀 Quick Start

### Linux/macOS:
```bash
chmod +x dev_tools_installer.sh
./dev_tools_installer.sh
```

### Windows:
Right-click `dev_tools_installer.bat` → "Run as administrator"

## 📋 What's Included

### 🖥️ Software Development Stack
- **Languages**: Python, Node.js, Java, Go, Rust, C/C++
- **IDEs**: VS Code with 30+ extensions, RStudio, Arduino IDE
- **Version Control**: Git with GitLens, GitHub integration
- **Build Tools**: Docker, Docker Compose, Make, CMake

### 🗄️ Database Management
- **Relational**: PostgreSQL, MySQL, SQLite
- **NoSQL**: MongoDB, Redis
- **GUI Tools**: DBeaver, pgAdmin, MongoDB Compass
- **CLI Tools**: psql, mysql, mongosh, redis-cli

### 🔒 Ethical Hacking & Security
- **Network Scanning**: Nmap, Wireshark
- **Web Testing**: Burp Suite, SQLMap, Nikto
- **Password Tools**: John the Ripper, Hashcat
- **Framework**: Metasploit Framework
- **Wireless**: Aircrack-ng suite

### 📊 Data Science Stack
- **Python**: NumPy, Pandas, Matplotlib, Scikit-learn
- **Deep Learning**: TensorFlow, Keras, PyTorch
- **Notebooks**: Jupyter, JupyterLab
- **Big Data**: Apache Spark
- **Languages**: Python, R, Julia support

### ⚡ Electrical & Embedded Programming
- **PCB Design**: KiCad, Eagle
- **Simulation**: LTspice, Fritzing
- **Microcontrollers**: Arduino IDE, PlatformIO
- **Languages**: C/C++, CircuitPython
- **Tools**: Serial monitors, Logic analyzers

## 🛠️ VS Code Extensions (30+ Included)

### Core Development
- Python (ms-python.python)
- Pylance (ms-python.vscode-pylance)
- Jupyter (ms-toolsai.jupyter)
- GitLens (eamodio.gitlens)
- Docker (ms-azuretools.vscode-docker)

### Language Support
- TypeScript/JavaScript
- Java Extension Pack
- Go (golang.go)
- Rust Analyzer
- C/C++ Tools

### Database & DevOps
- SQLTools with drivers
- Docker Extension Pack
- Remote Development
- Kubernetes

## 📦 Installation Features

- ✅ **Automated installation** with progress tracking
- ✅ **Error handling** and validation
- ✅ **Cross-platform support** (Linux, macOS, Windows)
- ✅ **Package manager integration** (apt, choco, pip, npm)
- ✅ **Post-installation configuration**
- ✅ **Comprehensive logging**

## 🎯 System Requirements

### Minimum
- **RAM**: 8GB (16GB recommended)
- **Storage**: 50GB free space
- **OS**: Ubuntu 20.04+, macOS 10.15+, Windows 10/11
- **Internet**: High-speed connection for downloads

## 🔧 Post-Installation Steps

1. **Restart terminal** or run `source ~/.bashrc` (Linux/macOS)
2. **Restart computer** (Windows)
3. **Configure Docker** (Linux):
   ```bash
   sudo usermod -aG docker $USER
   ```
4. **Set up Python environments**:
   ```bash
   python3 -m venv myenv
   source myenv/bin/activate  # Linux/macOS
   myenv\Scripts\activate     # Windows
   ```
5. **Configure Git**:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

## 🐛 Troubleshooting

### Common Issues

| Issue | Solution |
|-------|----------|
| Permission denied (Linux) | Run `chmod +x` and use `sudo` |
| Chocolatey not found (Windows) | Ensure running as administrator |
| VS Code extensions fail | Install manually from marketplace |
| Docker permission issues | Add user to docker group |

### Manual Installation (if script fails)
- **VS Code**: [code.visualstudio.com](https://code.visualstudio.com/)
- **Python**: [python.org/downloads](https://www.python.org/downloads/)
- **Docker**: [docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop)

## 📚 Learning Resources

### Documentation Links
- [Python Docs](https://docs.python.org/3/)
- [Node.js Docs](https://nodejs.org/docs/)
- [Docker Docs](https://docs.docker.com/)
- [VS Code Docs](https://code.visualstudio.com/docs)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [TensorFlow Tutorials](https://www.tensorflow.org/tutorials)

### Tutorial Collections
- **Data Science**: [Kaggle Learn](https://www.kaggle.com/learn)
- **Web Development**: [MDN Web Docs](https://developer.mozilla.org/)
- **Security**: [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- **Electronics**: [Arduino Tutorials](https://docs.arduino.cc/)

## 🤝 Contributing

Feel free to:
- Open issues for bugs or feature requests
- Submit pull requests for improvements
- Suggest additional tools or extensions
- Share your experience and feedback

## 📄 License

MIT License - feel free to use, modify, and distribute.

---

**Ready to get started?** Choose your platform and run the appropriate script above!
