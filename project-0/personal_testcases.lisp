(load "project-0.lisp")

(defun test-assert (v1 v2)
  (if (equal (eval v1) v2)
    (format t "~c[32m[PASS]~c[0m: ~A~%" #\ESC #\ESC v1 #\ESC)
    (format t "~c[31m[FAIL]~c[0m: Got ~A. Expected ~A~%" #\ESC #\ESC v1 v2 #\ESC)
  )
)

; (defun test-assert (v1 v2)
;   (format t "in assert~%")
;   )

; Test cases

; set-union
; (funcall #'assert (set-union '(1 2) '(2 4)) `(1 2 4) ))

(funcall #'test-assert '(boolean-xor nil nil) nil)
(funcall #'test-assert '(boolean-xor nil t) t)
(funcall #'test-assert '(boolean-xor t nil) t)
(funcall #'test-assert '(boolean-xor t t) nil)
