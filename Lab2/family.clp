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
