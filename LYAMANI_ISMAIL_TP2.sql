--1.1 (qst 2 de tp1)

DECLARE

TYPE aero_reco IS RECORD(code VARCHAR2(3), nom VARCHAR2(100), ville VARCHAR2(50), pays VARCHAR2(30), nbr_pistes NUMBER(2,0) );
TYPE tab_aero IS TABLE OF aero_reco;

v_aeroport tab_aero := tab_aero(NULL,NULL,NULL);
v_count NUMBER := 0;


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

FOR i in 1..3 LOOP
  DBMS_OUTPUT.PUT_LINE('Aéroport #' || i || ' : ' || 'code: ' ||
    v_aeroport(i).code || ' nom: ' ||
    v_aeroport(i).nom || ' ville: ' || 
    v_aeroport(i).ville||' pays: '||
    v_aeroport(i).pays||' nombre des pistes: '||
    v_aeroport(i).nbr_pistes);
END LOOP;

--count
v_count := v_aeroport.COUNT;

--affichage
DBMS_OUTPUT.PUT_LINE('le nombre des aeroports est: ' || v_count);


END;
/

--1.2 (qst 3 de tp1)
DECLARE

TYPE tab_aero IS TABLE OF AEROPORT%ROWTYPE;


v_aeroport tab_aero := tab_aero(NULL,NULL,NULL);

v_count NUMBER:=0;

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

FOR i in 1..3 LOOP
  DBMS_OUTPUT.PUT_LINE('Aéroport #' || i || ' : ' || 'code: ' ||
    v_aeroport(i).CODE_AEROPORT || ' nom: ' ||
    v_aeroport(i).NOM_AEROPORT || ' ville: ' || 
    v_aeroport(i).VILLE||' pays: '||
    v_aeroport(i).PAYS||' nombre des pistes: '||
    v_aeroport(i).NOMBRE_PISTES);
END LOOP;

--count
v_count := v_aeroport.COUNT;

--affichage
DBMS_OUTPUT.PUT_LINE('le nombre des aeroports est: ' || v_count);

END;
/


-- 2)
DECLARE
    TYPE tab_pilotes IS TABLE OF pilote%ROWTYPE;
    v_pilotes tab_pilotes;

    v_index      NUMBER := 0;
    v_bonus    NUMBER;
BEGIN
    SELECT * BULK COLLECT INTO v_pilotes FROM pilote;

    WHILE v_index < v_pilotes.COUNT LOOP
        v_index := v_index + 1;

        CASE
            WHEN v_pilotes(v_index).age < 30 THEN
                v_bonus := v_pilotes(v_index).salaire * 0.05;

            WHEN v_pilotes(v_index).age BETWEEN 30 AND 50 THEN
                v_bonus := v_pilotes(v_index).salaire * 0.10;

            ELSE
                v_bonus := v_pilotes(v_index).salaire * 0.15;
        END CASE;

        DBMS_OUTPUT.PUT_LINE(
            'Nom: ' || v_pilotes(v_index).nom ||
            ' | age: ' || v_pilotes(v_index).age ||
            ' | salaire sans bonus: ' || v_pilotes(v_index).salaire ||
            ' | bonus: ' || v_bonus ||
            ' | nouveau salaire: ' ||
              (v_pilotes(v_index).salaire + v_bonus)
        );
    END LOOP;
END;
/


--3) 
DECLARE
    TYPE rec_pilote IS RECORD(nom VARCHAR2(50), salaire  NUMBER(8,2), hvols NUMBER(6,0));

    TYPE tab_pilote IS TABLE OF rec_pilote;
    pilotes tab_pilote;

BEGIN

    SELECT NOM, SALAIRE, HEURE_VOLS BULK COLLECT INTO pilotes FROM PILOTE;
    
     FOR i IN 1 .. pilotes.COUNT LOOP
        -- 3.a)
        DBMS_OUTPUT.PUT_LINE('Pilote: ' || pilotes(i).nom || ', Salaire: ' || pilotes(i).salaire);
       --3.b)
        CASE
            WHEN pilotes(i).hvols < 30000 THEN
                DBMS_OUTPUT.PUT_LINE('Niveau: Débutant');
            WHEN pilotes(i).hvols BETWEEN 30000 AND 70000 THEN
                DBMS_OUTPUT.PUT_LINE('Niveau: Expérimenté');
            ELSE
                DBMS_OUTPUT.PUT_LINE('Niveau: Expert');
        END CASE;

        DBMS_OUTPUT.PUT_LINE('<==========================>');

    END LOOP;

