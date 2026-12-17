(deftemplate AKO
   (slot subclass)
   (slot superclass))

(deftemplate IS-A
   (slot instance)
   (slot class))

(deftemplate has-shape
   (slot object)
   (slot shape))

(deffacts aircraft-network
   (AKO (subclass balloon) (superclass aircraft))
   (AKO (subclass propeller) (superclass aircraft))
   (AKO (subclass jet) (superclass aircraft))
   (AKO (subclass airship) (superclass balloon))
   (AKO (subclass airship) (superclass propeller))
   (AKO (subclass special) (superclass propeller))
   (AKO (subclass Douglas-DC-3) (superclass propeller))
   (AKO (subclass Boeing-747) (superclass jet))
   (AKO (subclass Airbus) (superclass jet))
   (IS-A (instance Goodyear-Blimp) (class airship))
   (IS-A (instance Spirit-of-St-Louis) (class special))
   (IS-A (instance Air-Force-One) (class Boeing-747))
   (has-shape (object balloon) (shape round))
   (has-shape (object airship) (shape ellipsoidal)))
