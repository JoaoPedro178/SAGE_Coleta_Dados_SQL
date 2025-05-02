#!/bin/bash

APLICACAO="/home/celeo/CELEO/Coleta_Dados_SQL_1"
BH_CHAVE="$APLICACAO/TEMP/bh_chave"

for ID_BH in $(cat ./lista_id); do
	psql -U postgres -d bhceleo_rtnp_sage -c "\copy (\
			      SELECT bh_chave\
			      FROM pas_r\
			      WHERE TRIM(UPPER(id)) = '$ID_BH'\
			      ) TO '$BH_CHAVE';"
	
	TEMP_BH_CHAVE=$(cat $BH_CHAVE)

	echo "$ID_BH,$TEMP_BH_CHAVE"
	
	psql -U postgres -d bhceleo_rtnp_sage -c "\copy (\
                              SELECT bh_dthr, valor\
			      FROM pas_h\
                              WHERE bh_dthr >= NOW() - interval '2 months'\
			      AND bh_dthr < NOW()\
		 	      AND bh_chave = $TEMP_BH_CHAVE\
			      ORDER BY bh_dthr\
			      ) TO '/home/celeo/CELEO/Coleta_Dados_SQL_1/RESULT/$ID_BH.csv' CSV HEADER;"
done
