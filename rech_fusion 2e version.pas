PROGRAM Rech_Dicho_Fusion;
 USES CRT;
CONST
  dim1 = 2;
  dim2 = 3;
  dim3 = dim1 + dim2;

TYPE
  TString = STRING[20];

VAR
  i, j, k, l: INTEGER;
  G: ARRAY[1..dim1] of TString; 
  F: ARRAY[1..dim2] of TString; 
  T: ARRAY[1..dim3] of TString; 
  Auxi, EtRech: TString;
  Permut: BOOLEAN;
  Rep: CHAR;

BEGIN
  CLRSCR;

  WRITELN(' Enregistrement des 3 filles ');
  For i := 1 to dim2 do
  BEGIN
    WRITE(' Nom et prenoms Fille ', i, ' : ');
    READLN(F[i]);
  END;

  WRITELN(' Enregistrement des 2 gar‡ons ');
  FOR i := 1 TO dim1 DO
  BEGIN
    WRITE(' Nom et prenoms Garcon ', i, ' : ');
    READLN(G[i]);
END ;
permut:=TRUE ;
WHILE ( permut ) DO 
BEGIN
permut:=FALSE ;
i:=1 ;
END ;
WHILE ( i<dim2 ) DO 
BEGIN
	IF ( f[i] > f[i+1] ) THEN
	BEGIN
     auxi:= f[i] ; f[i]:= f[i+1] ;
     f[i+1]:= auxi ; permut:=TRUE ;
     END ;
i:=i+1 ;
END ;
permut:=TRUE ;
WHILE ( permut ) DO
BEGIN 
permut := FALSE ; j:=1 ;
WHILE ( j<dim1 ) DO 
BEGIN
IF ( g[j] > g[j+1] ) THEN 
BEGIN
	auxi:=g[i] ; g[j]:=g[j+1] ; g [j+1]:=auxi ;
	permut :=TRUE ;
END;
J:=(j+1) ;
END ;
END ;
WRITELN ( ' Liste alphabEtique des Filles ' ) ;
FOR i:=1 to dim2 DO
BEGIN
WRITELN (f[i]) ;
END ;
WRITELN ( ' Liste alphab‚tique des garcons ' )  ;
FOR j:=1 to dim1 DO
WRITELN (g[j])

END.





    
    



