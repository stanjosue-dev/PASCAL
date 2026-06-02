PROGRAM tri_crois ;

VAR i, j : INTEGER ; 
nbre : ARRAY [1..10] OF REAL ;
temp : REAL ;

BEGIN 
	
	FOR i := 1 TO 10 DO 
	BEGIN 
		WRITELN(' Entrez le nombre Nø :  ', i , ' =') ;
		READLN(nbre[i]) ;
    END ;
    
    FOR i := 1 TO 9 DO 
    BEGIN 
    	FOR j := 10 TO  i+1 DO 
    	BEGIN 
            IF (nbre[j] < nbre[j-1] ) THEN 
            BEGIN 
            	temp := nbre[j] ;
            	nbre[j] := nbre[j-1] ;
            	nbre[j-1] := temp ;
            	END 
    		END 
    	END ;
    	
    	FOR i := 1 TO 10 DO 
    	BEGIN 
    		WRITELN(nbre[i] :0:0) ;
    END 
    
	
END.
