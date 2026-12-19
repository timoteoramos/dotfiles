.PHONY: git nodejs test-fonts vim zsh

git:
	mkdir -p ~/.config/lazygit
	touch ~/.config/lazygit/config.yml
	touch ~/.gitignore_global
	git config --global core.excludesFile ~/.gitignore_global
	git config --global core.pager delta
	git config --global delta.navigate true
	git config --global init.defaultBranch master
	git config --global interactive.diffFilter 'delta --color-only'
	git config --global merge.conflictStyle zdiff3
	git config --global pager.diff 'delta tui'
	git config --global pager.log 'delta tui'
	git config --global pager.show 'delta tui'
	git config --global pull.rebase true

nodejs:
	npm config set prefix '~/.local/'

test-fonts:
	curl "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/refs/heads/master/bin/scripts/test-fonts.sh" | bash -

vim:
	rm -f ~/.vimrc
	ln -s $(shell pwd)/vim/vimrc ~/.vimrc
	mkdir -p ~/.vim/pack/{dev,ui,utils}/{start,opt}
	if test -d ~/.vim/pack/dev/start/ale; then git -C ~/.vim/pack/dev/start/ale pull; else git clone https://github.com/dense-analysis/ale.git ~/.vim/pack/dev/start/ale; fi
	if test -d ~/.vim/pack/dev/start/vim-fugitive; then git -C ~/.vim/pack/dev/start/vim-fugitive pull; else git clone https://github.com/tpope/vim-fugitive.git ~/.vim/pack/dev/start/vim-fugitive; fi
	if test -d ~/.vim/pack/ui/start/catppuccin; then git -C ~/.vim/pack/ui/start/catppuccin pull; else git clone https://github.com/catppuccin/vim.git ~/.vim/pack/ui/start/catppuccin; fi
	if test -d ~/.vim/pack/ui/start/vim-airline; then git -C ~/.vim/pack/ui/start/vim-airline pull; else git clone https://github.com/vim-airline/vim-airline ~/.vim/pack/ui/start/vim-airline; fi
	if test -d ~/.vim/pack/ui/start/vim-devicons; then git -C ~/.vim/pack/ui/start/vim-devicons pull; else git clone https://github.com/ryanoasis/vim-devicons.git ~/.vim/pack/ui/start/vim-devicons; fi
	if test -d ~/.vim/pack/utils/start/fzf; then git -C ~/.vim/pack/utils/start/fzf pull; else git clone https://github.com/junegunn/fzf.git ~/.vim/pack/utils/start/fzf; fi
	if test -d ~/.vim/pack/utils/start/fzf.vim; then git -C ~/.vim/pack/utils/start/fzf.vim pull; else git clone https://github.com/junegunn/fzf.vim.git ~/.vim/pack/utils/start/fzf.vim; fi
	if test -d ~/.vim/pack/utils/start/vim-floaterm; then git -C ~/.vim/pack/utils/start/vim-floaterm pull; else git clone https://github.com/voldikss/vim-floaterm.git ~/.vim/pack/utils/start/vim-floaterm; fi
	if test -d ~/.vim/pack/utils/start/vim-which-key; then git -C ~/.vim/pack/utils/start/vim-which-key pull; else git clone https://github.com/liuchengxu/vim-which-key.git ~/.vim/pack/utils/start/vim-which-key; fi

zsh:
	rm -f ~/.zshrc
	ln -s $(shell pwd)/zsh/zshrc.sh ~/.zshrc
