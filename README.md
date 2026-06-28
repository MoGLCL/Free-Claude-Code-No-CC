# FreeModel Claude Code Setup

![Made by MoGlitch](https://img.shields.io/badge/Made%20by-MoGlitch-orange?style=for-the-badge)
![Windows](https://img.shields.io/badge/Windows-Batch%20Installer-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Claude Code](https://img.shields.io/badge/Claude%20Code-FreeModel%20Config-6B46C1?style=for-the-badge)
![FreeModel](https://img.shields.io/badge/FreeModel-cc.freemodel.dev-00A67E?style=for-the-badge)

[![GitHub](https://img.shields.io/badge/GitHub-MoGLCL-181717?logo=github)](https://github.com/MoGLCL/)
[![Facebook](https://img.shields.io/badge/Facebook-marcoelghnam-1877F2?logo=facebook&logoColor=white)](https://www.facebook.com/marcoelghnam/)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mohamed%20Wael-0A66C2?logo=linkedin&logoColor=white)](https://www.linkedin.com/in/mohamed-wael-elghanm/)
[![Instagram](https://img.shields.io/badge/Instagram-marco__eg2004-E4405F?logo=instagram&logoColor=white)](https://www.instagram.com/marco_eg2004/)

A simple Windows BAT installer that prepares **Claude Code** to work with **FreeModel.dev** using `https://cc.freemodel.dev`.

Made with ❤️ by **MoGlitch**.

---

## What This Tool Does

This setup contains two BAT files:

| File | Purpose |
|---|---|
| `Step_1_Install_Claude_FreeModel.bat` | Checks and installs the required tools, then creates `settings.json` |
| `Step_2_Apply_Claude_Config.bat` | Copies `settings.json` to the Claude Code config folder, then opens Claude Code in a new window |

---

## Features

- Asks the user for the **FreeModel API Key**
- Checks if **Node.js** is already installed
- Installs **Node.js LTS silently** if missing
- Checks if **Claude Code** is already installed
- Installs **Claude Code** only if missing
- Optionally updates Claude Code if it is already installed
- Checks if **Git** is already installed
- Asks the user before installing **Git for Windows**
- Installs Git silently with recommended defaults
- Creates a ready-to-use Claude Code `settings.json`
- Backs up old Claude settings before applying the new config

---

## Requirements

- Windows 10 / Windows 11
- Internet connection
- `winget` installed  
  Usually winget comes with **App Installer** from Microsoft Store.
- FreeModel API Key from:

```text
https://freemodel.dev/
```

---

## How To Use

### Step 1

Run:

```bat
Step_1_Install_Claude_FreeModel.bat
```

The script will ask for your FreeModel API Key.

Then it will check:

- Node.js
- npm
- Claude Code
- Git

After that, it will create:

```text
settings.json
```

---

### Step 2

Run:

```bat
Step_2_Apply_Claude_Config.bat
```

This will copy:

```text
settings.json
```

To:

```text
%USERPROFILE%\.claude\settings.json
```

If an old Claude Code config already exists, it will be backed up first.

After applying the config, Step 2 opens Claude Code in a separate window so closing Claude does not close the setup BAT file.

---

## Generated Claude Code Config

The generated `settings.json` looks like this:

```json
{
  "apiKeyHelper": "echo API_Key",
  "env": {
    "ANTHROPIC_API_KEY": "API_Key",
    "ANTHROPIC_AUTH_TOKEN": "API_Key",
    "ANTHROPIC_BASE_URL": "https://cc.freemodel.dev",
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC": "1"
  },
  "permissions": {
    "allow": [],
    "deny": []
  }
}
```

The real file will replace `API_Key` with the key entered by the user.

---

## After Setup

Step 2 opens Claude Code automatically in a new terminal window. You can also run it manually with:

```bash
claude
```

If Claude Code still asks for login, close the terminal and open it again.

---

## Important Notes

Do not share your `settings.json`.

It contains your API Key, and anyone with this key may use your FreeModel account balance.

Do not upload your real `settings.json` to GitHub.

---

## Troubleshooting

### `winget` not found

Install **App Installer** from Microsoft Store, then run the script again.

### `node` installed but not detected

Close the terminal and open it again.

### `claude` installed but not detected

Close the terminal and open it again.

### Claude Code returns authentication error

Check your API Key and make sure it is valid.

### Claude Code returns endpoint error

Make sure the base URL is:

```text
https://cc.freemodel.dev
```

---

## Credits

Created by **MoGlitch**.

[![GitHub](https://img.shields.io/badge/GitHub-MoGLCL-181717?logo=github)](https://github.com/MoGLCL/)
[![Facebook](https://img.shields.io/badge/Facebook-marcoelghnam-1877F2?logo=facebook&logoColor=white)](https://www.facebook.com/marcoelghnam/)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mohamed%20Wael-0A66C2?logo=linkedin&logoColor=white)](https://www.linkedin.com/in/mohamed-wael-elghanm/)
[![Instagram](https://img.shields.io/badge/Instagram-marco__eg2004-E4405F?logo=instagram&logoColor=white)](https://www.instagram.com/marco_eg2004/)
