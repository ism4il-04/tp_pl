create or replace procedure add_reservation(p_id_passager in PASSAGER.ID_PAS%type, p_id_vol VOL.ID_VOL%type, p_id_classe in TYPE_CLASSE.ID_CLASSE%type)
IS
    v_count NUMBER;
    v_date_vol DATE;
    v_id_reservation NUMBER;
    
    --exceptions
    passager_non_trouve EXCEPTION;
    vol_non_trouve EXCEPTION;
    date_non_valid EXCEPTION;
BEGIN

SELECT count(*) into v_count from passager where p_id_passager = id_pas;
if v_count = 0 then 
  RAISE passager_non_trouve;
end if;

SELECT count(*) into v_count from VOL where p_id_vol = ID_VOL;
if v_count = 0 then 
  RAISE vol_non_trouve;
end if;

SELECT DATE_DEPART INTO v_date_vol
    FROM vol
    WHERE id_vol = p_id_vol;

    IF v_date_vol < SYSDATE THEN
        RAISE date_non_valid;
    END IF;
    
v_id_reservation := seq_reservation.NEXTVAL;

INSERT INTO reservation(
        n_reservation,
        n_passager,
        n_vol,
        id_classe,
        date_res,
        statut_reservation
    ) VALUES (
        v_id_reservation,
        p_id_passager,
        p_id_vol,
        p_id_classe,
        SYSDATE,
        'En attente'
    );

EXCEPTION

when passager_non_trouve then
  DBMS_OUTPUT.PUT_LINE('Erreur : Passager introuvable.');
WHEN vol_non_trouve THEN
  DBMS_OUTPUT.PUT_LINE('Erreur : Vol introuvable.');
WHEN date_non_valid THEN
  DBMS_OUTPUT.PUT_LINE('Erreur : Date de vol déjà passée.');
WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('Erreur inconnue : ' || SQLERRM);

END;
/

-- 2
create or replace procedure prime(p_id_pilote IN PILOTE.ID_PIL%TYPE, p_taux IN OUT number)
is
v_salaire PILOTE.SALAIRE%TYPE;

taux_elevee EXCEPTION;
BEGIN

if p_taux > 40 then
  RAISE taux_elevee;
END IF;

select salaire into v_salaire from PILOTE where ID_PIL = p_id_pilote;

v_salaire := v_salaire*(1 + p_taux/100);

update pilote set salaire = v_salaire where ID_PIL = p_id_pilote;

p_taux := v_salaire;

EXCEPTION 

when taux_elevee then
  DBMS_OUTPUT.PUT_LINE('Erreur : Le taux ne doit pas dépasser 40%.');
when others then 
  DBMS_OUTPUT.PUT_LINE('Erreur : ' || SQLERRM);
  
END;
/

-- 2.a
declare 
v_taux number := 30;
v_id_pil number := 2;

begin

prime(v_id_pil, v_taux);
DBMS_OUTPUT.PUT_LINE('Nouveau salaire : ' || v_taux);

END;
/

-- 3
create or replace trigger t_limite_affectation
before insert or update on vol for each row
DECLARE
    v_nb_vols NUMBER;
begin

SELECT count(*) into v_nb_vols FROM vol WHERE N_PILOTE = :NEW.N_PILOTE
  and TO_CHAR(date_depart, 'IW') = TO_CHAR(:NEW.date_depart, 'IW')
  and TO_CHAR(date_depart, 'YYYY') = TO_CHAR(:NEW.date_depart, 'YYYY');
      
if v_nb_vols >=4 then 
  insert into ARCHIVS_VOL values (user, sysdate,new.N_PILOTE,new.DATE_DEPART);
  RAISE_APPLICATION_ERROR(-20003, 'ce pilote est deja affecté au plus de 4 vols');
end if;

END;
/