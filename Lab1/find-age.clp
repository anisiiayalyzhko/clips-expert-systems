(defrule find-by-age
   (person (name $?name) (age 35))
   =>
   (printout t "Age 35: " (implode$ ?name) crlf))
