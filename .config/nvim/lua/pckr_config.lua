local function bootstrap_pckr()
  local pckr_path = vim.fn.stdpath("data") .. "/pckr/pckr.nvim"

  if not (vim.uv or vim.loop).fs_stat(pckr_path) then
    vim.fn.system({
      'git',
      'clone',
      "--filter=blob:none",
      'https://github.com/lewis6991/pckr.nvim',
      pckr_path
    })
  end

  vim.opt.rtp:prepend(pckr_path)
end

bootstrap_pckr()

local cmd = require('pckr.loader.cmd')

-- Проставляю, чтобы можно было вызывать vim-скрипты через "runtime"
vim.cmd("set runtimepath^=~/.vim runtimepath+=~/.vim/after")
-- Проставляет базовые опции + конфигурация плагинов
vim.cmd("source ~/.vimrc")

-- pckr.add отключает loadplugins, из-за чего не работает
-- загрузка vim-плагинов из ~/.vim/pack/.
-- pckr.add отключает packpath
require('pckr').add{
    -- lsp
    'hrsh7th/vim-vsnip-integ';
    {'prabirshrestha/vim-lsp',
      config = function()
        -- ls.vim выполняет packadd unused
        -- unused лежит в pack/*/opt/
        -- т.к. pckr.add затирает packpath, то значение модифицируем тут
        vim.cmd("set packpath+=~/.vim")
        vim.cmd("runtime ls.vim")
      end,
      requires = {
        'hrsh7th/vim-vsnip',
        'hrsh7th/vim-vsnip-integ'
      }
    };

    -- syntax
    'nvim-treesitter/nvim-treesitter';
    'kana/vim-textobj-user';
    'andyl/vim-textobj-elixir';
    'powerman/vim-plugin-AnsiEsc';
    'edkolev/erlang-motions';
    'gleam-lang/gleam.vim';
    'aklt/plantuml-syntax';
    's3rvac/vim-syntax-redminewiki.git';
    'elixir-editors/vim-elixir';

    --utils
    'kristijanhusak/vim-dadbod-ui';
    'tibabit/vim-templates';
    'tpope/vim-commentary';
    'tpope/vim-dadbod';
    'tpope/vim-fugitive';
    {'hrsh7th/vim-vsnip',
      -- После загрузки плагина проставляем настройки.
      -- vimscript обращается к функциям vsnip#func
      config = function()
        vim.cmd("runtime vsnip.vim")
      end
    };
    {'vimwiki/vimwiki',
      cond = cmd('VimwikiIndex'),
      requires = {
          "mattn/calendar-vim"
      }
    };
    'chentoast/marks.nvim';
    {
      "harrisoncramer/gitlab.nvim",
      requires = {
        "MunifTanjim/nui.nvim",
        "nvim-lua/plenary.nvim",
        "sindrets/diffview.nvim",
        -- Recommended but not required. Better UI for pickers.
        "stevearc/dressing.nvim",
        -- Recommended but not required. Icons in discussion tree.
        "nvim-tree/nvim-web-devicons",
      },
      run = function() require("gitlab.server").build() end, -- Builds the Go binary
      config = function()
        -- We require some global state from diffview
        require("diffview")
        require("gitlab").setup()
      end
    };
    {
      "denialofsandwich/sudo.nvim",
      requires = {
        "MunifTanjim/nui.nvim",
      },
      config = function()
        require("sudo").setup({commands = true})
      end
    };

    -- colorscheme
    'catppuccin/nvim';
    'safv12/andromeda.vim';
    'letorbi/vim-colors-modern-borland';
    'regularhunter/builder-dark.vim';
    'w0ng/vim-hybrid';
    'sainnhe/everforest';
    'projekt0n/caret.nvim';
    'necrogoru/shades-of-purple.nvim';
    'mitander/flume.nvim';
    'rezniqov/soviet.nvim'
}

-- Т.к. colorscheme может вызвать <plug>#foo, то лучше вызвать здесь
vim.cmd("runtime colorscheme/colorscheme.vim")

