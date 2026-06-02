PROGRAM totalFacture ;

FUNCTION totalht:REAL ;

VAR total,montant : REAL ;
i : INTEGER ;
rep: CHAR ;

BEGIN 
	rep:='o' ;
	
	 montant:=0 ;
	 total:=0 ;
	 i:=0 ;
	 
	 REPEAT 
	 WRITELN(' Montant du produit ', i) ;
	 READLN(montant) ;
	 total:=total + montant ;
	 WRITELN(' Autre produit  o/n ? ') ; READLN(rep) ;
	 
	 UNTIL (rep='n') ;
	 
 END ;
 
 FUNCTION totalTtc:REAL ;
 
 VAR montantTtc,montantHt : REAL ;
 
 BEGIN 
 	
 	montantTtc:= montantHt*0.925 ;
 	totalTtc:= montantTtc ;
 	
 	WRITELN(' Le montant total est :  ', totalTtc)
 	
END ;


VAR mt,mttc : REAL ;
BEGIN 
        totalht() ;
        totalTtc();
	
END.