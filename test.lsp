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


; (defun fact ()
;   (labels
;     (
;       (rec (n)
;         (if (<= n 1)
;           1
;           (* n (rec (- n 1)))
;         )
;       )
;     )
;     (rec 6)
;   )
; )
;
; (format t "~a~%" (fact))


; (defun boolean-eval (exp)
;   (labels
;       ((eval-and (args)
;          (cond
;            ((not args) t)
;            ((boolean-eval (car args)) (eval-and (cdr args)))
;            (t nil)))
;
;        (eval-or (args)
;          (cond
;            ((not args) nil)
;            ((boolean-eval (car args)) t)
;            (t (eval-or (cdr args)))))
;
;        (eval-xor (args acc)
;          (cond
;            ((not args) acc)
;            (t (eval-xor (cdr args)
;                         (if (boolean-eval (car args))
;                             (not acc)
;                             acc))))))
;     (cond
;       ((equal t exp) t)
;       ((equal nil exp) nil)
;
;       ((equal 'not (car exp))
;        (not (boolean-eval (second exp))))
;
;       ((equal 'and (car exp))
;        (eval-and (cdr exp)))
;
;       ((equal 'or (car exp))
;        (eval-or (cdr exp)))
;
;       ((equal 'xor (car exp))
;        (eval-xor (cdr exp) nil))
;
;       ((equal 'implies (car exp))
;        (or (not (boolean-eval (second exp)))
;            (boolean-eval (third exp))))
;
;       ((equal 'iff (car exp))
;        (equal (boolean-eval (second exp))
;               (boolean-eval (third exp))))
;
;       (t nil))))


(defun fold-right (f init xs)
  (cond
    ((not xs) init)
    (t (funcall f (car xs)
                (fold-right f init (cdr xs))))))

(defun boolean-eval (exp)
  (cond
    ((equal t exp) t)
    ((equal nil exp) nil)

    ((equal 'not (car exp))
     (not (boolean-eval (second exp))))

    ((equal 'and (car exp))
     (fold-right (lambda (x acc)
                   (and (boolean-eval x) acc))
                 t
                 (cdr exp)))

    ((equal 'or (car exp))
     (fold-right (lambda (x acc)
                   (or (boolean-eval x) acc))
                 nil
                 (cdr exp)))

    ;; xor = odd parity of true values
    ((equal 'xor (car exp))
     (fold-right (lambda (x acc)
                   (if (boolean-eval x) (not acc) acc))
                 nil
                 (cdr exp)))

    ((equal 'implies (car exp))
     (or (not (boolean-eval (second exp)))
         (boolean-eval (third exp))))

    ((equal 'iff (car exp))
     (equal (boolean-eval (second exp))
            (boolean-eval (third exp))))

    (t nil)))

(format t "~A~%" (boolean-eval '(or nil nil nil)))
