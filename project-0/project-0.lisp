;; Return the union of set-1 and set-2.
;; The result should contain no duplicates.
;; Assume set-1 contains no duplicates and set-2 contains no duplicates.
;;
;; Examples:
;;   (set-union '(1 2) '(2 4)) => '(1 2 4)
(defun set-union (set-1 set-2)
  (labels 
    (
      ; Contain helper function
      (contains (l target) 
        (cond
          ((equal l nil) nil)
          ((equal (car l) target) t)
          (t (contains (cdr l) target))
         )
      )
      (unionize (l1 l2)
        (if (equal l1 nil)
          ; Base: l2 empty. Return the unionized lists
          l2
          ; Recursive: take current element and add it to the left list
          (let ((curr (car l1)))
            (if (contains l2 curr)
              (unionize (cdr l1) l2)
              (cons curr (unionize (cdr l1) l2))
            )
          )
        )
      )
    )
    (unionize set-1 set-2)
  )
)


;; Return the exclusive or of a and b
;;
;; Examples:
;;  (boolean-xor t nil) => t
;;  (boolean-xor nil nil) => nil
(defun boolean-xor (a b)
  (or (and a (not b)) (and (not a) b))
  )


;; Perform the right fold on the list
;;
;; Examples:
;;   (fold-right #'- 1 '(2 3)) => 0
(defun fold-right (function initial-value list)
  (if (equal list nil)
    initial-value
    (funcall function (car list) (fold-right function initial-value (cdr list)))
  )
)

(format t "~A~%" (fold-right #'- 1 '(2 3)))
