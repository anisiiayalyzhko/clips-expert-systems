(deftemplate parent-of
   (slot type (allowed-values father mother))
   (slot child)
   (slot parent))

(deftemplate parents-of
   (slot child)
   (multislot parents))

(deftemplate family-role
   (slot name)
   (slot role (allowed-values father mother son)))

(deftemplate sex
   (slot name)
   (slot gender (allowed-values male female)))

(deffacts family
   (parent-of (type father) (child John) (parent Tom))
   (parent-of (type mother) (child John) (parent Susan))
   (parents-of (child John) (parents Tom Susan))
   (family-role (name Tom) (role father))
   (family-role (name Susan) (role mother))
   (family-role (name John) (role son))
   (sex (name Tom) (gender male))
   (sex (name Susan) (gender female))
   (sex (name John) (gender male)))

(defrule print-father
   (declare (salience 90))
   (parent-of (type father) (child John) (parent ?p))
   =>
   (printout t "The father of John is " ?p "." crlf))

(defrule print-mother
   (declare (salience 80))
   (parent-of (type mother) (child John) (parent ?p))
   =>
   (printout t "The mother of John is " ?p "." crlf))

(defrule print-parents
   (declare (salience 70))
   (parents-of (child John) (parents ?f ?m))
   =>
   (printout t "The parents of John are " ?f " and " ?m "." crlf))

(defrule print-tom-role
   (declare (salience 60))
   (family-role (name Tom) (role ?r))
   =>
   (printout t "Tom is a " ?r "." crlf))

(defrule print-susan-role
   (declare (salience 50))
   (family-role (name Susan) (role ?r))
   =>
   (printout t "Susan is a " ?r "." crlf))

(defrule print-john-role
   (declare (salience 40))
   (family-role (name John) (role ?r))
   =>
   (printout t "John is a " ?r "." crlf))

(defrule print-tom-sex
   (declare (salience 30))
   (sex (name Tom) (gender ?g))
   =>
   (printout t "Tom is a " ?g "." crlf))

(defrule print-susan-sex
   (declare (salience 20))
   (sex (name Susan) (gender ?g))
   =>
   (printout t "Susan is a " ?g "." crlf))

(defrule print-john-sex
   (declare (salience 10))
   (sex (name John) (gender ?g))
   =>
   (printout t "John is a " ?g "." crlf))
