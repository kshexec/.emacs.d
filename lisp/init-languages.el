;;; init-python.el --- Per-language config  -*- lexical-binding: t; -*-

;;; Code:
;; Language server client and diagnostics (both built in)
(use-package eglot
  :ensure nil
  :defer 1        ; load after 1s idle, not on the first file
  :bind (:map eglot-mode-map
              ("C-c ." . xref-find-definitions)
              ("C-c ," . xref-go-back)
              ("C-c r" . eglot-rename)
              ("C-c a" . eglot-code-actions)
              ("C-c e" . consult-flymake)))

(setq-default eglot-workspace-configuration
              '(:gopls
                (:staticcheck t)
                :basedpyright
                (:analysis
                 (:typeCheckingMode
                  "standard"
                  :diagnosticSeverityOverrides
                  (:reportOptionalMemberAccess "none")))))

(use-package envrc
  :ensure t
  :hook (after-init . envrc-global-mode))

;;;; Python
;; Finds each project's virtualenv. The -10 runs it before Eglot.
(use-package pet
  :ensure t
  :init (add-hook 'python-base-mode-hook #'pet-mode -10))

(add-hook 'python-base-mode-hook #'eglot-ensure)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode)
                 . ("basedpyright-langserver" "--stdio"))))

;; Sort imports, then format
(with-eval-after-load 'apheleia
  (setf (alist-get 'python-ts-mode apheleia-mode-alist)
        '(ruff-isort ruff)))

;;;;Go
(add-hook 'go-ts-mode-hook #'eglot-ensure)
(setq go-ts-mode-indent-offset 4)

;; goimports formats and fixes imports
(with-eval-after-load 'apheleia
  (setf (alist-get 'go-ts-mode apheleia-mode-alist) 'goimports))

;; Local playground
(use-package go-playground
  :ensure t
  :defer t
  :commands go-playground)

;;;; JavaScript, TypeScript, React
(dolist (hook '(js-ts-mode-hook tsx-ts-mode-hook typescript-ts-mode-hook))
  (add-hook hook #'eglot-ensure))

;;;; YAML with Jinja (Home Assistant, Swagger)
(use-package yaml-mode
  :ensure t
  :defer t)

(use-package jinja2-mode
  :ensure t
  :defer t)

(use-package polymode
  :ensure t
  :mode ("\\.ya?ml\\'" . poly-yaml-jinja2-mode)
  :config
  (define-hostmode poly-yaml-hostmode
    :mode 'yaml-mode)
  (define-innermode poly-jinja2-yaml-innermode
    :mode 'jinja2-mode
    :head-matcher "{[%{#][+-]?"
    :tail-matcher "[+-]?[%}#]}"
    :head-mode 'body
    :tail-mode 'body)
  (define-polymode poly-yaml-jinja2-mode
    :hostmode 'poly-yaml-hostmode
    :innermodes '(poly-jinja2-yaml-innermode))
  ;; Don't let format-on-save rewrite templates
  (add-hook 'poly-yaml-jinja2-mode-hook
            (lambda () (setq-local apheleia-inhibit t))))

(provide 'init-languages)
;;; init-languages.el ends here
