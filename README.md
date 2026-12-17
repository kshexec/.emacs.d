# .emacs.d

Emacs 31, mainly for Go and Python.

## Prerequisites

```sh
brew install enchant pkgconf cmake libvterm ripgrep direnv basedpyright ruff go node
go install golang.org/x/tools/gopls@latest
go install golang.org/x/tools/cmd/goimports@latest
npm install -g typescript-language-server typescript prettier
```

Also install Emacs and the Fira Code font. Put `$(go env GOPATH)/bin` on your `PATH`.

On first launch, run `M-x package-refresh-contents`, restart, then run
`M-x nerd-icons-install-fonts`.
