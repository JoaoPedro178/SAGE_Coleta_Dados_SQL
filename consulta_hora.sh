#!/bin/bash

APLICACAO="/home/celeo/CELEO/Coleta_Dados_SQL_1/"

for MRID_BH in $(cat ./lista_mrid); do
	psql -q -U postgres -d bhceleo_rtnp_sage -c "\copy (\
			      	SELECT TRIM(id)\
				FROM pas_r\
				WHERE TRIM(bh_mrid) = '$MRID_BH'\
				LIMIT 1\
        		      ) TO '$APLICACAO/TEMP/id' CSV HEADER;"

	BH_ID=$(tail -n 1 $APLICACAO/TEMP/id)

	echo "$BH_ID"

	psql -q -U postgres -d bhceleo_rtnp_sage -c "\copy (\
                              	SELECT h.bh_dthr,h.valor\
				FROM pas_h h, pas_r r\
                              	WHERE TRIM(r.bh_mrid) = '$MRID_BH'\
                              	AND h.bh_dthr >= '2025-01-01 00:00:00-03'\
			     	AND h.bh_dthr < '2025-01-01 23:59:59-03'\
			      	AND h.bh_dthr::TEXT ~ '2025-0[1-7]-[0-9][0-9] [0-9][0-9]:00:00-03'\
		 	      	AND h.bh_chave = r.bh_chave\
			      	ORDER BY h.bh_dthr\
			      ) TO '$APLICACAO/RESULT/$BH_ID' CSV HEADER;"
done
