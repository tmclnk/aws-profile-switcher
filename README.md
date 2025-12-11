# AWS Profile Switcher

Simple shell functions for AWS CLI profile management. Reads your `~/.aws/config` and lets you list and switch between profiles.

Both Bash and ZSH are supported with identical functionality.

## ZSH

**File:** `zsh/aws-profile-switcher.zsh`

### Commands

- `aws-profile` - list all profiles (current profile highlighted with `*`)
- `aws-profile <name>` - switch to the specified profile
- `aws-profile clear` - unset `AWS_PROFILE` env var

Tab completion is supported for profile names.

### Requirements

- `~/.aws/config` with named profiles (e.g., `[profile my-profile]`)

### Installation

**Oh My ZSH:**

```sh
cp zsh/aws-profile-switcher.zsh ~/.oh-my-zsh/custom/
```

**Vanilla ZSH:**

```sh
mkdir -p ~/.zsh/functions
cp zsh/aws-profile-switcher.zsh ~/.zsh/functions/
```

Add to `~/.zshrc`:

```sh
source ~/.zsh/functions/aws-profile-switcher.zsh
```

## Bash

**File:** `bash/aws-profile.bash`

### Commands

- `aws-profile` - list all profiles (current profile highlighted with `*`)
- `aws-profile <name>` - switch to the specified profile
- `aws-profile clear` - unset `AWS_PROFILE` env var

Tab completion is supported for profile names.

### Requirements

- `~/.aws/config` with named profiles

### Installation

Add to `~/.bashrc` or `~/.bash_profile`:

```sh
source /path/to/aws-profile.bash
```