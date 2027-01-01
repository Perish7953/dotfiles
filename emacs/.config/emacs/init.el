;; -*- lexical-binding: t; -*-

(load-theme 'modus-vivendi)


(add-to-list 'default-frame-alist '(font . "JetBrainsMono Nerd Font Mono-12"))
(set-face-attribute 'default nil :family "JetBrainsMono Nerd Font" :height 120 :weight 'medium :background "#232136" :foreground "#e0def4")
(set-face-attribute 'mode-line-active nil :foreground "#e0def4" :background "#393552" :box nil)
(set-face-attribute 'mode-line-inactive nil :foreground "#6e6a86" :background "#232136" :box nil)

(set-face-attribute 'line-number nil :foreground "#6e6a86" :background "#232136" :box nil)
(set-face-attribute 'line-number-current-line nil :foreground "#e0def4" :background "#393552" :box nil)

(set-face-attribute 'font-lock-comment-face nil :foreground "#6e6a86" :slant 'italic)
(set-face-attribute 'font-lock-comment-delimiter-face nil :foreground "#6e6a86" :slant 'italic)
(set-face-attribute 'font-lock-string-face nil :foreground "#f6c177")
(set-face-attribute 'font-lock-keyword-face nil :foreground "#b6a0ff" :slant 'italic)

;;(set-face-attribute 'default nil :family "JetBrainsMono Nerd Font" :foundry "JB" :weight 'medium :height 120 :foreground "#e0def4")
;;(set-face-attribute 'cursor nil :background "#e0def4")
;;(set-face-attribute 'mode-line-active nil :weight 'light :height 120 :foreground "#e0def4" :background "#393552" :box nil)
;;(set-face-attribute 'mode-line-inactive nil :weight 'light :height 90 :foreground "#6e6a86" :background "#1e1e2e" :box nil)
;;(set-face-attribute 'highlight nil :weight 'medium :height 120 :slant 'italic)
;;(set-face-attribute 'lazy-highlight nil :weight 'medium :height 120 :slant 'italic :background "#f6c177" :foreground "black")
;;(set-face-attribute 'fixed-pitch nil :weight 'medium :height 120)
;;(set-face-attribute 'font-lock-keyword-face nil :slant 'italic)
;;(set-face-attribute 'font-lock-builtin-face nil :foreground "#f78fe7" :slant 'italic)
;;(set-face-attribute 'font-lock-comment-face nil :foreground "#6e6a86" :slant 'italic)
;;(set-face-attribute 'font-lock-comment-delimiter-face nil :foreground "#6e6a86":slant 'italic)
;;(set-face-attribute 'font-lock-constant-face nil :foreground "#00bcff")
;;(set-face-attribute 'font-lock-delimiter-face nil :foreground "#e0def4")
;;(set-face-attribute 'font-lock-keyword-face nil :foreground "#b6a0ff" :slant 'italic :weight 'bold)
;;(set-face-attribute 'font-lock-number-face nil :foreground "#e0def4")
;;(set-face-attribute 'font-lock-string-face nil :foreground "#f6c177")
;;(set-face-attribute 'font-lock-type-face nil :foreground "#6ae4b9" :weight 'bold)
;;(set-face-attribute 'font-lock-variable-name-face nil :foreground "#00d3d0" :weight 'bold)
;;(set-face-attribute 'font-lock-variable-use-face nil :foreground "#76afbf" :weight 'bold)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-document-title ((t (:height 1.0 :weight bold :slant italic))))
 '(org-level-1 ((t (:height 1.8 :weight bold))))
 '(org-level-2 ((t (:height 1.6 :weight bold))))
 '(org-level-3 ((t (:height 1.4 :weight bold))))
 '(org-level-4 ((t (:height 1.2 :weight bold)))))



(setq-default mode-line-format
	      '("%e" mode-line-front-space mode-line-mule-info mode-line-client
		mode-line-modified mode-line-remote mode-line-window-dedicated
		mode-line-frame-identification mode-line-buffer-identification "   "
		mode-line-position (project-mode-line project-mode-line-format)
		(vc-mode vc-mode) "  " mode-line-format-right-align mode-line-modes mode-line-misc-info
    (:eval (propertize " %b " 'face '(:background "#333333" :foreground "#00ff00" :weight bold)))
		mode-line-end-spaces))


(menu-bar-mode -1)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(fringe-mode -1)
(electric-indent-mode -1)
(electric-pair-mode t)
(show-paren-mode t)
(tooltip-mode -1)
(which-key-mode t)
(global-auto-revert-mode t)
(global-display-line-numbers-mode t)
(setq scroll-margin 5
      display-line-numbers-width-start t
      ;; display-line-numbers-type 'relative
      scroll-conservatively 10000
      initial-scratch-message ";; Welcome to EViLMacs\n\n"
      make-backup-files nil
      auto-save-default nil
      inhibit-startup-message t
      org-startup-indented t
      find-file-visit-truename nil
      vc-follow-symlinks nil
      org-hide-leading-stars t)
(setq electric-pair-inhibit-predicate
      (lambda (c)
        (if (char-equal c ?<) t (electric-pair-default-inhibit c))))


(keymap-global-set "<f5>" 'eval-region)
;; (evil-set-leader 'normal (kbd "SPC"))
;; (evil-define-key 'normal 'global (kbd "<leader>fs") 'save-buffer)
;; (keymap-global-set "C-c s" 'save-buffer)
;; (keymap-global-set "C-x c" '("Edit Config" . (lambda () (interactive) (find-file "~/.config/emacs/config.org"))))


;; (use-package vundo
;;              :ensure t)
;;
;; (use-package vertico
;;              :ensure t
;;              :init
;;              (vertico-mode))
;; 
;; (use-package savehist
;;              :ensure t
;;              :init
;;              (savehist-mode))
;; 
;; (use-package emacs
;;              :custom
;;              (context-menu-mode t)
;;              (enable-recursive-minibuffers t)
;;              (read-extended-command-predicate #'command-completion-default-include-p)
;;              (minibuffer-prompt-properties
;;                '(read-only t cursor-intangible t face minibuffer-prompt)))
;; 
;; (use-package orderless
;;              :ensure t
;;              :custom
;;              (completion-styles '(orderless basic))
;;              (completion-category-overrides '((file (styles partial-completion))))
;;              (completion-category-defaults nil) ;; Disable defaults, use our settings
;;              (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring
;; 
;; (use-package goto-chg
;;              :ensure t)
;; 
;; (use-package evil
;;              :ensure t
;;              :init
;;              (setq evil-want-C-u-scroll t
;;                    evil-undo-system 'undo-redo
;;                    evil-shift-width 2)
;;              ;;(defvar evil-mode-buffers nil)
;;              :config
;;              (evil-mode 1))
