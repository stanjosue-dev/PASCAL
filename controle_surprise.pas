PROGRAM noNameLol ;
CONST 
nbrad= 4 ;
VAR
  cpt , vh, vhe, av : INTEGER ;
  rep : CHAR ;
  mode : STRING[20] ;
  nap : REAL ;
  
  BEGIN 
  	cpt:=0 ; nap:=0 ;
  	REPEAT
  	BEGIN
  	WRITE ( ' Module : ' ) ;
  	READLN (mode) ;
  	WRITE ( ' Volume Horaire : ' ) ;
  	READLN (vh) ;
  	WHILE ( vh<15) or (VH>90 ) DO 
  	BEGIN
  	WRITELN ( ' Erreur ! ' ) ;
  	WRITE ( ' Volume Horaire : ' ) ;
  	READ(vh) ;
END ;
WRITE ( ' Volume Execute : ' ) ;
READLN (vhe) ;
IF ( vh<vhe ) THEN 
WRITELN ( ' Vous devez rattraper ',vh-vhe, ' Heure ' ) ;
BEGIN
WRITELN ( ' Nap= ',vhe*5000, ' Fcfa ' ) ;
nap:=nap+vhe*5000 ;
END ;
WRITELN ( ' Avez-vous pris une avance O/N ? ' ) ;
READLN ( rep ) ;
IF ( rep='O' ) or ( rep='o' ) THEN
BEGIN
WRITE ( ' Montant Avancer : ' ) ;
READLN (av) ;
nap:=nap-av ;
WRITELN ( ' NAP = ',nap, ' fcfa ' ) ;
END ;
WRITELN ( ' Autre module O/N ? ' ) ;
READLN (rep) ;
cpt:=cpt + 1 ;
END ;
UNTIL ( rep = 'n' ) or ( rep = 'N' ) ;

END.