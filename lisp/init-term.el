;;; init-term.el --- Terminal config -*- lexical-binding: t; -*-

;;; Code:
;; Drop-down terminals show at the top of the frame
(add-to-list 'display-buffer-alist
             '("\\`\\*visor: "
               (display-buffer-in-side-window)
               (side . bottom)
               (window-height . 0.4)))

(defun my/vterm-visor ()
  "Show or hide the drop-down terminal for the current project.
Outside a project, use a terminal in the home directory."
  (interactive)
  (let* ((project (project-current))
         (root (if project (project-root project) "~/"))
         (name (format "*visor: %s*" (abbreviate-file-name root)))
         (win (seq-find (lambda (w)
                          (string-prefix-p "*visor: "
                                           (buffer-name (window-buffer w))))
                        (window-list))))
    (cond
     ;; Hide it if we're in it, or it already shows this project
     ((and win (or (eq win (selected-window))
                   (equal (buffer-name (window-buffer win)) name)))
      (delete-window win))
     ;; Bring back this project's existing terminal
     ((get-buffer name)
      (pop-to-buffer name))
     ;; Start a new one at the project root
     (t
      (let ((default-directory root))
        (vterm name))
      ;; Stop the shell renaming the buffer, so we can find it again
      (setq-local vterm-buffer-name-string nil)))))

(use-package vterm
  :ensure t
  :init
  (setq vterm-module-cmake-args "-DUSE_SYSTEM_LIBVTERM=yes")
  :bind (("s-`" . my/vterm-visor)
         ("s-~" . vterm)
         :map vterm-mode-map
         ;; Let the shell delete the word, not Emacs
         ("M-DEL" . vterm-send-meta-backspace)
         ("<M-backspace>" . vterm-send-meta-backspace)
         ("s-<right>" . multi-vterm-next)
         ("s-<left>" . multi-vterm-prev)))

;; Extra and per-project terminals
(use-package multi-vterm
  :ensure t
  :bind ("C-c t" . multi-vterm-project))

(provide 'init-term)
;;; init-term.el ends here
