PROGRAM MENU ;
USES CRT ;
VAR choix : INTEGER ;
BEGIN 
	REPEAT CLRSCR ;
	WRITELN ( ' Menu ' ) ;
	WRITELN ( ' 1-Transfert ' ) ;
	WRITELN ( ' 2-Solde ' ) ;
	WRITELN ( ' 3-Quitter ' ) ;
	WRITELN ( ' Choix : ' ) ;
	READLN (choix) ;
	CASE CHOIX OF
1: BEGIN 
     WRITELN ( ' Vous voulez faire un transfert . ') ;
    END ;
 2: BEGIN 
        WRITELN  ( ' Vous souhaitez consulter votre solde ' ) ;
    END ;
3: BEGIN 
        WRITELN ( ' Merci pour votre fid‚lit‚ ' ) ;
    END
ELSE  
WRITELN ( 'Mauvais choix tapez 1,2 ou 3' ) ;
END ;
UNTIL ( choix =3 ) ;
END.
