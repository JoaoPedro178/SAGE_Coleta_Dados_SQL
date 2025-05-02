#!/bin/bash

for ID_BH in $(cat ./lista_id); do
	echo "$ID_BH"
	psql -U postgres -d bhceleo_rtnp_sage -c "\copy (\
                              SELECT h.bh_dthr, h.valor\
			      FROM pas_h_com_flags h, pas_r r\
                              WHERE trim(upper(r.id)) = '$ID_BH'\
                              AND h.bh_dthr >= '2025-01-01 00:00:00-03'\
			      AND h.bh_dthr < '2025-03-06 23:59:59-03'\
		 	      AND h.bh_chave = r.bh_chave\
			      ORDER BY h.bh_dthr\
			      ) TO '/home/celeo/CELEO/Coleta_Dados_SQL_1/RESULT/$ID_BH.csv' CSV HEADER;"
done
