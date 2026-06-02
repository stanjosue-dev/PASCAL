PROGRAM rech_dicho_fusion ;
USES CRT ;
CONST dim1 = 2 ; dim2 = 3 ; dim3 = dim1 + dim2 ;
VAR i : INTEGER ; j : INTEGER ;  k : INTEGER ; l : INTEGER ;
g : ARRAY [1..dim1] of STRING [20] ;
f : ARRAY [1..dim2] of STRING [20] ;
c : ARRAY [1..dim3] of STRING [20] ;
Auxi : STRING[20] ; Etrech : STRING[20] ; permut : BOOLEAN ;
rep : CHAR ;
BEGIN
	CLRSCR ;
	
	WRITELN ( ' Enregistrement des 3 filles ' ) ;
	BEGIN
		WRITE ( ' Nom et pr‚nom : ' ) ;
		READLN (f [i]) ;
    END ;
    
    WRITELN ( ' Enregistrement des 4 gar‡ons ' ) ;
    FOR i:= 1 to dim2 do
    BEGIN
        WRITE ( ' Nom et pr‚nom : ' ) ;
        READ (g[i]) ;
    END; 
END .