END;
/


--4) 
DECLARE
   v_date_depart   VOL.DATE_DEPART%TYPE;
   v_statut        VOL.STATUT_VOL%TYPE;
   v_exist         NUMBER;

   v_ok_date_res   BOOLEAN := TRUE;
   v_ok_vol        BOOLEAN := TRUE;
   v_ok_dispo      BOOLEAN := TRUE;
   v_ok_delai      BOOLEAN := TRUE;

   v_nb_jours      NUMBER;
BEGIN
   DBMS_OUTPUT.PUT_LINE('========================================');
   DBMS_OUTPUT.PUT_LINE('CREATION DE RESERVATION');
   DBMS_OUTPUT.PUT_LINE('========================================');

   -- Vérifier la date de réservation
   IF TO_DATE('&date_res','YYYY-MM-DD') < SYSDATE THEN
      v_ok_date_res := FALSE;
   END IF;

   IF v_ok_date_res THEN
      DBMS_OUTPUT.PUT_LINE('✓ Date de réservation valide');
   ELSE
      DBMS_OUTPUT.PUT_LINE('✗ Date de réservation NON valide');
   END IF;

   -- Vérifier l'existence du vol
   SELECT COUNT(*) INTO v_exist
   FROM VOL
   WHERE id_vol = '&id_vol';

   IF v_exist = 0 THEN
      v_ok_vol := FALSE;
      DBMS_OUTPUT.PUT_LINE('✗ ERREUR: Vol non trouvé');
   ELSE
      DBMS_OUTPUT.PUT_LINE('✓ Vol trouvé');

      -- Infos du vol
      SELECT date_depart, statut_vol
      INTO v_date_depart, v_statut
      FROM VOL
      WHERE id_vol = '&id_vol';

      -- Vérifier disponibilité
      IF v_statut = 'Programmé' THEN
         DBMS_OUTPUT.PUT_LINE('✓ Vol disponible (statut: Programmé)');
      ELSE
         v_ok_dispo := FALSE;
         DBMS_OUTPUT.PUT_LINE('✗ ERREUR: Vol non disponible');
      END IF;

      -- Vérifier délai (>= 2 jours)
      v_nb_jours := v_date_depart - TO_DATE('&date_res','YYYY-MM-DD');

      IF v_nb_jours < 2 THEN
         v_ok_delai := FALSE;
         DBMS_OUTPUT.PUT_LINE(
           '✗ ERREUR: Réservation doit être faite au moins 2 jours avant le départ'
         );
         DBMS_OUTPUT.PUT_LINE(
           '(Seulement ' || FLOOR(v_nb_jours) || ' jour(s) avant le départ)'
         );
      ELSE
         DBMS_OUTPUT.PUT_LINE('✓ Délai de réservation respecté');
      END IF;
   END IF;

   DBMS_OUTPUT.PUT_LINE('========================================');

   -- Insertion + Commit / Rollback
   IF v_ok_date_res AND v_ok_vol AND v_ok_dispo AND v_ok_delai THEN
      INSERT INTO RESERVATION
      VALUES (&num_passager, '&id_vol', TO_DATE('&date_res','YYYY-MM-DD'));

      IF SQL%ROWCOUNT = 1 THEN
         COMMIT;
         DBMS_OUTPUT.PUT_LINE('RESERVATION EFFECTUEE');
      ELSE
         ROLLBACK;
         DBMS_OUTPUT.PUT_LINE('RESERVATION NON EFFECTUEE');
      END IF;
   ELSE
      ROLLBACK;
      DBMS_OUTPUT.PUT_LINE('RESERVATION NON EFFECTUEE');
      DBMS_OUTPUT.PUT_LINE('========================================');
      DBMS_OUTPUT.PUT_LINE('Veuillez corriger les erreurs ci-dessus');
   END IF;

   DBMS_OUTPUT.PUT_LINE('========================================');
END;
/
