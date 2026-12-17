(deftemplate star
   (slot name)
   (slot class (allowed-values O B A F G K M))
   (slot magnitude (type INTEGER) (range -7 15))
   (slot distance (type NUMBER)))

(deftemplate query-class
   (slot value (allowed-values O B A F G K M)))

(deftemplate query-magnitude
   (slot value (type INTEGER) (range -7 15)))

(deffacts stars
   (star (name Sirius) (class A) (magnitude 1) (distance 8.8))
   (star (name Canopus) (class F) (magnitude -3) (distance 98))
   (star (name Arcturus) (class K) (magnitude 0) (distance 36))
   (star (name Vega) (class A) (magnitude 1) (distance 26))
   (star (name Capella) (class G) (magnitude -1) (distance 46))
   (star (name Rigel) (class B) (magnitude -7) (distance 880))
   (star (name Procyon) (class F) (magnitude 3) (distance 11))
   (star (name Betelgeuse) (class M) (magnitude -5) (distance 490))
   (star (name Altair) (class A) (magnitude 2) (distance 16))
   (star (name Aldebaran) (class K) (magnitude -1) (distance 68))
   (star (name Spica) (class B) (magnitude -3) (distance 300))
   (star (name Antares) (class M) (magnitude -4) (distance 250))
   (star (name Pollux) (class K) (magnitude 1) (distance 35))
   (star (name Deneb) (class A) (magnitude -7) (distance 1630))
)

(deffunction print-title ($?parts)
   (printout t crlf (implode$ ?parts) ":" crlf))

(deffunction print-item (?text)
   (printout t "   " ?text crlf))

(deffunction format-distance (?name ?distance)
   (str-cat ?name " - " ?distance " light years"))

(deffunction valid-input (?class ?magnitude)
   (and (member$ ?class (create$ O B A F G K M))
        (integerp ?magnitude)
        (>= ?magnitude -7)
        (<= ?magnitude 15)))

(deffunction add-query (?class ?magnitude)
   (if (valid-input ?class ?magnitude)
      then
         (assert (query-class (value ?class)))
         (assert (query-magnitude (value ?magnitude)))
         TRUE
      else
         (printout t "Input error: class must be O B A F G K M, magnitude from -7 to 15" crlf)
         FALSE))

(defrule header-class
   (declare (salience 60))
   (query-class (value ?c))
   =>
   (print-title Stars of spectral class ?c))

(defrule list-by-class
   (declare (salience 50))
   (query-class (value ?c))
   (star (name ?n) (class ?c))
   =>
   (print-item ?n))

(defrule no-class
   (declare (salience 50))
   (query-class (value ?c))
   (not (star (class ?c)))
   =>
   (print-item "none"))

(defrule header-magnitude
   (declare (salience 40))
   (query-magnitude (value ?m))
   =>
   (print-title Stars of magnitude ?m))

(defrule list-by-magnitude
   (declare (salience 30))
   (query-magnitude (value ?m))
   (star (name ?n) (magnitude ?m))
   =>
   (print-item ?n))

(defrule no-magnitude
   (declare (salience 30))
   (query-magnitude (value ?m))
   (not (star (magnitude ?m)))
   =>
   (print-item "none"))

(defrule header-both
   (declare (salience 20))
   (query-class (value ?c))
   (query-magnitude (value ?m))
   =>
   (print-title Class ?c and magnitude ?m))

(defrule list-both
   (declare (salience 10))
   (query-class (value ?c))
   (query-magnitude (value ?m))
   (star (name ?n) (class ?c) (magnitude ?m) (distance ?d))
   =>
   (print-item (format-distance ?n ?d)))

(defrule no-both
   (declare (salience 10))
   (query-class (value ?c))
   (query-magnitude (value ?m))
   (not (star (class ?c) (magnitude ?m)))
   =>
   (print-item "none"))
