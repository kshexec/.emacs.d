;;; init.el --- User init file -*- lexical-binding: t; -*-

;;; Code:
(prefer-coding-system 'utf-8)

(setq load-prefer-newer t                  ; never load a stale .elc
      read-process-output-max (* 3 1024 1024) ; helps Eglot
      custom-file (locate-user-emacs-file "init-custom.el")) ; set custom file

(when (eq system-type 'darwin)
  (setq mac-option-modifier 'meta))

;; Suppress redefinition warnings
;; (setq ad-redefinition-action 'accept)

;; All the init-*.el files live here
(add-to-list 'load-path (locate-user-emacs-file "lisp"))

(require 'package)
;; Packages: GNU and NonGNU ELPA are there by default, so just add MELPA.
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

;; Garbage collect when idle instead of mid-typing
(use-package gcmh
  :ensure t
  :init (gcmh-mode 1))

;; GUI and daemon sessions don't inherit the shell's environment
(use-package exec-path-from-shell
  :ensure t
  :if (or (memq window-system '(mac ns)) (daemonp))
  :config
  (dolist (var '("GOPATH" "GOROOT" "PYTHONPATH" "LC_TYPE" "LC_ALL" "LANG"
                 "SSH_AGENT_PID" "SSH_AUTH_SOCK" "SHELL"))
    (add-to-list 'exec-path-from-shell-variables var))
  (exec-path-from-shell-initialize))

;; Bring new emacsclient frames to the front
(add-hook 'server-after-make-frame-hook
          (lambda ()
            (when (display-graphic-p)
              (select-frame-set-input-focus (selected-frame)))))

;; Built-in conveniences
(which-key-mode 1)   ; shows what can follow a prefix
(repeat-mode 1)      ; e.g. C-x o o o
(winner-mode 1)      ; C-c <left> undoes window layout changes

;; Project scoping
(use-package project
  :bind-keymap ("C-c p" . project-prefix-map)
  :bind (("C-x f"     . project-find-file)
         ("M-s"       . consult-ripgrep)
         ("s-<right>" . next-buffer)
         ("s-<left>"  . previous-buffer))
  :custom
  (project-vc-extra-root-markers '("go.mod" "pyproject.toml"))
  (project-mode-line t))

;; Remote file editing
(use-package tramp
  :defer t
  :custom
  (tramp-default-method "ssh")
  (tramp-save-ad-hoc-proxies t))    ; remember multi-hop routes

(require 'init-completion)
(require 'init-editing)
(require 'init-languages)
(require 'init-magit)
(require 'init-term)
(require 'init-org)
(require 'init-appearance)

;; Unbind C-z for daemon frames
(if (daemonp)
    (global-unset-key (kbd "C-z")))

(load custom-file :noerror)

(provide 'init)
;;; init.el ends here
