PROGRAM Gestion_Comptes ;

TYPE Eclient = RECORD
NumCpt : STRING[10];
NomPre : STRING[10];
Solde : REAL ;

END;

TYPE Eop = RECORD
NumOp : INTEGER;
TypeOp : CHAR;
MontOp : REAL ;
NumCpt : STRING[10] ;

END;

CONST FichClient = 'Client.Fad';
CONST FichOp = 'Operation.Fad';


VAR  FC : FILE OF Eclient ;
FO : FILE OF Eop ;
VC : Eclient ; VO : Eop ; Rep : CHAR ;
i,j : INTEGER ;

BEGIN 
	
 WRITE('cretaion des fichiers') ;
 ASSIGN(FC, FichClient) ;
 ASSIGN(FO, FichOp) ;
 
 REWRITE(FC) ; REWRITE(FO) ;
 
 WRITE('Enregistrement des clients : ') ;
 
 REPEAT 
 
 WRITE('numero compte') ; READ(VC.NumCpt) ;
  WRITE('nom et prenoms') ; READ(VC.NomPre) ;
  WRITE('solde douverture') ; READ(VC.Solde) ;
 WRITE(FC,VC) ;
 WRITE('Autre client o/n ? ') ; READ(Rep) ;
 UNTIL(Rep = 'n')  ;
 
WRITE('enregistrement des operations. ') ; 
i:= 1 ;

REPEAT 

WRITE('operation numero', i ) ;
VO.NumOp := i ;
WRITE('type d operation V ou R : ') ; READ(VO.TypeOp) ;
WRITE('Montant : ') ; READ(VO.MontOp) ;
WRITE('numero du client') ; READ(VO.NumCpt) ;
SEEK(FC, 0) ; READ(FC,VC) ;

WHILE NOT EOF( FC ) AND ( VC.NumCpt <> VO.NumCpt ) DO 
BEGIN 
	READ(FC,VC) ;
	END ; 
 
 IF (VC.NumCpt = VO.NumCpt) THEN 
 BEGIN 
 	
 	IF ( VO.TypeOp = 'v' ) THEN 
 	BEGIN
 		 VC.Solde := VC.Solde + VO.MontOp ;
     END ;
     IF ( VO.TypeOp = 'r' ) THEN 
     BEGIN 
     	VC.Solde := VC.Solde-VO.MontOp ;
    END ;
    
    WRITE('Nouveau solde : ', VC.Solde ) ;
    SEEK(FC, FILEPOS(FC)-1) ;
    WRITE(FC, VC) ;
END ;

WRITE(' Autre opertaion o/n ??  ') ; READ(Rep) ;

UNTIL (Rep = 'n') ; 


CLOSE(FC) ; CLOSE(FO) ;
	
END.