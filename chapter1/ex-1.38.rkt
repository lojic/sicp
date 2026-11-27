#lang racket

;; Exercise 1.38

(define (cont-frac n d k)
  (let loop ([ i (- k 1) ][ accum (/ (n k) (d k)) ])
    (if (= i 0)
        accum
        (loop (- i 1)
              (/ (n i)
                 (+ (d i)
                    accum))))))


(define e*
  (+ 2.0
     (cont-frac (λ (t) 1.0)
                (λ (t)
                  (let-values ([ (q r) (quotient/remainder (- t 2) 3) ])
                    (if (= 0 r)
                        (+ 2  (* 3 q))
                        1.0)))
                2000000)))

(printf "Delta is ~a\n" (- e* (exp 1)))


