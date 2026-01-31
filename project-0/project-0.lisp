;; Return the union of set-1 and set-2.
;; The result should contain no duplicates.
;; Assume set-1 contains no duplicates and set-2 contains no duplicates.
;;
;; Examples:
;;   (set-union '(1 2) '(2 4)) => '(1 2 4)
; (defun set-union (set-1 set-2)
;   (labels 
;     (
;       (contains (l target) 
;         (if (= (car l) target) t ()
;           )
;        )
;       )
;     ()
;     )
;   )


;; Return the exclusive or of a and b
;;
;; Examples:
;;  (boolean-xor t nil) => t
;;  (boolean-xor nil nil) => nil
(defun boolean-xor (a b)
  (or (and a (not b)) (and (not a) b))
  )


; (format t "~D~%" (boolean-xor t nil))
