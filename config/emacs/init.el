
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode -1)
(setq inhibit-startup-screen t
      inhibit-startup-echo-area-message t
      ring-bell-function 'ignore
      use-short-answers t
      frame-resize-pixelwise t)

(set-face-attribute 'default nil :family "Terminus" :height 130 :weight 'normal)
(set-face-attribute 'fixed-pitch nil :family "Terminus" :height 130)

(load-theme 'modus-operandi t)

(custom-set-faces
 '(default ((t (:background "#fff0f5" :foreground "#2b0918"))))
 '(fringe ((t (:background "#f4c2d7" :foreground "#7a3b58"))))
 '(line-number ((t (:background "#f4c2d7" :foreground "#7a3b58"))))
 '(line-number-current-line ((t (:background "#c71585" :foreground "#ffffff" :weight bold))))
 '(mode-line ((t (:background "#c71585" :foreground "#ffffff"
                  :box (:line-width 2 :style released-button)))))
 '(mode-line-inactive ((t (:background "#f4c2d7" :foreground "#2b0918"
                           :box (:line-width 2 :style released-button)))))
 '(region ((t (:background "#c71585" :foreground "#ffffff"))))
 '(cursor ((t (:background "#c71585"))))
 '(vertical-border ((t (:foreground "#7a3b58")))))

(global-display-line-numbers-mode 1)
(column-number-mode 1)
(show-paren-mode 1)
(setq show-paren-delay 0)

(let ((backup-dir (expand-file-name "backups/" user-emacs-directory))
      (autosave-dir (expand-file-name "auto-saves/" user-emacs-directory)))
  (make-directory backup-dir t)
  (make-directory autosave-dir t)
  (setq backup-directory-alist `(("." . ,backup-dir))
        auto-save-file-name-transforms `((".*" ,autosave-dir t))
        create-lockfiles nil))

(when (fboundp 'vertico-mode)
  (vertico-mode 1))
(when (fboundp 'marginalia-mode)
  (marginalia-mode 1))
(when (locate-library "orderless")
  (setq completion-styles '(orderless basic)
        completion-category-overrides '((file (styles basic partial-completion)))))
(when (fboundp 'which-key-mode)
  (which-key-mode 1))

(require 'nix-mode nil t)
(require 'kdl-mode nil t)
(global-set-key (kbd "C-x g") 'magit-status)
