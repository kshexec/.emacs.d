;;; early-init.el --- Runs before packages and the first frame -*- lexical-binding: t; -*-

;; No garbage collection during startup; gcmh takes over in init.el
(setq gc-cons-threshold most-positive-fixnum)

;; Skip file handlers while loading.
(defvar my/file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)
(add-hook 'emacs-startup-hook
          (lambda ()
            ;; Merge, in case something registered a handler during startup
            (setq file-name-handler-alist
                  (delete-dups (append file-name-handler-alist
                                       my/file-name-handler-alist)))))

;; Frame settings go here to avoid a resize or colour flash
(add-to-list 'default-frame-alist '(fullscreen . maximized))
(when (eq system-type 'darwin)
  (add-to-list 'default-frame-alist '(ns-appearance . dark))
  (add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
  (add-to-list 'default-frame-alist '(font . "Fira Code Retina")))

;; Start dark (doom-vibrant colours) and without bars
(dolist (param '((background-color . "#242730")
                 (foreground-color . "#bbc2cf")
                 (menu-bar-lines . 0)
                 (tool-bar-lines . 0)
                 (vertical-scroll-bars . nil)))
  (add-to-list 'default-frame-alist param))

;;; early-init.el ends here
