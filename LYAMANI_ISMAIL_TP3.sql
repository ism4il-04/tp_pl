-- 1.
DECLARE
CURSOR cur_pilotes IS SELECT * FROM PILOTE ORDER BY heure_vols DESC;
v_pilote PILOTE%ROWTYPE;

BEGIN

OPEN cur_pilotes;

fetch cur_pilotes into v_pilote;

DBMS_OUTPUT.PUT_LINE('Pilote N°1 : ' || v_pilote.NOM || ' - ' || v_pilote.HEURE_VOLS || ' heures.');
                             
CLOSE cur_pilotes;

OPEN cur_pilotes;

LOOP
    FETCH cur_pilotes INTO v_pilote;
    EXIT WHEN cur_pilotes%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE('Rang ' || cur_pilotes%ROWCOUNT || ' : ' || v_pilote.NOM || ' (' || v_pilote.HEURE_VOLS || 'h)');
END LOOP;

CLOSE cur_pilotes;

END;
/


--2.
DECLARE
    CURSOR cur_vols (p_ville VARCHAR2 := 'Casablanca') IS
        SELECT v.*
        FROM vol v JOIN aeroport a ON v.AEROPORT_DEPART=a.CODE_AEROPORT
        WHERE a.ville = p_ville;
    v_vol VOL%ROWTYPE;
    
BEGIN
DBMS_OUTPUT.PUT_LINE('Vols au départ de CASABLANCA :');
OPEN cur_vols;  
LOOP
    FETCH cur_vols INTO v_vol;
    EXIT WHEN cur_vols%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
        'Vol ' || v_vol.ID_VOL ||
        ' | date depart : ' || v_vol.DATE_DEPART ||
        ' | date arrivee : ' || v_vol.DATE_ARRIVEE ||
        ' | aeroport depart : ' || v_vol.aeroport_arrivee ||
        ' | aeroport arrivee : ' || v_vol.aeroport_depart ||
        ' | numero avion : ' || v_vol.N_AVION ||
        ' | numero pilote : ' || v_vol.N_PILOTE ||
        ' | numero compagnie : ' || v_vol.ID_COMPAGNIE ||
        ' | prix de base : ' || v_vol.PRIX_BASE ||
        ' | statut de vol : ' || v_vol.STATUT_VOL
    );
END LOOP;
CLOSE cur_vols;

END;
/

--3)
DECLARE
cursor cur_pilotes is SELECT * from PILOTE FOR UPDATE;
v_diff NUMBER(8,2);

BEGIN

FOR v_pilote IN cur_pilotes
loop

SELECT SUM((DATE_ARRIVEE - DATE_DEPART) * 24)
INTO v_diff
from VOL
where N_PILOTE = v_pilote.ID_PIL;

DBMS_OUTPUT.PUT_LINE('Nom : ' || v_pilote.NOM 
      || ' Heures vols ancienne = ' || v_pilote.HEURE_VOLS 
      || ' Heures vols mis-à-jour = ' || v_diff);

UPDATE pilote
SET heure_vols = v_diff
WHERE CURRENT OF cur_pilotes;

end loop;

COMMIT;
END;
/