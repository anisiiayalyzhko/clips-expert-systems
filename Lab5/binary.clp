(deftemplate binary-#
   (multislot name)
   (multislot digits (allowed-values 0 1)))

(deftemplate add-binary-#
   (slot name-1)
   (slot name-2))

(deftemplate full-adder
   (slot x)
   (slot y)
   (slot carry-in)
   (slot sum)
   (slot carry-out))

(deftemplate adding
   (slot name-1)
   (slot name-2)
   (multislot x)
   (multislot y)
   (slot carry)
   (multislot result))

(deffacts adder-table
   (full-adder (x 0) (y 0) (carry-in 0) (sum 0) (carry-out 0))
   (full-adder (x 0) (y 0) (carry-in 1) (sum 1) (carry-out 0))
   (full-adder (x 0) (y 1) (carry-in 0) (sum 1) (carry-out 0))
   (full-adder (x 0) (y 1) (carry-in 1) (sum 0) (carry-out 1))
   (full-adder (x 1) (y 0) (carry-in 0) (sum 1) (carry-out 0))
   (full-adder (x 1) (y 0) (carry-in 1) (sum 0) (carry-out 1))
   (full-adder (x 1) (y 1) (carry-in 0) (sum 0) (carry-out 1))
   (full-adder (x 1) (y 1) (carry-in 1) (sum 1) (carry-out 1)))

(deffacts input-numbers
   (binary-# (name A) (digits 1 0 1 1 1))
   (binary-# (name B) (digits 1 1 1 0))
   (add-binary-# (name-1 A) (name-2 B)))

(defrule start-addition
   ?request <- (add-binary-# (name-1 ?n1) (name-2 ?n2))
   (binary-# (name ?n1) (digits $?x))
   (binary-# (name ?n2) (digits $?y))
   =>
   (retract ?request)
   (assert (adding (name-1 ?n1) (name-2 ?n2) (x ?x) (y ?y) (carry 0) (result))))

(defrule pad-first-number
   ?a <- (adding (x) (y $? ?))
   =>
   (modify ?a (x 0)))

(defrule pad-second-number
   ?a <- (adding (x $? ?) (y))
   =>
   (modify ?a (y 0)))

(defrule add-digits
   ?a <- (adding (x $?rest-x ?dx) (y $?rest-y ?dy) (carry ?c) (result $?r))
   (full-adder (x ?dx) (y ?dy) (carry-in ?c) (sum ?s) (carry-out ?co))
   =>
   (modify ?a (x ?rest-x) (y ?rest-y) (carry ?co) (result ?s ?r)))

(defrule add-last-carry
   ?a <- (adding (x) (y) (carry 1) (result $?r))
   =>
   (modify ?a (carry 0) (result 1 ?r)))

(defrule finish-addition
   ?a <- (adding (name-1 ?n1) (name-2 ?n2) (x) (y) (carry 0) (result $?r))
   =>
   (retract ?a)
   (assert (binary-# (name ?n1 + ?n2) (digits ?r)))
   (printout t ?n1 " + " ?n2 " = " (implode$ ?r) crlf))
