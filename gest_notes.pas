PROGRAM gest_notes ;
USES CRT ;
CONST nbnotes=4 ;
VAR note : ARRAY [1..nbnotes] OF REAL ;
j,i : INTEGER ;
som, moy, noterech, aux : REAL ;
nombre : STRING[30] ;
BEGIN ;
TEXTCOLOR(BLUE) ;
	WRITE ( ' Etudiant : ' ) ;
	READLN  ( nombre ) ;
	WRITELN ( ' Saisie de ses notes ' ) ;
	som:=0 ;
	i:=1 ;
	WHILE ( i <= nbnotes ) DO
	BEGIN 
		WRITE ( 'Note nø ',i ,': ' ) ;
		READ(note[i]) ;
		som:=som+note[i] ;
		i:=i+1 ;
    END ;
    WRITE ( ' Fin de saisie ' ) ;
    moy:=som/nbnotes ; 
    WRITELN (' Sa moyenne est : ', moy :2 :2 ) ;
    WRITE ( ' Note … rechercher  : ') ;
    READLN ( noterech ) ;
    i:=1 ;
    WHILE ( i<nbnotes ) and ( note [i]<>noterech ) DO 
    BEGIN
        i:=i+1 ;
    END ;
    IF ( note [i]=noterech ) THEN
    BEGIN
    TEXTCOLOR (GREEN) ;
    WRITELN ( 'Cette note existe ' ) ;
    END
    ELSE
    BEGIN
    	TEXTCOLOR ( RED) ;
        WRITELN ( ' Note non-trouv‚e .' ) ;
    END ;
    FOR i:= 1 TO nbnotes DO
    BEGIN
        FOR j:=i+1 TO nbnotes DO
        BEGIN
            IF ( note[i]<note[j] ) THEN 
            BEGIN
            	aux:=note[i] ;
            	note[i]:=note[j] ;
            	note[j]:=aux ;
            END ;
        END ;
    END ;
    WRITELN ( ' Les notes decroissantes ' ) ;
    FOR i:=1 TO nbnotes DO 
    BEGIN 
    	WRITELN ( note[i] :2:2 ) ;
    END 
END.