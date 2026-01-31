(defun reverse-polish(lst)
  (reduce 
    (
     lambda (acc x) (x acc)
    )
    lst
    :initial-value '()
  )

(format t "~a~%" (reverse-polish '(3 2 1)))
