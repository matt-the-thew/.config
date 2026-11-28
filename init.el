;; Emacs config main  -*- lexical-binding: t; -*-

;; Custom file
(setq custom-file "~/.emacs.d/custom.el")
(load-file custom-file)

;; Load packages
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

;; Appearance
(tool-bar-mode -1)
(menu-bar-mode 1)
(scroll-bar-mode -1)
(column-number-mode 1)
(show-paren-mode 1)
(word-wrap-whitespace-mode 1)

;; Smooth scrolling — trackpad/mouse (pixel-precise, with momentum)
;; (use-package ultra-scroll
;;   :vc (:url "https://github.com/jdtsmith/ultra-scroll")
;;   :init
;;   (setq scroll-conservatively 3
;;         scroll-margin 0)          ; ultra-scroll breaks with scroll-margin > 0
;;   :config
;;   (ultra-scroll-mode 1))

;; Smooth scrolling — keyboard (animated C-v / M-v, built in)
(use-package pixel-scroll
  :ensure nil
  :custom (pixel-scroll-precision-interpolate-page t)
  :bind (("C-v" . pixel-scroll-interpolate-down)
         ("M-v" . pixel-scroll-interpolate-up)
	 ("<next>"  . pixel-scroll-interpolate-down)
         ("<prior>" . pixel-scroll-interpolate-up)))
(pixel-scroll-precision-mode 1)

(global-set-key (kbd "C-'") (lambda () (interactive) (scroll-down 3)))
(global-set-key (kbd "C-;") (lambda () (interactive) (scroll-up 3)))

;; Scroll-off
(setq scroll-margin 10
      scroll-conservatively 101)

;; Cursor trail
(use-package comet-trail
  :ensure t
  :hook ((prog-mode text-mode) . comet-trail-mode)
  :custom
  (comet-trail-face nil)          ; nil = use your cursor color
  (comet-trail-minimum-distance 25))

;; Window management
(global-set-key (kbd "C-=") (lambda () (interactive) (window-resize nil 5)))
(global-set-key (kbd "C--") (lambda () (interactive) (window-resize nil -5)))

;; Font
(set-frame-font "Iosevka Nerd Font Mono 18" nil t)

;; Turn off that damn bell
(setq ring-bell-function 'ignore)
(setq inhibit-startup-screen t)

;; ido
(ido-mode 1)
(ido-everywhere 1)

;; Put all backup files in ~/.saves
(setq backup-directory-alist `(("." . "~/.saves")))
;; if copying is too slow, consider backup-by-copying-when-linked
(setq backup-by-copying t)


;; get PATH x
(use-package exec-path-from-shell
  :if (memq window-system '(mac ns))
  :config
  (exec-path-from-shell-initialize)) 

;; matching paren with "%"
(keymap-global-set "%" 'match-paren)

(defun match-paren (arg)
  "Go to the matching paren if on a paren; otherwise insert %."
  (interactive "p")
  (cond ((looking-at "\\s(") (forward-list 1) (backward-char 1))
        ((looking-at "\\s)") (forward-char 1) (backward-list 1))
        (t (self-insert-command (or arg 1)))))
