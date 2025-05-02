#!/bin/bash

APLICACAO="/home/celeo/CELEO/Coleta_Dados_SQL_1"

for BH_MRID in $(cat $APLICACAO/lista_mrid); do
	psql -q -U postgres -d bhceleo_rtnp_sage -c "\copy (\
			      SELECT TRIM(id),bh_chave\
			      FROM pas_r\
			      WHERE TRIM(bh_mrid) = '$BH_MRID'\
			      ) TO '$APLICACAO/TEMP/bh_chave' WITH DELIMITER ',';"
	
	ID_BH=$(cat $APLICACAO/TEMP/bh_chave | cut -d, -f1)
	BH_CHAVE=$(cat $APLICACAO/TEMP/bh_chave | cut -d, -f2)

	echo "$ID_BH"
	
	psql -q -U postgres -d bhceleo_rtnp_sage -c "\copy (\
                              SELECT bh_dthr, valor\
			      FROM pas_h\
                              WHERE bh_dthr >= NOW() - interval '1 day'\
			      AND bh_dthr < NOW()\
		 	      AND bh_chave = $BH_CHAVE\
			      ORDER BY bh_dthr\
			      ) TO '$APLICACAO/RESULT/$ID_BH.csv' CSV HEADER;"
done
