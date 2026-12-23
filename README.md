<p align="center">
  <img src="app/assets/img/sgss-share-app-icon.png" alt="SGSS Share App Icon" width="128" height="128" />
</p>

<h1 align="center">SGSS Share App</h1>

<p align="center">
  Fast, cross-platform local file and message sharing over your LAN—no cloud servers or accounts required.
</p>

<p align="center">
  <a href="https://github.com/Walusimbi-Leon/SGSS-Share-App/releases">Releases</a> •
  <a href="https://donate-to-sgss.pages.dev/">Donate</a> •
  <a href="https://discord.gg/sRdgEJmDwp">Discord</a> •
  <a href="LICENSE">Apache-2.0 License</a>
</p>

---

## Features

- **Local Network Sharing**: Securely share files, folders, and text between nearby devices over Wi-Fi/LAN without an internet connection.
- **No Cloud or Tracking**: Transfers happen directly between devices with end-to-end TLS encryption.
- **Fast & Lightweight**: Built for quick drag-and-drop or Send-To sharing on Windows.
- **System Integration**: Includes tray minimization, optional autostart, and Windows explorer context menu support.

## Download

Download the latest Windows installer (`.exe`) from the [GitHub Releases](https://github.com/Walusimbi-Leon/SGSS-Share-App/releases) page.

## Privacy

SGSS Share App communicates directly with devices on your local network. It does not collect analytics, telemetry, or personal data.

## Connect & Support SGSS

- **Donate / Support Development**: https://donate-to-sgss.pages.dev/
- **Amazon Author Page**: https://www.amazon.com/author/walusimbileon
- **GitHub**: https://www.github.com/Walusimbi-Leon
- **LinkedIn**: https://www.linkedin.com/in/walusimbileon
- **SGSS on LinkedIn**: https://www.linkedin.com/company/sgss-org
- **Join the community on Discord**: https://discord.gg/sRdgEJmDwp
- **Email**: walusimbileon2@gmail.com

## Building on Windows

1. Install Flutter `3.41.9` and Inno Setup 6.
2. From `app/`, run:
   ```bash
   flutter pub get
   flutter build windows --release
   ```
3. Compile `support/scripts/compile_windows_exe-inno.iss` with Inno Setup (`iscc`).

## License

SGSS Share App is distributed under the **Apache License 2.0**. See the [LICENSE](LICENSE) file for the full license text.
