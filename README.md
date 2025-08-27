# Ggez Template

[![License](https://img.shields.io/badge/License-BSD_3--Clause-blue.svg)](https://opensource.org/licenses/BSD-3-Clause)
[![GitHub Release](https://img.shields.io/github/v/release/hayesHowYaDoin/ggez_template)](https://github.com/hayesHowYaDoin/ggez_template/releases)
[![CI](https://github.com/hayesHowYaDoin/ggez_template/actions/workflows/ci.yml/badge.svg?event=push)](https://github.com/hayesHowYaDoin/ggez_template/actions/workflows/ci.yml)

This template serves as the simplest possible starting point for a [ggez][1]
project.

## Development

The following sections outline the process for setting up the and using the
development environment.

### Prerequisites

The following instructions assume that [nix][2], [direnv][3], and [git][4] are
installed on the host computer.

### Setting Up The Development Environment

1) Clone the repository onto the host computer with the following command:

   ```bash
   git clone https://github.com/hayesHowYaDoin/pokedex.git
   ```

2) Navigate into the repository and un-block .envrc:

   ```bash
   direnv allow
   ```

And... that's it!

### Drivers

When running the application, you may find that you get an unexpected failure
relating to OpenGL. This is all but guaranteed to occur on non-NixOS hosts.

The best way I've found to get around this issue is [nixGL][5]. Follow the
instructions on in the project's README.md to install nixGL, then prefix all
just commands in the following section with `nixGL`.

If errors relating to missing drivers or .so files exist, put in an issue!

### Commands

Most useful commands have been added to the justfile in the root of this
project. This allows for a clean, unified method of executing commands across
multiple utilities.

These commands are as follows:

```bash
just default .......... Lists all available commands
just pre-commit ....... Runs pre-commit hooks on all files
just lint ............. Runs linters
just test ............. Runs unit tests
just build ............ Builds the application
just watch ............ Runs persistant background code checker
just run .............. Runs the application
```

[1]: https://github.com/ggez/ggez/
[2]: https://docs.determinate.systems/determinate-nix/
[3]: https://direnv.net/
[4]: https://git-scm.com/
[5]: https://github.com/nix-community/nixGL
