;;; init-appearance.el --- Theme and modeline -*- lexical-binding: t; -*-

;;; Code:
;; Doom themes
(use-package doom-themes
  :ensure t
  :demand t
  :custom
  (doom-themes-enable-bold t)
  (doom-themes-enable-italic t)
  :config
  (load-theme 'doom-vibrant t)
  (doom-themes-visual-bell-config)   ; flash the modeline on errors
  (doom-themes-org-config))

(global-hl-line-mode 1)
(setq-default cursor-type '(bar . 2))

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :custom
  (doom-modeline-buffer-file-name-style 'relative-to-project))

;; For moments of whimsy
(use-package nyan-mode
  :ensure t
  :defer t
  :commands nyan-mode)

(provide 'init-appearance)
;;; init-appearance.el ends here
