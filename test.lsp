; (format t "~A~%" (list 10 20 30))
; (format t "~A~%" (car `(1 2 3)))

; (defun recur_prnt_list(l)
;   (if (= nil (car l)) )
;   )

; (format -t "~A~%"
; (destructuring-bind (a b c) `(1 2 3) (list c b a))
; )


; (defun reverse(l)
;   (if l `(,(reverse((cdr l))) (car l))) ())
;   )

; (defun lbl-accumulate(l)
;   (labels ((rec (list acc)
;               (if l 
;                 (rec (cdr l) (+ (car list) acc)
;                  )
;                 acc
;                 )
;     (rec (list 0 1 2 3))
;   )


(defun fact ()
  (labels
    (
      (rec (n)
        (if (<= n 1)
          1
          (* n (rec (- n 1)))
        )
      )
    )
    (rec 6)
  )
)

(format t "~a~%" (fact))
