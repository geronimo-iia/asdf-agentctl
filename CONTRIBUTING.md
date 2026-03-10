# Contributing

Thanks for your interest in contributing to asdf-agentctl! 

## Development

### Prerequisites

- [asdf](https://asdf-vm.com) installed
- `bash`, `curl`, `tar`, and POSIX utilities
- `git` for version control

### Setup

1. Fork and clone the repository
2. Make your changes
3. Test your changes locally

### Testing

Run the basic test:

```bash
./test.sh
```

Test the plugin with asdf:

```bash
# Add plugin locally
asdf plugin add agentctl /path/to/your/asdf-agentctl

# Test installation
asdf install agentctl latest
asdf list agentctl
```

### Code Style

- Use `shellcheck` for bash script linting
- Follow existing code patterns
- Keep scripts simple and focused

### Pull Requests

1. Create a feature branch from `main`
2. Make your changes with clear commit messages
3. Test your changes
4. Submit a pull request with description of changes

### Reporting Issues

- Use GitHub issues for bug reports and feature requests
- Include steps to reproduce for bugs
- Check existing issues before creating new ones

## Release Process

Releases are tagged following [semantic versioning](https://semver.org/).

## Questions?

Feel free to open an issue for questions or discussion!