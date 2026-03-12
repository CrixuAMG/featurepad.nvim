# featurepad.nvim

Feature-first thinking inside Neovim.

Design, document and explore software features using Markdown, without leaving your editor.

## Features

- Create feature documents with a single command
- Per-project or global storage paths
- Global and project-specific templates with variable substitution
- Built-in feature list with split/tab support
- Zero dependencies

## Requirements

- Neovim >= 0.9

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "crixuamg/featurepad.nvim",
  config = function()
    require("featurepad").setup({
      base_dir = "~/features",
    })
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "crixuamg/featurepad.nvim",
  config = function()
    require("featurepad").setup()
  end,
}
```

### Manual

Clone the repository and add it to your `runtimepath`:

```lua
vim.opt.rtp:prepend("~/.config/custom-plugins/featurepad.nvim")
```

## Configuration

Call `setup()` to configure the plugin. All options are optional.

```lua
require("featurepad").setup({
  -- Directory where feature documents are stored (default: "~/features")
  base_dir = "~/features",

  -- Name of the default template to use (default: "default")
  -- Corresponds to a file at ~/.config/nvim/featurepad/templates/<name>.md
  default_template = "default",
})
```

### Default configuration

| Option             | Default        | Description                              |
| ------------------ | -------------- | ---------------------------------------- |
| `base_dir`         | `~/features`   | Global directory for feature documents   |
| `default_template` | `"default"`    | Template to use when creating a document |

## Usage

### Commands

| Command                    | Description                                         |
| -------------------------- | --------------------------------------------------- |
| `:FeatureNew`              | Create a new feature document titled `new-feature`  |
| `:FeatureNew <title>`      | Create a new feature document with the given title  |
| `:FeatureList`             | Open the interactive feature list                   |

Example:

```
:FeatureNew user authentication
```

This creates a file like `~/features/2026-03-12-user-authentication.md` and opens it.

### Feature list keybindings

| Key       | Action                                      |
| --------- | ------------------------------------------- |
| `<CR>`    | Open the feature under the cursor           |
| `<C-v>`   | Open in a vertical split                    |
| `<C-x>`   | Open in a horizontal split                  |
| `<C-t>`   | Open in a new tab                           |
| `n`       | Create a new feature (prompts for a title)  |
| `q`       | Close the list                              |

## Templates

Templates are Markdown files stored in `~/.config/nvim/featurepad/templates/`.

### Creating a template

Create a file at `~/.config/nvim/featurepad/templates/default.md`:

```markdown
# {{title}}

**Date:** {{date}}

## Overview

## Acceptance criteria

- [ ]

## Notes
```

### Available variables

| Variable    | Description                    |
| ----------- | ------------------------------ |
| `{{title}}` | The feature title as provided  |
| `{{date}}`  | The creation date (YYYY-MM-DD) |

If no template file is found, featurepad falls back to `# {{title}}`.

## Per-project configuration

Place a `.nvim/featurepad.lua` file in your project root to override settings for that project:

```lua
-- .nvim/featurepad.lua
return {
  -- Store features inside the project instead of the global directory
  target_dir = "docs/features",

  -- Use a project-specific template
  default_template = "project",
}
```

The `target_dir` key takes precedence over `base_dir` when set. A corresponding template would live at `~/.config/nvim/featurepad/templates/project.md`.

## License

MIT — see [LICENCE.md](LICENCE.md)
