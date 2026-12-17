(defrule find-by-name
   (person (name Olena Koval) (age ?age) (gender ?gender))
   =>
   (printout t "Found Olena Koval, age: " ?age ", gender: " ?gender crlf))
