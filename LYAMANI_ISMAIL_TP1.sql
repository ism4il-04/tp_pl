-- 2.a
DECLARE

TYPE aero_reco IS RECORD(code VARCHAR2(3), nom VARCHAR2(100), ville VARCHAR2(50), pays VARCHAR2(30), nbr_pistes NUMBER(2,0) );
TYPE tab_aero IS TABLE OF aero_reco;

-- 2.b
DECLARE

TYPE aero_reco IS RECORD(code VARCHAR2(3), nom VARCHAR2(100), ville VARCHAR2(50), pays VARCHAR2(30), nbr_pistes NUMBER(2,0) );
TYPE tab_aero IS TABLE OF aero_reco;

v_aeroport tab_aero := tab_aero(NULL,NULL,NULL);


BEGIN

--insertion
v_aeroport(1).code:='100';
v_aeroport(1).nom:='Mohammed 6';
v_aeroport(1).ville:='Rabat';
v_aeroport(1).pays:='Maroc';
v_aeroport(1).nbr_pistes:=5;

v_aeroport(2).code:='101';
v_aeroport(2).nom:='Ismail';
v_aeroport(2).ville:='Kenitra';
v_aeroport(2).pays:='Maroc';
v_aeroport(2).nbr_pistes:=5;

v_aeroport(3).code:='102';
v_aeroport(3).nom:='Najibe';
v_aeroport(3).ville:='Paris';
v_aeroport(3).pays:='France';
v_aeroport(3).nbr_pistes:=8;

--affichage
DBMS_OUTPUT.PUT_LINE('le premier aeroport est: code:'
||v_aeroport(1).code||' nom: '||
v_aeroport(1).nom||' ville: '||
v_aeroport(1).ville||' pays: '||
v_aeroport(1).pays||' nombre des pistes: '||
v_aeroport(1).nbr_pistes);
DBMS_OUTPUT.PUT_LINE('le deuxième aeroport est: code:'||
v_aeroport(2).code||' nom: '||
v_aeroport(2).nom||' ville: '||
v_aeroport(2).ville||' pays: '||
v_aeroport(2).pays||' nombre des pistes: '||
v_aeroport(2).nbr_pistes);
DBMS_OUTPUT.PUT_LINE('le troisième aeroport est: code:'||
v_aeroport(3).code||' nom: '||
v_aeroport(3).nom||' ville: '||
v_aeroport(3).ville||' pays: '||
v_aeroport(3).pays||' nombre des pistes: '||
v_aeroport(3).nbr_pistes);

END;
/

-- 2.c
DECLARE

TYPE aero_reco IS RECORD(code VARCHAR2(3), nom VARCHAR2(100), ville VARCHAR2(50), pays VARCHAR2(30), nbr_pistes NUMBER(2,0) );
TYPE tab_aero IS TABLE OF aero_reco;

v_aeroport tab_aero := tab_aero(NULL,NULL,NULL);


BEGIN

--insertion
v_aeroport(1).code:='100';
v_aeroport(1).nom:='Mohammed 6';
v_aeroport(1).ville:='Rabat';
v_aeroport(1).pays:='Maroc';
v_aeroport(1).nbr_pistes:=5;

v_aeroport(2).code:='101';
v_aeroport(2).nom:='Ismail';
v_aeroport(2).ville:='Kenitra';
v_aeroport(2).pays:='Maroc';
v_aeroport(2).nbr_pistes:=5;

v_aeroport(3).code:='102';
v_aeroport(3).nom:='Najibe';
v_aeroport(3).ville:='Paris';
v_aeroport(3).pays:='France';
v_aeroport(3).nbr_pistes:=8;

--affichage
DBMS_OUTPUT.PUT_LINE('le premier aeroport est: code:'
||v_aeroport(1).code||' nom: '||
v_aeroport(1).nom||' ville: '||
v_aeroport(1).ville||' pays: '||
v_aeroport(1).pays||' nombre des pistes: '||
v_aeroport(1).nbr_pistes);
DBMS_OUTPUT.PUT_LINE('le deuxième aeroport est: code:'||
v_aeroport(2).code||' nom: '||
v_aeroport(2).nom||' ville: '||
v_aeroport(2).ville||' pays: '||
v_aeroport(2).pays||' nombre des pistes: '||
v_aeroport(2).nbr_pistes);
DBMS_OUTPUT.PUT_LINE('le troisième aeroport est: code:'||
v_aeroport(3).code||' nom: '||
v_aeroport(3).nom||' ville: '||
v_aeroport(3).ville||' pays: '||
v_aeroport(3).pays||' nombre des pistes: '||
v_aeroport(3).nbr_pistes);

--count
v_count := v_aeroport.COUNT;

--affichage
DBMS_OUTPUT.PUT_LINE('le nombre des aeroports est: ' || v_count);

END;
/

-- 3 
DECLARE

TYPE tab_aero IS TABLE OF AEROPORT%ROWTYPE;


v_aeroport tab_aero := tab_aero(NULL,NULL,NULL);

v_count NUMBER(5,0):=0;

BEGIN

--insertion
v_aeroport(1).CODE_AEROPORT:='100';
v_aeroport(1).NOM_AEROPORT:='Mohammed 6';
v_aeroport(1).VILLE:='Rabat';
v_aeroport(1).PAYS:='Maroc';
v_aeroport(1).NOMBRE_PISTES:=5;

v_aeroport(2).CODE_AEROPORT:='101';
v_aeroport(2).NOM_AEROPORT:='Ismail';
v_aeroport(2).VILLE:='Kenitra';
v_aeroport(2).PAYS:='Maroc';
v_aeroport(2).NOMBRE_PISTES:=5;

