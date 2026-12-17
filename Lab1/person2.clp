(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot gender (allowed-values male female)))

(deffacts people
   (person (name Ivan Petrenko) (age 20) (gender male))
   (person (name Olena Koval) (age 22) (gender female))
   (person (name Petro Bondar) (age 35) (gender male)))
