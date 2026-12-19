# cpwd

Copy your current working directory to the clipboard with a single command.

## Requirements

- Linux with Bash
- A Wayland or X11 graphical session to copy paths
- The `wl-clipboard` package for Wayland or the `xclip` package for X11.

## Installation

Open a terminal in the project folder and run the installer.

```bash
./install.sh
```

The installer puts `cpwd` in `~/.local/bin` and tells you if a clipboard
package is missing.

- **Command not found?** Run `export PATH="$HOME/.local/bin:$PATH"`. Add that line to `~/.bashrc` to keep it for future Bash terminals.
- **Installing for all users?** Run `./install.sh --system`. It uses `sudo` to install in `/usr/local/bin`.

## Usage

Run the following command from any directory:

```bash
cpwd
```

For example, if your current working directory is:

```text
/home/user/projects
```

Running `cpwd` copies that path to your clipboard without a trailing newline.

## How It Works

`cpwd` reads your current directory from `$PWD`. It checks for Wayland and
`wl-copy` first, then checks for X11 and `xclip` if needed.

If a clipboard tool is available for your session, `cpwd` sends the path to it.
Otherwise, it suggests a package to install or asks you to run it in a
Wayland or X11 session.

## Uninstallation

```bash
./uninstall.sh
```

Use `./uninstall.sh --system` to remove a system-wide installation,
including one created by an older version of the installer.
Clipboard dependencies are preserved during uninstallation.

## Contributing

Issues, suggestions, and pull requests are welcome.

## License

This project is licensed under the MIT License.
See [LICENSE](LICENSE) for details.
