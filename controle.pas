PROGRAM PPP ;

CONST n = 10 ;
VAR g : REAL ;
i : INTEGER ;
tab : ARRAY[1..n] OF REAL ;
  
BEGIN
	
	
	WRITELN('Nombre', i , ' =') ;
	READLN(tab[i]) ;
	g := tab[i] ;
	
	FOR i := 2 TO n  DO 
    BEGIN 
    	WRITELN('Entrez le nombre' , i , ' =') ;
        READLN(tab[i]) ;
        
        IF ( tab[i] > g ) THEN 
        BEGIN 
        	g:=tab[i] ;
        END 
        ELSE 
        BEGIN 
        	WRITELN('Rien') ;
        	END
        END ;
        WRITELN('le plus grand est', g :
        0:0) ;
    
END.