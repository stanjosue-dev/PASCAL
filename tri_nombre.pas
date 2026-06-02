PROGRAM suite_crois ;

VAR crois, rep : CHAR ;
compt : INTEGER ;
moy, nbre, prec, somme : REAL ;

BEGIN 
	rep := 'o' ;
	WHILE ( rep='o') DO 
	BEGIN 
		
		crois := 'o' ;
		compt := 0 ;
		somme := 0 ;
		
		WRITELN('Entrez un nombre 999999 pour terminer ' ) ;
		READLN(nbre) ;
		
		WHILE ( nbre<>999999 ) DO 
		BEGIN 
			compt := compt + 1 ;
			somme := somme + nbre ;
			IF ( nbre <= prec ) AND (crois = 'o' ) THEN 
			BEGIN 
				crois := 'n' ;
            END ;
            prec := nbre ;
            WRITELN(' Entrez un nombre 999999 pour terminer ') ;
            READLN(nbre) ;
       
   END;
   
   IF ( compt=0 ) THEN 
   BEGIN 
   	WRITELN('Aucun n\ombre reel n a ete trouve ') ;
END 
ELSE 
BEGIN 
	moy:= somme/compt ;
	WRITELN('La moyenne des ', moy) ;
	IF ( crois = 'o' ) THEN 
	BEGIN 
		WRITELN('La suite eststrictement croissante ') ;
END 
ELSE 
BEGIN
        WRITELN('La suite est strictement croissante ') ;
	END 
	END ;
   WRITELN('Autre suite ?') ;
   READLN(rep) ;
		END;
	
END.
