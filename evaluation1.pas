PROGRAM evaluation1 ;
VAR i, temp : INTEGER ;
vect : ARRAY  [ 1..10 ] OF INTEGER ;
BEGIN 
	FOR i :=1 TO 10 DO ;
	BEGIN
        WRITELN( ' Entrez un Nombre : ' ) ;
        READLN ( vect[i] ) ;
    END ;
    FOR i :=1 TO 5 DO ; 
    BEGIN 
        temp := vect[i] ;
        vect[i] := vect [ i+5] ;
        vect[ i+5 ] := temp ;
    END ;
    FOR i := 1 TO 10 DO ; 
    	WRITELN (vect[i]) ;
END. 