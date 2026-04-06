# Comment Toggle

A Vim plugin to comment or uncomment lines or blocks of code,
automatically detecting the correct style based on the `filetype`.

## Features
- Supports both line comments (`//`, `#`, `--`) and block comments (`/* ... */`, `--[[ ... ]]`, `""" ... """`).
- Automatically toggles between commenting and uncommenting.
- Supports multiple programming languages.

## Installation

Using [vim-plug](https://github.com/junegunn/vim-plug):

```vim
call plug#begin()
    Plug 'diasculengadaniel/comment-toggle.vim'
call plug#end()
