(load "project-0.lisp")

(defun test-assert (v1 v2)
  (if (equal (eval v1) v2)
    (format t "~c[32m[PASS]~c[0m: ~A~%" #\ESC #\ESC v1 #\ESC)
    (format t "~c[31m[FAIL]~c[0m: Got ~A. Expected ~A~%" #\ESC #\ESC v1 v2 #\ESC)
  )
)


; Test cases ;

; set-member
(funcall #'test-assert '(set-member '(1 2) 1) T)
(funcall #'test-assert '(set-member '(1 2) 3) nil)
(funcall #'test-assert '(set-member '(100 150 200) 101) nil)
(funcall #'test-assert '(set-member '(100 150 200) 150) T)

; set-union
(funcall #'test-assert '(set-union '(1 2) '(2 4)) `(1 2 4))
(funcall #'test-assert '(set-union '(1 2 4 5) '(2 4 5 6)) `(1 2 4 5 6))
(funcall #'test-assert '(set-union '(10 4 6 1) '()) `(10 4 6 1))

; set-intersection
(funcall #'test-assert '(set-intersection '(1 2) '(2 4)) '(2))
(funcall #'test-assert '(set-intersection '(10 20) '(30 40)) '())
(funcall #'test-assert '(set-intersection '(10 20 30 40 50) '(30 40)) '(30 40))

; set-diff
(funcall #'test-assert '(set-diff `(1 2) `(2 4)) '(1))
(funcall #'test-assert '(set-diff `(2 4 6 8 10) `(1 3 5 7 9)) '(2 4 6 8 10))

; boolean-xor
(funcall #'test-assert '(boolean-xor nil nil) nil)
(funcall #'test-assert '(boolean-xor nil t) t)
(funcall #'test-assert '(boolean-xor t nil) t)
(funcall #'test-assert '(boolean-xor t t) nil)

; boolean-implies
(funcall #'test-assert '(boolean-implies nil nil) t)
(funcall #'test-assert '(boolean-implies nil t) t)
(funcall #'test-assert '(boolean-implies t nil) nil)
(funcall #'test-assert '(boolean-implies t t) t)

(funcall #'test-assert '(boolean-iff nil nil) t)
(funcall #'test-assert '(boolean-iff nil t) nil)
(funcall #'test-assert '(boolean-iff t nil) nil)
(funcall #'test-assert '(boolean-iff t t) t)

; boolean-eval
(funcall #'test-assert '(boolean-eval '(not t)) nil)
(funcall #'test-assert '(boolean-eval '(not nil)) t)
(funcall #'test-assert '(boolean-eval '(and t nil)) nil)
(funcall #'test-assert '(boolean-eval '(and t t)) t)
(funcall #'test-assert '(boolean-eval '(and t (or nil t))) t)
(funcall #'test-assert '(boolean-eval '(and t t nil)) nil)
(funcall #'test-assert '(boolean-eval '(or t nil)) t)
(funcall #'test-assert '(boolean-eval '(or t t nil)) t)
(funcall #'test-assert '(boolean-eval '(or nil (and nil t) nil)) nil)
(funcall #'test-assert '(boolean-eval '(xor t (or t nil))) nil)
(funcall #'test-assert '(boolean-eval '(xor t t t)) t)
(funcall #'test-assert '(boolean-eval '(implies nil nil)) t)
(funcall #'test-assert '(boolean-eval '(implies nil t)) t)
(funcall #'test-assert '(boolean-eval '(implies t nil)) nil)
(funcall #'test-assert '(boolean-eval '(implies t t)) t)
(funcall #'test-assert '(boolean-eval '(iff nil nil)) t)
(funcall #'test-assert '(boolean-eval '(iff nil t)) nil)
(funcall #'test-assert '(boolean-eval '(iff t nil)) nil)
(funcall #'test-assert '(boolean-eval '(iff t t)) t)


; fold-left
(funcall #'test-assert '(fold-left #'- 1 '(2 3)) -4)

; fold-right
(funcall #'test-assert '(fold-right #'- 1 '(2 3)) 0)

(funcall #'test-assert '(merge-sort '(2 1 5 0) #'<) '(0 1 2 5))
