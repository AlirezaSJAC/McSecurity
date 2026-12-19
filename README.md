# McSecurity — Password Manager

![McSecurity secure password manager](docs/images/mcsecurity-hero.png)

A simple Python password manager for Windows. It has a **dark window (GUI)** and a **text menu (CLI)**. Both use the same encrypted file, `vault.json`.

---

## How to open the app (for the teacher)

> **Important:** use `py -3` in the commands below. On some computers the word `python` opens the Microsoft Store instead of Python.

### Option 1 — Double-click (easiest)

1. Open the project folder `McSecurity`.
2. Double-click **`run_gui.bat`** to open the window.
3. Or double-click **`run_cli.bat`** to open the text menu.

### Option 2 — Command line

Open **Git Bash**, **PowerShell** or **Command Prompt**, then run:

```bash
cd "C:\Users\Leena\Documents\School Work\Security\Final\McSecurity"
```

Then start one of the two programs:

```bash
py -3 -m password_manager.password_manager_ui    # window (GUI)
```

```bash
py -3 main.py                                    # text menu (CLI)
```

### Option 3 — PyCharm

1. Open the folder `McSecurity` in PyCharm.
2. Right-click `password_manager/password_manager_ui.py` and select **Run** (window).
3. Or right-click `main.py` and select **Run** (text menu).
4. Or open the **Terminal** tab at the bottom of PyCharm and run `py -3 -m password_manager.password_manager_ui`.

### First-time setup

The first time you start the app, it asks for a **new master password**. Use **at least 12 characters** with **an uppercase letter, a lowercase letter, a number and a symbol**. The window shows the rules as you type.

> **Do not lose the master password.** It is the only key to `vault.json`. There is no reset.

---

## Step-by-step: use the window

This is the same guide as the **Help** button inside the app. Read it here if the app will not open.

1. Start the app with **`run_gui.bat`**. A dark window opens.
2. **First time only:** type a strong master password, then type it again. Click **Create Encrypted Vault**.
3. **Later visits:** type the master password and click **Unlock Vault**.
4. Click **+ Add** to save a site, a username and a password. Click **Generate** in that window to fill a strong password. Click **Save Credential**.
5. Click a row in the list to select it. Then click **View**, **Edit**, **Copy** or **Delete**.
   - **View** shows the entry. Use **Show/Hide** to see the password.
   - **Copy** copies the password. It clears from the clipboard after **20 seconds**.
   - **Delete** asks you to confirm first.
6. Type in **Search** to filter the list by site or username.
7. Click **Generator** to make a random password without saving it. Choose a length from 8 to 64 and turn symbols on or off. Click **Copy** to use it.
8. Click **Audit Log** to read login, failed-login, lock and auto-lock events.
9. Click **Lock Vault** to lock the app. The app also locks by itself after **5 minutes** with no activity.

> **Tip:** press **Esc** to close the Help window. Double-click a row to open **View**.

---

## Every command

### Window (GUI) buttons

| Control                | What it does                                                                          |
| ---------------------- | ------------------------------------------------------------------------------------- |
| **+ Add**              | Add a new site, username and password. A **Generate** button fills a strong password. |
| **View**               | Show the selected username and password. Use **Show/Hide** to see the password.       |
| **Edit**               | Change the selected entry. You can also change the site name.                         |
| **Copy**               | Copy the selected password. The clipboard clears itself after **20 seconds**.         |
| **Delete**             | Remove the selected entry after you confirm.                                          |
| **Search**             | Filter the list by site or username as you type.                                      |
| **Generator**          | Make a random password (8–64 characters, symbols optional) without saving it.         |
| **Audit Log**          | Show login, failed-login, lock and auto-lock events.                                  |
| **Lock Vault**         | Close all dialogs and clear the decrypted data from memory.                           |
| **Help**               | Show a short guide inside the app.                                                    |
| **Double-click a row** | Same as **View**.                                                                     |

The window also locks itself after **5 minutes** with no activity, and the status bar shows the entry count and the auto-lock rule.

### Text menu (CLI) keys

| Key   | What it does                                            |
| ----- | ------------------------------------------------------- |
| **a** | Add an entry. Leave the password blank to generate one. |
| **g** | Get one entry by site name.                             |
| **d** | Delete one entry by site name.                          |
| **l** | List all site names.                                    |
| **n** | Generate a new password.                                |
| **q** | Quit and lock the vault.                                |

---

## Run the tests

```bash
py -3 -m unittest discover -s tests -v
```

## Project files

| File                                      | Purpose                                                        |
| ----------------------------------------- | -------------------------------------------------------------- |
| `run_gui.bat`                             | Double-click launcher for the window.                          |
| `run_cli.bat`                             | Double-click launcher for the text menu.                       |
| `main.py`                                 | Text menu (CLI) entry point.                                   |
| `password_manager/password_manager_ui.py` | Dark Tkinter window (GUI).                                     |
| `password_manager/vault.py`               | Encrypted vault (PBKDF2 + Fernet).                             |
| `password_manager/crypto.py`              | Key derivation and encryption helpers.                         |
| `password_manager/generator.py`           | Random password generator.                                     |
| `password_manager/password_strength.py`   | Shared strength rules.                                         |
| `password_manager/audit.py`               | Audit log writer and reader.                                   |
| `docs/flowchart.md`                       | Program flowchart.                                             |
| `requirements.txt`                        | Python packages.                                               |
| `vault.json`                              | Created on first run. Holds encrypted entries only.            |
| `audit.log`                               | Created on first run. Holds login and lock events, no secrets. |

---

## If the app does not start

| Problem                                    | What to do                                                                |
| ------------------------------------------ | ------------------------------------------------------------------------- |
| `Python was not found`                     | You typed `python`. Use `py -3` instead.                                  |
| `No module named cryptography`             | Run `py -3 -m pip install -r requirements.txt`.                           |
| `No module named password_manager`         | Run the command from inside the `McSecurity` folder (see above).          |
| `Wrong master password or corrupted vault` | Type the master password exactly. Check that `vault.json` is not damaged. |

## Security model

- **Key derivation and encryption:** the master password derives a key with PBKDF2-HMAC-SHA256 (600,000 iterations, 16-byte random salt). The whole store is encrypted with Fernet (AES-128-CBC + HMAC-SHA256). A wrong master password fails authentication.
- **Strength policy:** a new master password needs at least 12 characters with an uppercase letter, a lowercase letter, a number and a non-whitespace symbol (confirmed twice in the GUI). Existing vaults still open with their original master password. Service passwords show strength feedback and can be saved after a reminder.
- **Availability and accounting:** vault writes use atomic temp-file replacement (`os.replace`) and report corrupted JSON instead of overwriting data. Login, failed-login, lock and auto-lock events go to `audit.log` without secrets. The GUI also has search, edit, password generation, a 20-second clipboard auto-clear and a 5-minute idle auto-lock.
