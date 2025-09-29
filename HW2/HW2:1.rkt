#lang eopl

;; pre: x is an integer
;; post: returns x+1

(define inc
  (lambda (x)
    (+ x 1)))

;; pre: x is an integer
;; post: returns x-1

(define dec
  (lambda (x)
    (- x 1)))

;; Procedure to add integer iteratively

(define myAdd
  (lambda (x y)
    (if (> y 0)
        (myAdd (inc x) (dec y)) ; if y is positive, increase x, decrease y
        (if (< y 0)
            (myAdd (dec x) (inc y)) ; if y is negative, decrease x, increase y
            x)))) ; Base case: When y is 0, the result is x