v_aeroport(3).CODE_AEROPORT:='102';
v_aeroport(3).NOM_AEROPORT:='Najibe';
v_aeroport(3).VILLE:='Paris';
v_aeroport(3).PAYS:='France';
v_aeroport(3).NOMBRE_PISTES:=8;

--count
v_count := v_aeroport.COUNT;

--affichage
DBMS_OUTPUT.PUT_LINE('le premier aeroport est: code:'
||v_aeroport(1).CODE_AEROPORT||' nom: '||
v_aeroport(1).NOM_AEROPORT||' ville: '||
v_aeroport(1).VILLE||' pays: '||
v_aeroport(1).PAYS||' nombre des pistes: '||
v_aeroport(1).NOMBRE_PISTES);
DBMS_OUTPUT.PUT_LINE('le deuxième aeroport est: code:'||
v_aeroport(2).CODE_AEROPORT||' nom: '||
v_aeroport(2).NOM_AEROPORT||' ville: '||
v_aeroport(2).VILLE||' pays: '||
v_aeroport(2).PAYS||' nombre des pistes: '||
v_aeroport(2).NOMBRE_PISTES);
DBMS_OUTPUT.PUT_LINE('le troisième aeroport est: code:'||
v_aeroport(3).CODE_AEROPORT||' nom: '||
v_aeroport(3).NOM_AEROPORT||' ville: '||
v_aeroport(3).VILLE||' pays: '||
v_aeroport(3).PAYS||' nombre des pistes: '||
v_aeroport(3).NOMBRE_PISTES);

DBMS_OUTPUT.PUT_LINE('le nombre des aeroports est: ' || v_count);

END;
/

--4.a)
DECLARE
    v_num_vol VOL.ID_VOL%TYPE;
    v_marque AVION.MARQUE%TYPE;
    v_pilote PILOTE.NOM%TYPE;
BEGIN
    -- Saisie utilisateur
    v_num_vol := '&num_vol';

    SELECT a.MARQUE, p.NOM
    INTO v_marque, v_pilote
    FROM VOL v
    JOIN AVION a ON v.N_AVION = a.ID_AV
    JOIN PILOTE p ON v.N_PILOTE = p.ID_PIL
    WHERE v.ID_VOL = v_num_vol;

    DBMS_OUTPUT.PUT_LINE('Vol : ' || v_num_vol);
    DBMS_OUTPUT.PUT_LINE('Marque avion : ' || v_marque);
    DBMS_OUTPUT.PUT_LINE('Nom pilote : ' || v_pilote);

END;
/

--4.b)
DECLARE
    TYPE vol_rec IS RECORD (
        avion_marque AVION.MARQUE%TYPE,
        pilote_nom PILOTE.NOM%TYPE
    );

    record_info vol_rec;
    v_num_vol VOL.ID_VOL%TYPE;
BEGIN
    v_num_vol := '&num_vol';

    SELECT a.MARQUE, p.NOM
    INTO record_info
    FROM VOL v
    JOIN AVION a ON v.N_AVION = a.ID_AV
    JOIN PILOTE p ON v.N_PILOTE = p.ID_PIL
    WHERE v.ID_VOL = v_num_vol;

    DBMS_OUTPUT.PUT_LINE('Vol : ' || v_num_vol);
    DBMS_OUTPUT.PUT_LINE('Marque avion : ' || record_info.avion_marque);
    DBMS_OUTPUT.PUT_LINE('Pilote : ' || record_info.pilote_nom);
    
END;
/

--5.a) 
DECLARE
    v_capacite AVION.CAPACITE%TYPE := 600;
BEGIN
    UPDATE AVION
    SET CAPACITE = v_capacite
    WHERE MARQUE = 'A380';

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE('mise à jour effectuée, nouvelle capacité = ' || v_capacite);
    ELSE
        DBMS_OUTPUT.PUT_LINE('aucun avion A380 trouvé.');
    END IF;

    --5.b)

    INSERT INTO PASSAGER(ID_PAS, NOM, PRENOM, AGE, VILLE, EMAIL, TELEPHONE, NUMERO_PASSPORT, HEURE_VOLS, PROGRAMME_FIDELITE)
    VALUES(9, 'LYAMANI', 'ISMAIL', '21', 'KENITRA', 'ismaillyamanigmail.com','+212-623152319','P151932',16,'Standard');

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Passager inséré avec succès.');
    END IF;
  
END;
/

-- 6)
DECLARE
    v_passager PASSAGER%ROWTYPE;
BEGIN
    SELECT *
    INTO v_passager
    FROM PASSAGER
    WHERE HEURE_VOLS=(SELECT MAX(HEURE_VOLS) FROM PASSAGER);
    
    DBMS_OUTPUT.PUT_LINE('Passager N°' || v_passager.ID_PAS);
    DBMS_OUTPUT.PUT_LINE('Nom complet : ' || v_passager.NOM || ' ' || v_passager.PRENOM);
    DBMS_OUTPUT.PUT_LINE('Age : ' || v_passager.AGE);
    DBMS_OUTPUT.PUT_LINE('Ville : ' || v_passager.VILLE);
    DBMS_OUTPUT.PUT_LINE('Email : ' || v_passager.EMAIL);
    DBMS_OUTPUT.PUT_LINE('Téléphone : ' || v_passager.TELEPHONE);
    DBMS_OUTPUT.PUT_LINE('Passport : ' || v_passager.NUMERO_PASSPORT);
    DBMS_OUTPUT.PUT_LINE('Heures de vol : ' || v_passager.HEURE_VOLS);
    DBMS_OUTPUT.PUT_LINE('Programme fidélité : ' || v_passager.PROGRAMME_FIDELITE);

END;
/