PROGRAM Table_multi ;
VAR n, i : INTEGER ;
etu : STRING [20] ;
rep : CHAR ;
BEGIN  
	WRITELN ( ' Votre Nom ' ) ;
	READLN ( etu ) ;
	REPEAT 
	BEGIN
        WRITELN ( ' Table de multiplication par : ' ) ;
        READLN (n) ;
	END ;
	FOR i:=1 to 10 do
	BEGIN
        WRITELN ( n ,'x ' ,i ,'=' ,n*i ) ;
	END ;
    WRITELN ( 'Autre table O/N ? ' ) ;
    READLN (rep) ;
    UNTIL ( rep='n' ) or ( rep = 'N' ) ;
    WRITELN ( 'C''est propre !!! ' ) ;
END.
    
	