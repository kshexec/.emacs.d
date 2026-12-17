;;; init-org.el --- Org config -*- lexical-binding: t; -*-

;;; Code:
(use-package org
  :bind (("C-c a" . org-agenda)
         ("C-c c" . org-capture))
  :custom
  (org-directory "~/orgfiles")
  (org-default-notes-file "~/orgfiles/notes.org")
  (org-agenda-files '("~/orgfiles"))
  (org-startup-indented t)
  (org-special-ctrl-a/e t)
  (org-src-window-setup 'current-window)
  (org-log-done 'time)
  (org-todo-keywords
   '((sequence "TODO" "DOING" "BLOCKED" "REVIEW" "|" "DONE" "ARCHIVED")))
  (org-priority-highest ?A)
  (org-priority-lowest ?D)
  (org-priority-default ?C)
  (org-capture-templates
   '(("t" "Todo" entry (file+headline "" "Tasks") "* TODO %?\n%U")
     ("n" "Note" entry (file+headline "" "Notes") "* %?\n%U"))))

(use-package org-modern
  :ensure t
  :hook ((org-mode . org-modern-mode)
         (org-agenda-finalize . org-modern-agenda))
  :custom
  (org-modern-todo-faces
   '(("TODO"     :background "LightGreen" :foreground "black")
     ("DOING"    :background "Yellow"     :foreground "black")
     ("BLOCKED"  :background "Red"        :foreground "white")
     ("REVIEW"   :background "Cyan"       :foreground "black")
     ("DONE"     :background "LightGrey"  :foreground "black")
     ("ARCHIVED" :background "DarkGrey"   :foreground "black"))))

(provide 'init-org)
;;; init-org.el ends here
