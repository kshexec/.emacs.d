;;; init-org.el --- Org related config -*- lexical-binding: t; -*-
;;
;; Author:  Kiran Shenoy
;; URL:     https://github.com/kshexec/.emacs.d/
;;
;;; Commentary:
;;
;; This package contains all of the org related config.
;;
;;;

;;; Code:
(use-package org
  :ensure nil
  :defer t
  :config
  (setq org-startup-indented 'f)
  (setq org-directory "~/orgfiles")
  (setq org-agenda-files
      (append
       (file-expand-wildcards "~/orgfiles/*.org")))
  (setq org-special-ctrl-a/e 't)
  (setq org-default-notes-file (concat org-directory "/notes.org"))
  (setq org-src-fontify-natively 't)
  (setq org-src-tab-acts-natively t)
  (setq org-src-window-setup 'current-window)
  (setq org-todo-keywords
        '((sequence "TODO" "DOING" "BLOCKED" "REVIEW" "|" "DONE" "ARCHIVED")))
  (setq org-todo-keyword-faces
        '(("TODO" . "LightGreen")
          ("DOING" . "Yellow")
          ("BLOCKED" . "Red")
          ("REVIEW" . "Cyan")
          ("DONE" . "LightGrey")
          ("ARCHIVED" .  "DarkGrey")))
  (setq org-highest-priority ?A
        org-lowest-priority ?D
        org-default-priority ?C)
  (defun insert-zero-width-space ()
    (interactive)
    (insert-char ?\u200B)) ;; code for ZERO WIDTH SPACE
  :bind
  ("C-c a" . org-agenda)
  ("C-x 8 s" . insert-zero-width-space))

(use-package org-bullets
  :ensure t
  :config
  (setq org-bullets-bullet-list '("∙"))
  :hook
  (org-mode . org-bullets-mode))

(use-package plantuml-mode
  :ensure t
  :defer t
  :after org
  :config
  (setq org-plantuml-jar-path (expand-file-name "~/.emacs.d/bin/plantuml.jar"))
  (add-to-list 'org-src-lang-modes '("plantuml" . plantuml))
  (org-babel-do-load-languages 'org-babel-load-languages '((plantuml . t))))

(message "Loaded init-org.el")
(provide 'init-org)
;;; init-org.el ends here
