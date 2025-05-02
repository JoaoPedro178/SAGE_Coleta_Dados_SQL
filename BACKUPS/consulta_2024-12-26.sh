#!/bin/bash

#for ID in $(cat "./lista_id"); do
	
#done

#ID_BH=$(cat ./lista_id)

#echo $ID_BH

for ID_BH in $(cat ./lista_id); do
	echo "$ID_BH"
	psql -U postgres -d bhceleo_rtnp_sage -c "\copy (\
                              SELECT h.bh_dthr,h.valor FROM pas_h h, pas_r r\
                              WHERE trim(upper(r.id)) = '$ID_BH'\
                              AND h.bh_dthr >= '2024-01-01 00:00:00-03'
			      AND h.bh_dthr < '2024-01-31 23:59:59-03'
		 	      AND h.bh_chave = r.bh_chave\
			      ORDER BY h.bh_dthr\
			      ) TO '/home/celeo/CELEO/Coleta_Dados_SQL_1/RESULT/TEMP_$ID_BH.csv' CSV HEADER;"
done
