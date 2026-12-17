;;; init-magit.el --- Magit related config -*- lexical-binding: t; -*-

;;; Code:
;; Magit config
(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status)
  :custom
  ;; Status takes the whole frame; q restores the previous windows
  (magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1)
  (magit-bury-buffer-function #'magit-restore-window-configuration)
  :custom-face
  (magit-diff-hunk-heading ((t (:foreground "white"))))
  (magit-diff-hunk-heading-highlight ((t (:foreground "white" :background "grey10"))))
  (magit-diff-removed ((t (:background "black"))))
  (magit-diff-removed-highlight ((t (:background "black")))))

;; Change indicators in the fringe
(use-package diff-hl
  :ensure t
  :config
  (fringe-mode '(4 . 8))
  :bind (("M-n" . diff-hl-next-hunk)
         ("M-p" . diff-hl-previous-hunk))
  :hook (magit-post-refresh . diff-hl-magit-post-refresh)
  :init (global-diff-hl-mode 1))

(provide 'init-magit)
;;; init-magit.el ends here
