# featurepad.nvim

Feature-first thinking inside Neovim.

Design, document and explore software features using Markdown and flow diagrams,
without leaving your editor.

## Features

- Create feature documents with one command
- Per-project or global storage paths
- Global and project-specific templates
- Built-in feature list with split / tab support
- Zero dependencies

## Installation

### lazy.nvim

```lua
{
  "crixuamg/featurepad.nvim",
  config = function()
    require("featurepad").setup({
      base_dir = "~/features",
    })
  end
}

