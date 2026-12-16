# EECE 1610 setup

This setup gives you a Python development container for one assignment at a
time. You keep your assignment files on your computer. The container supplies
Python and its associated development tools. You do not need to install Python
on your computer.

You do the one-time setup once. Then, for each homework assignment and for the
course project, you run one command in the assignment folder and open that
folder in VS Code.

## What you need

You need a computer running Windows 11 with Windows Subsystem for Linux (WSL2)
or macOS, Docker Desktop, VS Code and Git. You also need an internet
connection for the first image download.

Additionally, you need a GitHub account to use GitHub Copilot and an OpenCode
Go subscription. See the [GitHub Copilot](https://docs.github.com/en/copilot/getting-started-with-github-copilot/getting-started-with-github-copilot-in-visual-studio-code)
and [OpenCode Go](https://opencode.ai/docs/console/go/) pages for details.

## One-time setup: Windows 11 with WSL2

On Windows, you work in an Ubuntu Linux terminal inside WSL2. The setup script
runs there, and Docker Desktop shares its engine with that Ubuntu environment.

### 1. Install WSL2 and Ubuntu

WSL2 lets Windows run a Linux environment. Open **PowerShell as Administrator**
and run:

```powershell
wsl --install -d Ubuntu
```

Official instructions: [Install WSL](https://learn.microsoft.com/windows/wsl/install)
and [Set up a WSL development environment](https://learn.microsoft.com/windows/wsl/setup/environment).

Restart Windows if the installer asks. After the restart, Ubuntu opens and asks
for a Linux username and password. Remember this password; you use it for
`sudo` commands.

Check that WSL2 is installed and Ubuntu is running. Run this in **PowerShell**:

```powershell
wsl -l -v
```

You should see Ubuntu with `VERSION 2` and `STATE Running`. If Ubuntu shows
version 1, run `wsl --set-version Ubuntu 2` in PowerShell.

All remaining Windows commands in this guide run in the **Ubuntu terminal**.
Open it from the Start menu or run `wsl` in PowerShell.

Check that you are in Linux:

```bash
uname -a
```

The output mentions `Linux` and `microsoft` or `WSL2`.

If `wsl --install` fails, update Windows and try again. The official link above
lists the manual installation steps.

### 2. Install and start Docker Desktop

Docker Desktop runs the containers that hold the course tools. Install it from
the official page: [Install Docker Desktop on Windows](https://docs.docker.com/desktop/setup/install/windows-install/).

During installation, keep the **Use WSL 2 instead of Hyper-V** option. Start
**Docker Desktop** from the Start menu. Wait until the Docker Desktop window
says the engine is running.

Enable Docker Desktop's WSL integration for Ubuntu:

1. Open **Docker Desktop** and choose **Settings**.
2. Choose **Resources**, then **WSL integration**.
3. Turn on **Enable integration with my default WSL distro** and the switch
   for **Ubuntu**.
4. Choose **Apply & restart**.

Official instructions: [Docker Desktop WSL 2 backend](https://docs.docker.com/desktop/features/wsl/).

Check Docker from the **Ubuntu terminal**:

```bash
docker version
```

The output includes a `Client:` section and a `Server:` section. The `Server:`
section must be present. If you see only `Client:` or a message that Docker
cannot connect, start Docker Desktop, wait for the engine, and check the WSL
integration again.

### 3. Install VS Code and its extensions

Install VS Code on **Windows**, not inside Ubuntu: [Download Visual Studio Code](https://code.visualstudio.com/download).

Install these two extensions in VS Code:

- [WSL](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl)
  lets VS Code use the Ubuntu files and terminal.
- [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
  opens the assignment inside the course container.

Connect VS Code to Ubuntu once. Open VS Code, press `Ctrl+Shift+P`, and run
**WSL: Connect to WSL**. This installs the VS Code server and the `code`
command in Ubuntu.

Check that VS Code is installed. Run this in the **Ubuntu terminal**:

```bash
code --version
```

If the command is not found, open VS Code and choose **File > Open Folder**.
Choose the assignment folder in your Ubuntu home. VS Code connects to WSL and
opens the folder. You can use **File > Open Folder** whenever this guide shows
the `code` command.

### 4. Check Git

Git clones the `setup` folder and can track your assignment files. Ubuntu
normally includes Git. Check it in the **Ubuntu terminal**:

```bash
git --version
```

If Git is missing, run `sudo apt update && sudo apt install git` in the Ubuntu
terminal. Official Git downloads: [Git downloads](https://git-scm.com/downloads).

### 5. Check Bash

The setup command is a Bash script. Check Bash in the **Ubuntu terminal**:

```bash
bash --version
```

Ubuntu includes Bash. If the command is missing, run
`sudo apt install bash`.

## One-time setup: macOS

### 1. Install and start Docker Desktop

Docker Desktop runs the course container. Choose the installer for your Mac:

1. Choose the Apple menu, then **About This Mac**.
2. If the window says **Chip: Apple M1, M2, M3, M4** or another Apple chip,
   download the **Apple silicon** installer. If it says **Processor: Intel**,
   download the **Intel** installer.
3. Open the downloaded `.dmg`, drag Docker to **Applications**, and start
   **Docker Desktop**.
4. Wait until Docker Desktop reports that the engine is running.

Official installers and instructions: [Install Docker Desktop on Mac](https://docs.docker.com/desktop/setup/install/mac-install/).

Check Docker in **Terminal**:

```bash
docker version
```

The output must include both a `Client:` section and a `Server:` section. If
the `Server:` section is missing, start Docker Desktop, wait for the engine,
and run the command again.

### 2. Install VS Code and the Dev Containers extension

Install VS Code for macOS: [Download Visual Studio Code](https://code.visualstudio.com/download).

Install the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).

Check that VS Code is installed. In **Terminal**, run:

```bash
code --version
```

If the command is not found, open VS Code, press `Command+Shift+P`, run
**Shell Command: Install 'code' command in PATH**, and try again.

### 3. Check Git

Git clones the `setup` folder and can track your assignment files. Check it in
**Terminal**:

```bash
git --version
```

If Git is missing, run `xcode-select --install` and follow the prompt, or
install Git from [Git downloads](https://git-scm.com/download/mac).

### 4. Check Bash

The setup command is a Bash script. Check Bash in **Terminal**:

```bash
/bin/bash --version
```

macOS includes Bash. The script supports the version that ships with macOS. You
do not need to install a newer Bash.

## One-time setup: clone the setup folder

Clone the course setup repository once. Use the **Ubuntu terminal** on Windows
or **Terminal** on macOS:

```bash
git clone https://github.com/Marquette-University-EECE1610/setup.git ~/eece1610-setup
cd ~/eece1610-setup
```

The folder contains:

- `setup.sh` — the command that configures one assignment folder.
- `devcontainer.json` — the course container template.
- `README.md` — this guide.

Check the download:

```bash
ls
./setup.sh --help
```

The `--help` command prints the usage message. If you see `Permission denied`,
run `bash setup.sh --help` instead. You can use `bash setup.sh` wherever this
guide shows `./setup.sh`.

## Configure an assignment

You need one existing folder for each homework assignment and one for the
course project. The setup command adds a `.devcontainer` folder to that
assignment folder. It does not create, clone or change assignment repositories,
and it does not change your assignment files.

Keep assignment folders in your Linux home on Windows (`/home/<you>/...`) or
your home folder on macOS. This avoids slow file access and permission problems
on the Windows drive.

### 1. Create or find the assignment folder

For example, create a folder for Homework 1 in the **Ubuntu terminal** or
**Terminal**:

```bash
mkdir -p ~/EECE1610/"Homework 1"
```

Put your assignment files in that folder. If your instructor gives you a
folder, use that folder instead.

### 2. Run the setup command

Open a terminal in the `setup` folder:

```bash
cd ~/eece1610-setup
```

Run the command with the assignment folder. Quote the path when it contains
spaces:

```bash
./setup.sh ~/EECE1610/"Homework 1"
```

You can also use a relative path:

```bash
cd ~/eece1610-setup
./setup.sh "../EECE1610/Homework 1"
```

The command checks the assignment folder, checks Docker, and downloads the
course image if it is not already on your computer. The first download can take
several minutes. Later assignments reuse the same image.

When setup finishes, it prints the folder to open and the VS Code action to
choose. It creates only `.devcontainer/devcontainer.json`.

The command never overwrites an existing configuration. If the folder already
has a different `.devcontainer` configuration, setup stops and explains the
conflict. Do not delete your work to make the message go away.

### 3. Repeat for the project and later homework

Run the same command with each folder using **Terminal** on macOS or the **Ubuntu terminal** on Windows. For example:

```bash
cd ~/eece1610-setup
./setup.sh ~/EECE1610/"Homework 2"
./setup.sh ~/EECE1610/Project
```

You can run setup again on a folder that is already configured. It reports that
the folder is already configured and leaves the file unchanged.

The setup command does not use Git. If you keep an assignment in Git, commit
the `.devcontainer` folder like any other file if you want to share the setup
with a teammate or another computer.

## Open the assignment in the container

### 1. Open the assignment folder in VS Code

In the **Ubuntu terminal** on Windows or **Terminal** on macOS, run:

```bash
code ~/EECE1610/"Homework 1"
```

You can also choose **File > Open Folder** in VS Code and select the assignment
folder.

### 2. Reopen in the container

VS Code detects the `.devcontainer/devcontainer.json` file. Choose the
notification **Reopen in Container**. If the notification is gone, press
`F1` or `Ctrl+Shift+P` (`Command+Shift+P` on macOS), type
**Dev Containers: Reopen in Container**, and choose it.

The first connection downloads any missing image layers and installs the
Python development tools. This can take a few minutes. Later connections are faster.

When VS Code finishes, the bottom-left corner shows the container name. The
terminal opens at the root of the assignment folder. Check it:

```bash
pwd
```

The path is under `/workspaces` and ends with the assignment folder name.

## Generative AI 

Generative AI is off whenever the container starts, restarts or rebuilds. This
is deliberate. You decide whether to use it for each session.

The course supplies two AI tools:

- **GitHub Copilot** in VS Code, which provides inline code.
- **OpenCode** in VS Code and on the command line. In VS Code, the official
  OpenCode extension opens a split terminal, and the Varro extension opens a
  chat panel in the right-hand **Secondary Side Bar**.

The `genai` command controls both tools together.

### Check the current state

```bash
genai status
```

The command reports `GenAI is on.` or `GenAI is off.` It also warns if the VS
Code setting and the terminal switch disagree, or if an old session is still
running.

### Turn generative AI on

```bash
genai on
```

This enables Copilot and OpenCode in the current container. The change applies
to VS Code, to terminals that are already open, and to new terminals. VS Code
reloads its window automatically when the switch finishes.

If OpenCode is not connected, the command tells you to run `opencode auth login
opencode` to sign in. It does not prompt you or sign in for you. Being
disconnected does not turn Copilot off.

To sign in to Copilot for editor completions, open VS Code and follow the
GitHub sign-in prompt when Copilot asks you to sign in. You need an eligible
GitHub account (Use or create one with your MU email.). See
[GitHub Copilot in VS Code](https://code.visualstudio.com/docs/setup/copilot).

To sign in to OpenCode:

```bash
opencode auth login opencode
```

or run `opencode`, then use `/connect` inside the OpenCode interface.

OpenCode Go requires an active subscription. Purchase the $10/month subscription. See
[OpenCode Go](https://opencode.ai/docs/console/go/) and
[OpenCode providers](https://opencode.ai/docs/providers/). Use the **DeepSeek V4.1 Flash model!** It provides enough tokens to last the whole month. If you use a different model, you can quickly burn through all your tokens.

New OpenCode sessions use DeepSeek V4.1 Flash through your OpenCode Go
subscription:

```text
opencode-go/deepseek-v4.1-flash
```


### OpenCode in VS Code

With GenAI on, you can use OpenCode in a VS Code split terminal or in a
right-hand chat panel.

- **Split terminal.** The official OpenCode extension (`sst-dev.opencode`) opens
  a terminal beside the editor and starts `opencode`. Press `Ctrl+Esc`
  (`Cmd+Esc` on macOS) or run **Open opencode** from the Command Palette. To
  start a fresh terminal when the existing OpenCode terminal is still open,
  press `Ctrl+Shift+Esc` (`Cmd+Shift+Esc` on macOS) or run **Open opencode in
  new tab**.
- **Chat panel.** The Varro extension (`koltyakov.varro`) provides an OpenCode
  chat panel in the right-hand Secondary Side Bar. Open the Secondary Side Bar
  with **View > Appearance > Secondary Side Bar**, select **Varro**, and start
  a session. You can also run **Varro: Focus Chat** from the Command Palette.

Varro is a community extension that connects to the same OpenCode account,
sessions and course default model. It starts an OpenCode server through the
course `opencode` command, so the `genai` switch also controls the chat panel.

Varro and OpenCode keep their chat history and OpenCode sign-in in a Docker
volume for each assignment. Rebuilding the container with a newer course image
keeps them. Another assignment has its own volume and cannot see this
assignment's history. Removing an assignment folder leaves the volume behind;
list these volumes with `docker volume ls --filter name=eece1610-opencode` and
remove an unused one with `docker volume rm <name>`.

### Turn generative AI off

```bash
genai off
```

This blocks Copilot suggestions and new OpenCode launches, turns off the VS
Code AI features, stops the OpenCode server that Varro uses, and stops the
course AI sessions that are still running. Other Python development tools
continue to work. VS Code reloads its window automatically when the switch
finishes.


## Troubleshooting

### `docker version` shows no Server section

Start Docker Desktop and wait until the engine is running.

On Windows, open Docker Desktop, choose **Settings > Resources > WSL
integration**, and turn on the switch for Ubuntu. Choose **Apply & restart**.
Run `docker version` in the **Ubuntu terminal** again.

On macOS, open Docker Desktop and wait for the whale icon to stop animating.
Run `docker version` in **Terminal** again.

### The setup command says Docker is not available

The script cannot find the `docker` command in the terminal that runs setup.
Use the **Ubuntu terminal** on Windows or **Terminal** on macOS. If Docker
Desktop is installed, start it and check `docker version` first.

### The setup command says the assignment folder was not found

Check the path and quote it if it contains spaces in **Terminal** or the **Ubuntu terminal**. For example:

```bash
./setup.sh ~/EECE1610/"Homework 1"
```

The folder must already exist. The setup command does not create assignment
folders.

### The image download fails

Check your internet connection and that Docker Desktop is running. Run the same
setup command again. The command leaves the assignment unchanged when the
download fails.

You do not need to log in to a registry. The course image is public.

### The folder already has a different `.devcontainer` configuration

The setup command does not overwrite another configuration. Keep your files. Do not delete the
assignment folder.

If the existing configuration is the course configuration and is identical,
setup reports that the folder is already configured and exits successfully.

### VS Code does not offer Reopen in Container

Install the **Dev Containers** extension. On Windows, also install the **WSL**
extension. Open the assignment **folder**, not just a single file. Then run
**Dev Containers: Reopen in Container** from the Command Palette.

### `python --version` does not report Python 3.15

The VS Code window is not running in the container. Check the bottom-left
corner. If it does not say the container name, run **Dev Containers: Reopen in
Container** again.


### The OpenCode split terminal says the course GenAI tools are off

Run `genai on` in the container terminal. The OpenCode extension focuses an
existing terminal named `opencode`; if that terminal already showed the off
message, press `Ctrl+Shift+Esc` (`Cmd+Shift+Esc` on macOS) or run **Open
opencode in new tab** from the Command Palette to start a new session.

### OpenCode says the model is unavailable

Check that your OpenCode Go subscription is active. 

### Varro shows `404 Session not found`

Varro is trying to reopen a chat that is not in this assignment's OpenCode
history, so Retry sends the same request again. Start a new chat in the Varro
panel. Chat history lives in a Docker volume for each assignment when the
assignment's `.devcontainer` configuration comes from the current course
setup. If you configured this assignment with an earlier course setup, delete
its `.devcontainer` folder and run the setup command again to add the volume.

### Generative AI turns itself off after a restart

This is the course default. Run `genai on` after the container starts. If you
reconnect to the same running container, the switch keeps your choice.

## Command summary (**Ubuntu terminal** on Windows, **Terminal** on macOS)

```bash
# One time
git clone https://github.com/Marquette-University-EECE1610/setup.git ~/eece1610-setup

# For each assignment
cd ~/eece1610-setup
./setup.sh ~/EECE1610/"Homework1"
code ~/EECE1610/"Homework1"

# Inside the container terminal
genai status
genai on
genai off
```
