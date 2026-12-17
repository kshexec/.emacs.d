;;; init-editing.el --- Editor config -*- lexical-binding: t; -*-

;;; Code:
;; General purpose config to make editing more peaceful
(setq inhibit-startup-screen t
      message-log-max 2000
      show-paren-style 'expression
      ns-pop-up-frames nil
      global-auto-revert-non-file-buffers t)
(size-indication-mode 1)
(column-number-mode 1)
(delete-selection-mode 0)
(transient-mark-mode 0)
(global-auto-revert-mode 1)
(setq-default indent-tabs-mode nil
              tab-width 4)

;;Set backup dir
(setq auto-save-directory-fallback "~/.saves")
(setq backup-directory-alist `(("." . "~/.saves")))
(setq backup-by-copying t)
(setq delete-old-versions t
      kept-new-versions 6
      kept-old-versions 2
      version-control t)

;; Tree-sitter modes, fetching grammars when needed (Emacs 31)
(setq treesit-auto-install-grammar 'ask
      treesit-enabled-modes t)

;; Show column number and line number
(use-package display-line-numbers
  :defer t
  :hook ((text-mode prog-mode) . display-line-numbers-mode))
(column-number-mode 1)

;; Fira Code ligatures
(use-package ligature
  :ensure t
  :config
  (ligature-set-ligatures
   'prog-mode
   '("->" "<-" "=>" "==" "===" "!=" "!==" ">=" "<=" "&&" "||" "::" ":="
     "++" "--" "//" "/*" "*/" "..."))
  (global-ligature-mode 1))

;; Show current function/class
(use-package which-func
  :defer t
  :hook (prog-mode . which-function-mode))

;; Turn on spell check
(use-package jinx
  :ensure t
  :defer t
  :custom (jinx-languages "en_AU")
  :hook (after-init . global-jinx-mode)
  :bind (("M-$" . jinx-correct)
         ("C-M-$" . jinx-languages)))

;; Clenup whitespaces
(use-package whitespace-cleanup-mode
  :ensure t
  :defer t
  :hook (after-init . global-whitespace-cleanup-mode))

;; Rainbow delimiters - Match parens
(use-package rainbow-delimiters
  :ensure t
  :defer t
  :hook (prog-mode . rainbow-delimiters-mode)
  :config
  (setq show-paren-style 'expression))

(use-package indent-bars
  :ensure t
  :defer t
  :hook (prog-mode . indent-bars-mode))

;; Volatile highlights- visual feedback for operations (example: undo)
(use-package volatile-highlights
  :ensure t
  :defer t
  :hook (after-init . volatile-highlights-mode))

;; Symbol highlighting
(use-package symbol-overlay
  :ensure t
  :defer t
  :hook (prog-mode . (lambda ()
                       (symbol-overlay-mode)
                       (setq symbol-overlay-scope t))))

;; Undo-redo keybindings
(use-package undo-fu
  :ensure t
  :defer t
  :bind (("C--" . undo-fu-only-undo)
         ("M--" . undo-fu-only-redo)))

(use-package undo-fu-session
  :ensure t
  :defer t
  :hook (after-init . global-undo-fu-session-mode))

;; Dim unfocused windows
(use-package dimmer
  :ensure t
  :config
  (setq dimmer-adjustment-mode :foreground
        dimmer-fraction 0.5
        dimmer-watch-frame-focus-events nil)
  (dimmer-configure-posframe)
  (dimmer-configure-magit)
  :hook (after-init . dimmer-mode))

;; Format on save, without moving point
(use-package apheleia
  :ensure t
  :hook (after-init . apheleia-global-mode))

;; wgrep - Edit and save grep buffers
(use-package wgrep
  :ensure t
  :defer t)

;; Delete a word backwards without adding it to the kill ring
(defun my/backward-delete-word (arg)
  "Delete ARG words backwards."
  (interactive "p")
  (delete-region (point) (progn (backward-word arg) (point))))

(global-set-key (kbd "M-DEL") #'my/backward-delete-word)
(global-set-key (kbd "M-;") #'comment-or-uncomment-region)
(global-set-key (kbd "s-=") #'global-text-scale-adjust)
(global-set-key (kbd "s--") #'global-text-scale-adjust)
(global-set-key (kbd "s-0") #'global-text-scale-adjust)

;; Flymake
(add-to-list 'display-buffer-alist
             '("\\`\\*Flymake diagnostics"
               (display-buffer-in-side-window)
               (side . bottom)
               (window-height . 0.2)))

(defun my/flymake-list-errors-only-when-errors ()
  "Show the Flymake list if there are diagnostics, otherwise close it."
  (when (bound-and-true-p flymake-mode)
    (if (flymake-diagnostics)
        (save-selected-window (flymake-show-buffer-diagnostics))
      (dolist (win (window-list))
        (when (string-prefix-p "*Flymake diagnostics"
                               (buffer-name (window-buffer win)))
          (quit-window nil win))))))

(defun my/flymake-check-on-save ()
  "Update the error list now, and again after a second."
  (my/flymake-list-errors-only-when-errors)
  (let ((buf (current-buffer)))
    (run-with-timer
     1 nil
     (lambda ()
       (when (eq buf (window-buffer (selected-window)))
         (with-current-buffer buf
           (my/flymake-list-errors-only-when-errors)))))))

(defun my/flymake-setup ()
  "Turn on Flymake and check on save, in this buffer only."
  (flymake-mode 1)
  (add-hook 'before-save-hook #'my/flymake-check-on-save nil t))

(use-package flymake
  :hook (prog-mode . my/flymake-setup)
  :bind (:map flymake-mode-map
              ("C-c ! l" . flymake-show-buffer-diagnostics)
              ("C-c ! n" . flymake-goto-next-error)
              ("C-c ! p" . flymake-goto-prev-error)))

(add-hook 'after-save-hook #'my/show-errors-after-save)

(provide 'init-editing)
;;; init-editing.el ends here
