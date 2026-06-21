(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(setq ring-bell-function 'ignore)

;; Add MELPA if it's not already there
(unless (assoc "melpa" package-archives)
  (add-to-list 'package-archives
               '("melpa" . "https://melpa.org/packages/") t))

;; Ensure use-package is installed
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)

;;(use-package zenburn-theme
;;  :config
;;  (load-theme 'zenburn t))

(use-package powerline
  :ensure t
  :config
  (powerline-default-theme))

(use-package monokai-theme
  :ensure t
  :config
  (load-theme 'monokai t))

;; Install & enable Evil
(use-package evil
  :ensure t
  :config
  (evil-mode 1))

;; which-key: show a helpful popup of possible keybindings
(use-package which-key
  :ensure t
  :init
  (which-key-mode)
  :config
  (setq which-key-idle-delay 0.3          ;; how quickly the menu appears
        which-key-separator " → "
        which-key-max-description-length 32))

;; Vertico, Orderless, Consult stack
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package consult
  :ensure t)

;; Define Space as leader (works in normal/visual/emacs states)
(use-package general :ensure t)
(general-create-definer my/leader-keys
    :states '(normal visual emacs)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "M-SPC") ;; optional leader in non-evil contexts

;; Leader bindings + which-key labels
(my/leader-keys
  "p" '(consult-find     :which-key "find file")
  "s" '(consult-line     :which-key "search in buffer")
  "f" '(consult-ripgrep  :which-key "ripgrep in dir"))

;; (Optional) give the top-level leader a name in which-key
(which-key-add-keymap-based-replacements
  (current-global-map)
  "SPC" "Leader")

(load "/home/darkvain/emacs-pkg/odin-mode/odin-mode.el")

(use-package zig-mode
  :ensure t)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(powerline monokai-theme zig-mode general consult orderless vertico which-key evil)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
