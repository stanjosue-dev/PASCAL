PROGRAM  student ; 
uses crt ;
TYPE T = RECORD
    nomE : STRING[40] ;
    classe : STRING[10] ;
    moyen : REAL ;
END ;

VAR eleve : T ;
i : INTEGER ;

PROCEDURE calcMoy(pt:T) ;
VAR e : INTEGER ; 
st,note : REAL ;

BEGIN 
	
	st := 0 ;
	FOR e:= 1 TO 3 DO 
	BEGIN 
		WRITELN('entrez la note nø', e ) ;
		READLN(note) ;
		st:=st+note ;
    END ;
    pt.moyen:=st/3 ;
    TEXTCOLOR(blue) ;
    WRITELN('la moyenne de ', pt.nomE, ' vaut : ', pt.moyen :0:0) ;
  
END ;

BEGIN 
	
	FOR i:= 1 TO 5 DO 
	BEGIN
        WRITELN('NOm et prenom de l etudiant', i) ;
        READLN(eleve.nomE) ;
        WRITELN('classe : ') ; READLN(eleve.classe) ;
        calcMoy(eleve) ;
	END ;  
	
END.

	