program prg1 ;
const tauxtva=0.18 ;
var MHT:integer ;
TVA, MTTC:real ;
client:string[30] ;
begin
	writeln ( ' Nom du client ' ) ;
	read (client) ;
	writeln  ( ' Montant HT : ' ) ;
	read (MHT ) ;
	TVA:=MHT*TauxTVA ;
	MTTC:=MHT+TVA ;
	writeln ( ' TVA= ', TVA:6:0 , ' F ' ) ;
	writeln ( ' Montant TTC= ', MTTC:6:0 , ' F ' ) ;
end.