# AGENTS.md - Tmux Configuration Repository Guide

This repository contains a modular tmux configuration with scripts and plugins. Follow these guidelines when working with this codebase.

## Repository Structure

- `tmux.conf` - Main configuration entry point (sources other files)
- `keybinds.conf` - Custom key bindings and shortcuts
- `theming.conf` - Dracula theme colors and status bar styling
- `options.conf` - Core tmux options and session hooks
- `plugins.conf` - TPM plugin declarations and auto-save settings
- `scripts/` - Shell scripts for popups and utilities
- `plugins/` - TPM-managed plugins directory

## Build/Test Commands

### Configuration Validation
```bash
# Validate main config syntax
tmux source-file ~/.config/tmux/tmux.conf

# Test individual config files
tmux source-file ~/.config/tmux/keybinds.conf
tmux source-file ~/.config/tmux/theming.conf
tmux source-file ~/.config/tmux/plugins.conf
tmux source-file ~/.config/tmux/options.conf
```

### Plugin Management
```bash
# Install plugins
~/.config/tmux/plugins/tpm/bin/install_plugins

# Update plugins
~/.config/tmux/plugins/tpm/bin/update_plugins

# Clean plugins
~/.config/tmux/plugins/tpm/bin/clean_plugins
```

### Testing Scripts
```bash
# Test popup scripts individually
~/.config/tmux/scripts/tmux-buffer-viewer.sh
~/.config/tmux/scripts/tmux-menu.sh
~/.config/tmux/scripts/tmux-scratch.sh

# Test script syntax
bash -n ~/.config/tmux/scripts/*.sh
```

## Code Style Guidelines

### Tmux Configuration Files
- Use `#` comments with descriptive section headers using `# ===============================================`
- Group related options with clear section headers
- Use consistent spacing around operators and values
- Use single quotes for string values that may contain special characters
- Use double quotes for tmux variable interpolation like `"#{pane_current_path}"`

### Key Bindings
- Unbind default keys before rebinding: `unbind %` then `bind | split-window -h`
- Use `-r` flag for repeatable keys (like resizing): `bind -r j resize-pane -D 5`
- Include descriptive comments for complex bindings
- Use consistent key patterns (hjkl for navigation/movement)

### Shell Scripts
- Use `#!/bin/bash` shebang
- Quote variables properly: `"$session"` not `$session`
- Use `2>/dev/null` for suppressing expected errors
- Include inline comments for non-obvious logic
- Use meaningful variable names (snake_case)
- Handle edge cases with conditional checks

### Colors and Theming
- Use hex color codes consistently (e.g., `#282a36`)
- Follow the established Dracula theme palette
- Use semantic color names in comments when appropriate
- Maintain consistent styling across status bar elements

## File Organization

### Modular Configuration
- Keep related settings together in appropriate files
- Source files in dependency order: main config → keybinds → theme → plugins → options
- Avoid circular dependencies between config files

### Scripts Directory
- Make all scripts executable: `chmod +x scripts/*.sh`
- Use descriptive filenames with `tmux-` prefix
- Include error handling for missing dependencies (fzf, etc.)

## Error Handling

### Configuration Files
- Use `if-shell` for conditional logic based on environment
- Include fallback commands for optional features
- Test configurations with `tmux source-file` before committing

### Shell Scripts
- Check for command existence before using: `if command -v fzf >/dev/null 2>&1`
- Handle empty input gracefully
- Use exit codes appropriately
- Provide user feedback for errors

## Testing Strategy

### Manual Testing
- Test all key bindings after changes
- Verify popups display correctly with different terminal sizes
- Check theme rendering across different terminal emulators
- Test plugin installations and updates

### Syntax Validation
- All shell scripts must pass `bash -n` syntax check
- All tmux config files must load without errors
- Verify hook syntax in options.conf

## Common Patterns

### Session Management
- Use `session_created` hooks for automated session setup
- Name custom sessions with descriptive prefixes (e.g., `_popup_`)
- Clean up temporary sessions properly

### Popup Windows
- Use consistent popup sizing (80% x 80% for utility, 60% x 40% for viewers)
- Set appropriate key tables for popup contexts
- Handle popup lifecycle properly

### Buffer Operations
- Use `choose-buffer` for interactive buffer selection
- Include buffer size and preview information
- Handle clipboard integration appropriately for display server

## Maintenance Notes

- Plugin updates may require config adjustments
- Test configurations after tmux version upgrades
- Monitor for deprecated tmux commands/options
- Keep scripts compatible with common Unix utilities

## Security Considerations

- Avoid executing arbitrary shell commands from untrusted input
- Sanitize user input in scripts
- Use absolute paths for critical system commands
- Review plugin permissions and security updates regularly