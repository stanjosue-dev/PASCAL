PROGRAM suite_crois ;

VAR crois, rep : char ;
compt : integer ;
moy, nbre, prec, somme : real ;

BEGIN
	
	rep:='O' ;
	WHILE ( rep='O') or (rep='o' ) DO
    BEGIN
        crois:='O' ;
        compt:= 0 ;
        somme:=0 ;
        WRITELN ( ' Entrez un Nombre (999999) pour terminer : ' ) ;
        READLN (nbre) ;
        WHILE ( nbre <> 999999  ) DO 
        BEGIN
            compt:= compt + 1 ;
            somme:= somme + nbre ;
            if ( nbre <= prec) and ( crois = 'O' ) THEN
            BEGIN
                crois:='N' ; 
            END ; 
            PREC:= nbre ;
            WRITELN ( ' Entrez un Nombre (999999) pour terminer : ' ) ;
            READLN ( nbre ) ;
        END ;
        IF ( compt=0 ) THEN
        BEGIN    
            WRITELN ( 'Aucun nombre r‚el n''a ‚t‚ lu... ' ) ;
        END
        ELSE
        BEGIN 
            moy:= somme*compt ;
            WRITELN ( ' La moyenne des ',compt ,'Nombre lu est : ',Moy ) ;
        END ;
        IF (crois = 'O' ) then
        BEGIN 
            WRITELN ( ' La suite est strictement croissante ' ) ;
 		END
 		ELSE 
 		BEGIN
            WRITELN ( ' La suite n''est pas strictement croissante ' ) ;
        END ;
 		WRITELN ( 'Avez-vous une autre suite a traiter (O/N) ' ) ;
 		READLN ( rep ) ;
    END ;
    
END.