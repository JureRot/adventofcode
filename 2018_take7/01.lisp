(format t "buhtek~%")

(format t "bla~%")

(/ 1 2)

(defun greet (names)
  (format t "Hello, ~A! Welcome to Common Lisp.~%" names))

(defun add-numbers (a b)
  (+ a b))

;; test calls

(greet "World")

(format t "2 + 3 = ~A~%" (add-numbers 2 3))

;; A small loop
(dotimes (i 5)
  (format t "Counting: ~A~%" i))
