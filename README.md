# asdf-agentctl

[![Build](https://github.com/geronimo-iia/asdf-agentctl/actions/workflows/build.yml/badge.svg)](https://github.com/geronimo-iia/asdf-agentctl/actions/workflows/build.yml) [![Lint](https://github.com/geronimo-iia/asdf-agentctl/actions/workflows/lint.yml/badge.svg)](https://github.com/geronimo-iia/asdf-agentctl/actions/workflows/lint.yml)

[agentctl](https://github.com/geronimo-iia/agentctl) plugin for the [asdf version manager](https://asdf-vm.com).

## Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

## Dependencies

- `bash`, `curl`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).

## Install

Plugin:

```shell
asdf plugin add agentctl https://github.com/geronimo-iia/asdf-agentctl.git
```

agentctl:

```shell
# Show all installable versions
asdf list-all agentctl

# Install specific version
asdf install agentctl latest

# Set a version globally (on your ~/.tool-versions file)
asdf global agentctl latest

# Now agentctl commands are available
agentctl --version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to install & manage versions.

## Contributing

Contributions of any kind welcome! See the [contributing guide](CONTRIBUTING.md).

[Thanks goes to these contributors](https://github.com/geronimo-iia/asdf-agentctl/graphs/contributors)!

## License

See [LICENSE](LICENSE) © [Jerome Guibert](https://github.com/geronimo-iia/)