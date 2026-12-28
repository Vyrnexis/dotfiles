;; Required for global Steel command registration by this Helix build.

(require "helix/keymaps.scm")
(keymap (global) (select (space (x ":codesnap-menu"))))
