# Slag

A lightweight, cross-platform command-line tool for reading from and writing to the system clipboard.

## Description

**Slag** copies text to and from the clipboard from the terminal. Pass a command and get its output on the clipboard, or run with no arguments to read what's currently there.

Supports macOS, Linux, and Windows.

> Slag was previously published as **AKClip**; it was renamed on 2026-12-05 to fit the Niello metalworking naming scheme. The `AKCLIP_GET_CMD` / `AKCLIP_SET_CMD` environment variables are now `SLAG_GET_CMD` / `SLAG_SET_CMD`.

## Installation

### macOS / Linux — Homebrew (Recommended)

```bash
# Add the tap
brew tap akinus21/tap

# Install
brew install akinus21/tap/slag

# Upgrade
brew update && brew upgrade akinus21/tap/slag
```

### From Source

```bash
cargo build --release
./target/release/slag --help
```

### Windows

Download a release binary from the [Releases page](https://github.com/Akinus21/slag/releases) and add it to your PATH.

## Usage

### Read clipboard

```bash
slag
# outputs the current clipboard contents
```

### Write to clipboard

Pass a command — its stdout is captured and written to the clipboard:

```bash
# Copy file contents
slag cat file.txt

# Copy a string
slag echo "Hello, World!"

# Pipe output
ps aux | slag

# Complex shell expressions work too
slag "echo first && echo second"
slag "ps aux | grep slag"
```

Or pipe text in directly:

```bash
echo "Hello, World!" | slag
echo "Hello, World!" | slag set
```

### Append to clipboard

```bash
slag append echo "first"
slag append echo "second"
echo "third" | slag append
```

### Use the clipboard in a pipeline

```bash
slag | grep "something"
```

Slag joins all arguments with a space and runs them through the shell, so pipes, redirects, and other shell features work as expected.

## Platform Details

| Platform | Tool used |
|----------|-----------|
| macOS | `pbcopy` / `pbpaste` |
| Linux (X11) | `xclip` |
| Linux (Wayland) | `wl-copy` |
| Windows | PowerShell |

## Configuration

Override the clipboard commands with environment variables:

| Variable | Default | Description |
|----------|---------|-------------|
| `SLAG_GET_CMD` | platform-specific | Command to read clipboard |
| `SLAG_SET_CMD` | platform-specific | Command to write clipboard |

Example:
```bash
SLAG_GET_CMD="xclip -selection clipboard -o" \
SLAG_SET_CMD="xclip -selection clipboard" \
  slag
```

## Development

```bash
cargo build --release
cargo test
cargo fmt
cargo clippy -- -D warnings
```

## License

MIT
