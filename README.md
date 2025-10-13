# IronGate - Terminal Proxy with Vim & Tmux

![License](https://img.shields.io/badge/License-MIT-green) ![Rust](https://img.shields.io/badge/Rust-1.60+-orange) ![Build Status](https://img.shields.io/badge/build-passing-brightgreen) ![Version](https://img.shields.io/badge/version-1.0.0-blue)

**A terminal-based intercepting proxy written in Rust, utilizing `tmux` and `vim` for a unique user interface experience.**

---

<details>
  <summary><strong>📑 Table of Contents</strong></summary>
  <ol>
    <li><a href="#about-the-project">About The Project</a></li>
    <li><a href="#features">Features</a></li>
    <li><a href="#prerequisites">Prerequisites</a></li>
    <li><a href="#installation">Installation</a></li>
    <ul>
        <li><a href="#make">Make</a></li>
        <li><a href="#manual-installation">Manual Installation</a></li>
        <li><a href="#add-ca">Add CA</a></li>
    </ul>
    <li><a href="#usage">Usage</a></li>
    <ul>
        <li><a href="#options">Options</a></li>
    </ul>
    <li><a href="#windows">Windows</a></li>
    <ul>
        <li><a href="#interceptor">Interceptor</a></li>
        <li><a href="#history">History</a></li>
        <li><a href="#repeater">Repeater</a></li>
        <li><a href="#addons">Addons</a></li>
        <ul>
            <li><a href="#add-new-addons">Add new addons</a></li>
        </ul>
    </ul>
    <li><a href="#file-types">File Types</a></li>
    <li><a href="#search">Search</a></li>
    <li><a href="#encoding-and-decoding">Encoding & Decoding</a></li>
    <li><a href="#configuration">Configuration</a></li>
    <ul>
        <li><a href="#tmux-config">Tmux Config</a></li>
        <li><a href="#irongate-config">Irongate Config</a></li>
        <li><a href="#vim-config">Vim Config</a></li>
    </ul>
    <li><a href="#highlight-groups">Highlight Groups</a></li>
    <li><a href="#logging">Logging</a></li>
    <li><a href="#debugging">Debugging</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#social">Social</a></li>
  </ol>
</details>

---

## 📸 Screenshots

<details>
  <summary><strong>View Screenshots</strong></summary>

* **Interceptor**
  ![Interceptor](./assets/interceptor.png)

* **Interceptor Showq**
  ![Interceptor Showq](./assets/interceptor_showq.png)

* **History with 100k+ entries**
  ![History](./assets/history.png)

* **History Edit Host Scope**
  ![History Edit Host Scope](./assets/history_edit_host_scope.png)

* **History Show Filters**
  ![History Show Filters](./assets/history_show_filters.png)

</details>

---

## 🔎 About The Project

**IronGate** is a terminal-based intercepting proxy written in Rust. It leverages `tmux` for session management and `vim` as the user interface for a seamless and efficient user experience. It allows you to intercept, modify, and replay HTTP/HTTPS traffic and websocket requests, all within the terminal.

### Key Components:

* **Interceptor**: Intercept HTTP requests and responses.
* **History**: Logs intercepted traffic with filtering options.
* **Repeater**: Replays intercepted requests.
* **Addons**: Extend functionality with tools like `ffuf` and `sqlmap`.

### Architecture:

Each window and filetype has a unique set of keybindings and commands, giving a highly customizable and powerful user interface.

---

## 🚀 Features

* **Terminal-based UI** using `tmux` and `vim`.
* **HTTP/1.1 & WebSocket support**.
* **Custom parser** for malformed requests.
* **Addons support** for tools like `ffuf` and `sqlmap`.
* **Disk-based storage** for request/response logs.

---

## ⚙️ Prerequisites

* `getfattr`
* `tmux`
* `vim` (≥ 8.2.4684) with necessary features: `channel`, `terminal`, `timers`
* `ffuf` & `sqlmap` (for addon support)
* Optional: `column` (for indenting history files)

---

## 💻 Installation

### Requirements:

* Cargo (Rust package manager)
* OpenSSL
* `make` utility

### Steps:

#### 1. Install via Make:

```bash
make
```

#### 2. Install Vim Plugin:

```bash
git clone --depth 1 https://github.com/threatcode/irongate.vim ~/.vim/pack/git-plugins/start/irongate.vim
```

#### 3. Manually Copy Config Files:

```bash
mkdir -p ~/.config/irongate
cp ./config/{alias,config.toml,tmux.conf} ~/.config/irongate
```

#### 4. Generate Certificate Authority (CA):

```bash
openssl genrsa -out ~/.config/irongate/private.key 2048
openssl req -x509 -new -nodes -key ~/.config/irongate/private.key -out ~/.config/irongate/irongatea.crt
```

---

## 🖥️ Usage

Start the proxy by running:

```bash
irongate
```

### Available Options:

```bash
  -n, --new-name <NEW_NAME>         Session name to create
  -a, --attach <ATTACH_NAME>        Attach to an existing session
  -p, --port <PORT>                 Proxy port to use [default: 8080]
  -i, --include <INCLUDED_DOMAINS>  List of domains to proxy
  -e, --exclude <EXCLUDED_DOMAINS>  List of domains to relay
      --no-ws                       Disable websocket proxying
  -d, --debug                       Enable debug mode
  -h, --help                        Show help
```

---

## 🧰 Windows & Commands

### **Interceptor**:

* **InterToggle**: Toggle interception.
* **InterForward**: Forward intercepted requests/responses.

### **History**:

* **HistoryView**: View history entries.
* **HistoryToRepeater**: Send history entry to the repeater.

---

## 🛠️ Configuration

### `tmux` Config:

Customize session aliases and tmux bindings through `~/.config/irongate/tmux.conf`.

### `irongate` Config:

Configure global and session-specific settings in `~/.config/irongate/config.toml`.

### Vim Config:

Each window and filetype has a set of specific commands, configured in their respective `ftplugin` files.

---

## 📊 Roadmap

* **Host redirection** configuration.
* **Nvim** support.
* **WebSocket debugging** improvements.
* **HTTP/2 and HTTP/3** support.

---

## 🤝 Contributing

Feel free to contribute by submitting pull requests or reporting issues. Feature requests are always welcome!

---
