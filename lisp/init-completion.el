;;; init-completion.el --- Completion config -*- lexical-binding: t; -*-

;;; Code:
;; History
(use-package savehist
  :hook (after-init . savehist-mode)
  :config
  (setq savehist-additional-variables
        '(kill-ring search-ring regexp-search-ring register-alist)))

(use-package saveplace
  :hook (after-init . save-place-mode))

(use-package recentf
  :defer t
  :config
  (setq recentf-max-saved-items 500)
  (setq recentf-max-menu-items 60)
  :hook (after-init . recentf-mode))

;; Minibuffer completion
(use-package vertico
  :ensure t
  :defer t
  :hook (after-init . vertico-mode))

;; Makes DEL and RET behave sensibly when browsing directories
(use-package vertico-directory
  :ensure nil
  :defer t
  :after vertico
  :bind (:map vertico-map
              ("RET" . vertico-directory-enter)
              ("DEL" . vertico-directory-delete-char)))

(use-package vertico-posframe
  :ensure t
  :defer t
  :after vertico
  :config
  (setq vertico-posframe-border-width 2)
  :hook (vertico-mode . vertico-posframe-mode))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package marginalia
  :ensure t
  :defer t
  :hook (after-init . marginalia-mode))

(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (nerd-icons-completion-mode)
  :hook ((marginalia-mode . nerd-icons-completion-marginalia-setup)))

(use-package consult
  :ensure t
  :defer t
  :bind (("C-s"   . consult-line)
         ("C-x b" . consult-buffer)
         ("M-y"   . consult-yank-pop))
  :config
  ;; Hide *special* buffers, as ivy-ignore-buffers did
  (add-to-list 'consult-buffer-filter "\\`\\*"))

;; In-buffer completion
(use-package corfu
  :ensure t
  :defer t
  :config
  (setq corfu-auto t
        corfu-auto-delay 0.3
        corfu-auto-prefix 3
        corfu-count 20)
  :hook ((after-init . global-corfu-mode)
         (after-init . corfu-history-mode)
         (after-init . corfu-popupinfo-mode)))

;; C-.: act on the thing at point
;; C-c C-e: export minibuffer results to a buffer
;; (how ripgrep results get into wgrep)
(use-package embark
  :ensure t
  :bind (("C-." . embark-act)
         :map minibuffer-local-map
         ("C-c C-e" . embark-export)))

(use-package embark-consult
  :ensure t
  :after (embark consult))

(provide 'init-completion)
;;; init-completion.el ends here
