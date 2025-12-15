# 📘 PL/SQL – Travaux Pratiques (TP)

> Ce document regroupe les notions, exemples et remarques que j'ai appris lors des cours de **PL/SQL**.

---

## 🧾 Informations générales

* **Module** : Administration des Bases de Données
* **Établissement** : ENSA Tétouan
* **Cours** : Partie 1, 2 et 3 de PL/SQL
* **Année universitaire** : 2025/2026
* **Encadré par** : Pr. MESMOUDI Yasser

---

## 1. Notions de base

### Syntaxe générale

```sql
-- Syntaxe générale
DECLARE
    -- Déclarations des variables
BEGIN
    -- Instructions
EXCEPTION
    -- Gestion des exceptions
END;
/
```

---

### Exemple simple

```sql
DECLARE
    v_message VARCHAR2(50) := 'Hello PL/SQL';
BEGIN
    DBMS_OUTPUT.PUT_LINE(v_message);
END;
/
```

---

## 2. Variables

Les variables sont déclarées dans la section **DECLARE**, avant l'utilisation.

### Types définis par les utilisateurs

```sql
DECLARE
    SUBTYPE nv_type IS NUMBER(2,0);
```

### Les enregistrements (records)

Un enregistrement ou record est un type composé d'autres types qui permet de stocker des données structurées.

```sql
DECLARE
    TYPE Etudiant_record IS RECORD(
        apogee NUMBER(8,0), 
        nom_complet VARCHAR2(50)
    );
```

### Les collections

Une collection est un groupe d'éléments de types de données homogènes. Il comprend généralement des tableaux d'éléments, chacun des éléments a un indice particulier qui reflète sa position. Il existe trois types de collection.

#### Tableaux pré-dimensionnés (VARRAY)

Tableaux avec une taille spécifiée à la déclaration.

**Exemples différentes de déclaration et utilisation des VARRAY (initialisé dès le début, ou après BEGIN) :**

```sql
DECLARE
    TYPE tableau IS VARRAY(TAILLE) OF NUMBER(2,0);
    v_tab tableau := tableau(NULL,NULL,NULL);
```

```sql
DECLARE
    TYPE tableau IS VARRAY(TAILLE) OF NUMBER(2,0);
    v_tab tableau;
BEGIN
    v_tab := tableau(); -- Initialisation
    v_tab.extend(3);
END;
/
```

#### Les tableaux associatifs (INDEX BY TABLE)

Ensemble de paires clé-valeur. Ses valeurs sont de type données et seront accessibles via un indice. Cet indice peut être **numérique** ou bien une **chaîne de caractères**.

**Exemple de déclaration de deux tableaux indexés :**

```sql
DECLARE
    TYPE tableau_index_num IS TABLE OF NUMBER(2,0) INDEX BY PLS_INTEGER;
    TYPE tableau_index_char IS TABLE OF NUMBER(2,0) INDEX BY VARCHAR2(50);
    v_tab_1 tableau_index_num;
    v_tab_2 tableau_index_char;
```

#### Table imbriquée (Nested table)

Comme un tableau (VARRAY) à une dimension avec un nombre arbitraire d'éléments.

```sql
DECLARE
    TYPE tableau IS TABLE OF NUMBER(2,0);
    v_tab tableau;
BEGIN
    v_tab := tableau(); -- Initialisation
    v_tab.extend(3);
END;
/
```

### Informations sur les collections

> VARRAY et Nested table doivent être initialisés avant de les utiliser et ceci est fait à l'aide d'un constructeur. Un tableau associatif (INDEX BY TABLE) n'a pas besoin de constructeur pour initialiser ses éléments.

| Notion | VARRAY | Nested Table | INDEX BY TABLE |
|------|--------|--------------|-------------------------------|
| Initialisation par constructeur | ✅ Oui | ✅ Oui | ❌ Non |
| Nombre d'éléments déclaré | ✅ Fixe (défini à la création) | ❌ Non | ❌ Non |
| Taille dynamique | ❌ Non | ✅ Oui | ✅ Oui |
| Densité des indices | ✅ Toujours dense (indices consécutifs) | ⚠ Dense au départ, peut devenir rare | ❌ Pas forcément dense |
| Suppression d'éléments | ❌ Limitée (reste dense) | ✅ Possible → indices non consécutifs | ✅ Possible |
| Type d'index | Numérique | Numérique | Numérique ou VARCHAR2 |
| Stockable en base de données | ✅ Oui | ✅ Oui | ❌ Non |
| Utilisation du constructeur | Obligatoire avant usage | Obligatoire avant usage | Non requis |

### Manipulation des collections

Parmi les méthodes existantes pour manipuler les collections, on trouve :

#### `COUNT`

La méthode `COUNT` permet de retourner le nombre d'éléments présents dans une collection.

```sql
DECLARE
    TYPE t_tab IS TABLE OF NUMBER;
    tab t_tab := t_tab(10, 20, 30);
BEGIN
    DBMS_OUTPUT.PUT_LINE(tab.COUNT); -- 3
END;
```

#### `FIRST` et `LAST`

Permettent d'obtenir respectivement l'indice du premier et du dernier élément de la collection.

```sql
DECLARE
    TYPE t_tab IS TABLE OF NUMBER;
    tab t_tab := t_tab(5, 10, 15);
BEGIN
    DBMS_OUTPUT.PUT_LINE(tab.FIRST); -- 1
    DBMS_OUTPUT.PUT_LINE(tab.LAST);  -- 3
END;
```

#### `EXISTS(n)`

Permet de vérifier si un élément d'indice `n` existe dans la collection.

```sql
DECLARE
    TYPE t_tab IS TABLE OF NUMBER;
    tab t_tab := t_tab(100, 200);
BEGIN
    IF tab.EXISTS(2) THEN
        DBMS_OUTPUT.PUT_LINE('L''élément existe');
    END IF;
END;
```

#### `PRIOR` et `NEXT`

Permettent de se déplacer dans une collection en obtenant l'indice précédent ou suivant de n. Elles sont particulièrement utiles lorsque la collection n'est pas dense.

```sql
DECLARE
    TYPE t_tab IS TABLE OF NUMBER;
    tab t_tab := t_tab(10, 20, 30);
    i PLS_INTEGER;
BEGIN
    i := tab.FIRST;
    DBMS_OUTPUT.PUT_LINE(tab.NEXT(i)); -- 2
    
    i := tab.LAST;
    DBMS_OUTPUT.PUT_LINE(tab.PRIOR(i)); -- 2
END;
```

#### `EXTEND`

Permet d'augmenter la taille d'une collection (VARRAY ou Nested Table).

```sql
DECLARE
    TYPE t_tab IS TABLE OF NUMBER;
    tab t_tab := t_tab();
BEGIN
    tab.EXTEND(3); -- Ajoute 3 éléments
    tab(1) := 100;
    tab(2) := 200;
    tab(3) := 300;
END;
```

#### `DELETE`

Permet de supprimer des éléments d'une collection.

```sql
DECLARE
    TYPE t_tab IS TABLE OF NUMBER;
    tab t_tab := t_tab(10, 20, 30);
BEGIN
    tab.DELETE(2); -- Supprime l'élément à l'indice 2
    DBMS_OUTPUT.PUT_LINE(tab.COUNT); -- 2
END;
```

### Variables basées

On peut déclarer une variable ayant le même type d'une colonne de table ou d'une autre variable déjà définie en utilisant l'attribut `%TYPE` ou bien ayant la même structure d'une ligne de table ou un Curseur/variable de curseur en utilisant l'attribut `%ROWTYPE`.

```sql
DECLARE
    v_nom ETUDIANT.NOM%TYPE;
    v_etudiant ETUDIANT%ROWTYPE;
```

---

### Les ordres `INSERT`, `UPDATE` et `DELETE` en PL/SQL

Les ordres SQL `INSERT`, `UPDATE` et `DELETE` permettent de manipuler les données d'une table directement depuis un bloc PL/SQL. Après leur exécution, Oracle met à disposition des **attributs SQL implicites** permettant de vérifier le résultat de l'opération.

---

### Affectation via `SELECT ... INTO`

L'instruction `SELECT ... INTO` permet d'affecter le résultat d'une requête SQL à une ou plusieurs variables PL/SQL.

```sql
DECLARE
    v_nom employes.nom%TYPE;
BEGIN
    SELECT nom
    INTO v_nom
    FROM employes
    WHERE id_emp = 1;
    
    DBMS_OUTPUT.PUT_LINE(v_nom);
END;
```

> ⚠️ Le `SELECT INTO` doit retourner **une seule ligne**, sinon une exception est levée (`NO_DATA_FOUND` ou `TOO_MANY_ROWS`).

### Affectation via `BULK COLLECT`

L'instruction `BULK COLLECT` permet de récupérer plusieurs lignes à la fois depuis une requête SQL vers une collection PL/SQL. Elle améliore considérablement les performances en réduisant les allers-retours entre SQL et PL/SQL.

```sql
DECLARE
    TYPE t_noms IS TABLE OF employes.nom%TYPE;
    noms t_noms;
BEGIN
    SELECT nom
    BULK COLLECT INTO noms
    FROM employes;
    
    DBMS_OUTPUT.PUT_LINE('Nombre d''employés : ' || noms.COUNT);
END;
```

### Quelques attributs des ordres SQL

Après l'exécution d'un `INSERT`, `UPDATE` ou `DELETE`, Oracle fournit automatiquement des attributs permettant de connaître l'impact de l'opération.

**`SQL%FOUND`** (type BOOLEAN)

Renvoie TRUE si la dernière instruction INSERT, UPDATE ou DELETE a modifié au moins une ligne, sinon il retourne FALSE.

```sql
BEGIN
    UPDATE employes
    SET salaire = salaire + 500
    WHERE id_emp = 10;
    
    IF SQL%FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Mise à jour effectuée');
    END IF;
END;
```

**`SQL%NOTFOUND`** (type BOOLEAN)

Renvoie TRUE si la dernière instruction n'a modifié aucune ligne.

**`SQL%ROWCOUNT`** (type NUMBER)

Renvoie le nombre de lignes modifiées par la dernière instruction SQL.

```sql
BEGIN
    UPDATE employes SET salaire = salaire * 1.1;
    
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' lignes ont été mises à jour');
END;
```

**`SQL%ISOPEN`** (type BOOLEAN)

Toujours FALSE pour les curseurs implicites.

---

## 3. Structures de contrôle

### 🔹 Condition (IF)

```sql
IF condition THEN
    -- instructions
ELSIF autre_condition THEN
    -- instructions
ELSE
    -- instructions
END IF;
```

### 🔹 Condition (SIMPLE CASE)

```sql
DECLARE
    grade NUMBER(1,0) := 3;
BEGIN
    CASE grade
        WHEN 1 THEN DBMS_OUTPUT.PUT_LINE('Grade 1');
        WHEN 2 THEN DBMS_OUTPUT.PUT_LINE('Grade 2');
        WHEN 3 THEN DBMS_OUTPUT.PUT_LINE('Grade 3');
        ELSE DBMS_OUTPUT.PUT_LINE('Autre grade');
    END CASE;
END;
/
```

### 🔹 Condition (SEARCHED CASE)

```sql
DECLARE
    grade NUMBER(1,0) := 3;
BEGIN
    CASE 
        WHEN grade = 1 THEN DBMS_OUTPUT.PUT_LINE('Grade 1');
        WHEN grade = 2 THEN DBMS_OUTPUT.PUT_LINE('Grade 2');
        WHEN grade = 3 THEN DBMS_OUTPUT.PUT_LINE('Grade 3');
        ELSE DBMS_OUTPUT.PUT_LINE('Autre grade');
    END CASE;
END;
/
```

---

### 🔹 Boucles

#### LOOP

On peut sortir de boucle avec `EXIT` ou `EXIT WHEN`.

```sql
LOOP
    -- instructions
    EXIT;
END LOOP;
```

```sql
DECLARE
    compteur NUMBER := 0;
BEGIN
    LOOP
        compteur := compteur + 1;
        DBMS_OUTPUT.PUT_LINE(compteur);
        EXIT WHEN compteur >= 5;
    END LOOP;
END;
```

#### WHILE

L'instruction cible est exécutée tant qu'une condition donnée est vraie.

```sql
WHILE condition LOOP
    -- instructions
END LOOP;
```

```sql
DECLARE
    i NUMBER := 1;
BEGIN
    WHILE i <= 5 LOOP
        DBMS_OUTPUT.PUT_LINE('i = ' || i);
        i := i + 1;
    END LOOP;
END;
```

#### FOR

```sql
FOR i IN 1..10 LOOP
    -- instructions
END LOOP;
```

```sql
-- Boucle inversée
FOR i IN REVERSE 1..5 LOOP
    DBMS_OUTPUT.PUT_LINE(i); -- Affiche 5, 4, 3, 2, 1
END LOOP;
```

---

## 4. Demande de saisie

Pour demander à un utilisateur de saisir une valeur pour une variable :

```sql
DECLARE
    v_num NUMBER;
    v_char VARCHAR2(50);
BEGIN
    -- Saisie utilisateur
    v_num := &num;
    v_char := '&char';
    
    DBMS_OUTPUT.PUT_LINE('Nombre : ' || v_num);
    DBMS_OUTPUT.PUT_LINE('Chaîne : ' || v_char);
END;
```

---

## 5. Les curseurs

### Qu'est-ce qu'un curseur ?

Le SGBD Oracle utilise des zones mémoires dédiées au traitement et l'exécution des requêtes SQL. Ces zones mémoire de taille fixe contenant le résultat de requêtes SQL sont utilisées pour interpréter et analyser les ordres SQL.

Le **curseur** (Cursor) permet de nommer ces zones appelées aussi **zone de contexte** pour pouvoir accéder aux données résultantes et les traiter ainsi ligne par ligne.

Plus précisément, un curseur permet de "récupérer" un ensemble de tuples, résultat d'une requête d'interrogation sur la base de données et de les manipuler d'une manière procédurale, en balayant un par un les tuples/enregistrements.

### Utilisation d'un curseur explicite

L'utilisation d'un curseur passe par quatre étapes :

1. **Déclaration (DECLARE)** : Pour pouvoir manipuler un curseur explicite, il faut tout d'abord le déclarer dans le bloc DECLARE.
2. **Ouverture (OPEN)** : Pour pouvoir travailler avec ce type de curseur, il faut l'ouvrir en utilisant la méthode OPEN.
3. **Traitement (FETCH)** : On peut manipuler les données contenues dans un curseur en utilisant la méthode FETCH.
4. **Fermeture (CLOSE)** : Après avoir fini le traitement des données contenues dans le curseur, on peut le fermer explicitement à l'aide de la méthode CLOSE.

### Déclaration d'un curseur

La déclaration d'un curseur permet de le nommer et de lui associer ainsi le résultat d'une requête SELECT. Il est défini dans la partie DECLARE.

**Exemples :**

```sql
-- Curseur simple sans arguments
CURSOR cur_clients IS 
    SELECT * FROM clients;

-- Curseur avec arguments
CURSOR cur_clients (var_ville clients.ville%TYPE) IS 
    SELECT * FROM clients WHERE ville = var_ville;
```

### Ouverture d'un curseur

L'ouverture du curseur permet d'exécuter l'ordre SQL associé à ce dernier et d'allouer ainsi la zone mémoire nécessaire. Elle est faite dans la partie BEGIN d'un bloc PL/SQL.

**Exemple :**

```sql
DECLARE
    CURSOR cur_clients (var_ville clients.ville%TYPE) IS 
        SELECT * FROM clients WHERE ville = var_ville;
BEGIN
    OPEN cur_clients('TETOUAN');
    -- ...
END;
/
```

### L'ordre des paramètres d'un curseur

Il existe deux types d'affectation de valeur aux paramètres :

1. **Affectation par position** : le paramètre effectif est substitué par la valeur formelle
2. **Affectation par nom** : le paramètre actuel est substitué par la valeur formelle à l'aide du symbole de flèche (`=>`)

L'ordre spécifié dans la déclaration des paramètres de curseur doit être respecté lors de l'ouverture du curseur.

On peut mélanger les deux types d'affectation ; cependant, la **notation de position doit précéder** la notation nommée.

**Exemple :**

```sql
DECLARE
    CURSOR cur_exemple (p_id NUMBER, p_nom VARCHAR2) IS
        SELECT * FROM employes WHERE id = p_id AND nom = p_nom;
BEGIN
    -- Affectation par position
    OPEN cur_exemple(10, 'DUPONT');
    
    -- Affectation par nom
    OPEN cur_exemple(p_id => 10, p_nom => 'DUPONT');
    
    -- Mixte (position puis nom)
    OPEN cur_exemple(10, p_nom => 'DUPONT');
END;
/
```

### Manipulation d'un curseur

Pour pouvoir manipuler les données extraites de l'exécution de la requête, on utilise la méthode **FETCH INTO** qui permet de traiter une seule ligne à la fois.

> `nom_variable` correspond à une seule colonne et `nom_enregistrement` correspond à toute la ligne.

**Exemple :**

```sql
DECLARE
    CURSOR cur_clients IS SELECT * FROM clients;
    v_client clients%ROWTYPE;
BEGIN
    OPEN cur_clients;
    LOOP
        FETCH cur_clients INTO v_client;
        EXIT WHEN cur_clients%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_client.nom);
    END LOOP;
    CLOSE cur_clients;
END;
/
```

Pour pouvoir récupérer toutes les lignes du curseur à la fois, on peut utiliser la méthode **FETCH BULK COLLECT INTO**.

> `variable_enregistrement` correspond à un tableau d'enregistrement.

**Exemple :**

```sql
DECLARE
    CURSOR cur_clients IS SELECT * FROM clients;
    TYPE t_clients IS TABLE OF clients%ROWTYPE;
    v_clients t_clients;
BEGIN
    OPEN cur_clients;
    FETCH cur_clients BULK COLLECT INTO v_clients;
    CLOSE cur_clients;
    
    FOR i IN 1..v_clients.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE(v_clients(i).nom);
    END LOOP;
END;
/
```

### État d'un curseur

Pour pouvoir obtenir des informations sur les curseurs, il existe quelques attributs propres à ces derniers :

* **%ISOPEN** : est un attribut de type booléen qui renvoie la valeur TRUE si le curseur est ouvert.
* **%FOUND** : est un attribut de type booléen qui renvoie la valeur TRUE tant que le FETCH ramène des lignes.
* **%NOTFOUND** : est un attribut de type booléen qui renvoie la valeur TRUE si le dernier FETCH n'a ramené aucune ligne.
* **%ROWCOUNT** : est un attribut de type numérique qui renvoie le nombre total de lignes ramenées jusqu'à présent.

Ces attributs sont conservés par PL/SQL après l'exécution du curseur.

**Exemple :**

```sql
DECLARE
    CURSOR cur_clients IS SELECT * FROM clients;
    v_client clients%ROWTYPE;
BEGIN
    IF NOT cur_clients%ISOPEN THEN
        OPEN cur_clients;
    END IF;
    
    LOOP
        FETCH cur_clients INTO v_client;
        EXIT WHEN cur_clients%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Ligne ' || cur_clients%ROWCOUNT || ': ' || v_client.nom);
    END LOOP;
    
    CLOSE cur_clients;
END;
/
```

### Gestion automatique d'un curseur

L'utilisation explicite d'un curseur peut se faire automatiquement par le système via la **boucle FOR** et suivant la syntaxe ci-dessous :

```sql
FOR <nom_variable> IN <nom_curseur> LOOP
    <liste_instructions>
END LOOP;
```

Pour ce cas de gestion automatique :

* L'ouverture et la fermeture du curseur sont implicites et il est **interdit** de faire appel aux méthodes OPEN et CLOSE.
* Les ordres FETCH sont inutiles.
* Les données manipulées sont référencées par : `<nom_variable>.<nom_attribut>`

**Exemple :**

```sql
DECLARE
    CURSOR cur_clients IS SELECT * FROM clients;
BEGIN
    FOR v_client IN cur_clients LOOP
        DBMS_OUTPUT.PUT_LINE(v_client.nom || ' - ' || v_client.ville);
    END LOOP;
END;
/
```

**Exemple avec curseur inline (sans déclaration préalable) :**

```sql
BEGIN
    FOR v_client IN (SELECT * FROM clients WHERE ville = 'TETOUAN') LOOP
        DBMS_OUTPUT.PUT_LINE(v_client.nom);
    END LOOP;
END;
/
```

### Mise à jour des lignes d'un curseur

Il est possible de modifier les enregistrements d'un curseur en utilisant l'option **FOR UPDATE**. Ce mot clé permet de verrouiller les enregistrements d'un curseur pour les modifier. Ceci en suivant la syntaxe ci-dessous :

**Exemple :**

```sql
DECLARE
    CURSOR cur_salaries IS 
        SELECT * FROM salaries 
        WHERE departement = 'VENTES'
        FOR UPDATE OF salaire;
    v_salarie salaries%ROWTYPE;
BEGIN
    FOR v_salarie IN cur_salaries LOOP
        UPDATE salaries
        SET salaire = salaire * 1.1
        WHERE CURRENT OF cur_salaries;
    END LOOP;
    COMMIT;
END;
/
```

> **WHERE CURRENT OF** permet de mettre à jour ou supprimer la ligne courante du curseur.

---

## 6. Les exceptions

### Intercepter les exceptions

Le traitement ou l'interception des exceptions se fait dans la partie **EXCEPTION** du bloc PL/SQL à l'aide des mots clés **WHEN** et **THEN** :

```sql
EXCEPTION
    WHEN <nom_exception> THEN 
        <liste_instructions>;
```

Pour pouvoir intercepter les autres types d'exceptions qui ne sont pas prises en charge par la/les exceptions déclarées, on fait appel aux mots clés **WHEN OTHERS** et **THEN** :

```sql
EXCEPTION
    WHEN OTHERS THEN 
        <liste_instructions>;
```

**Exemple :**

```sql
DECLARE
    v_nombre NUMBER;
BEGIN
    v_nombre := 10 / 0;
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Division par zéro détectée !');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur inconnue');
END;
/
```

### Types d'exception

Il existe trois types d'exceptions :

* **Exceptions prédéfinies** (Exceptions systèmes nommées) : Sont des erreurs qui se produisent lors de l'exécution du programme. Oracle attribue un nom à chaque exception (par exemple `NO_DATA_FOUND`).

* **Exceptions définies par l'utilisateur** (Exceptions utilisateurs nommées) : Sont déclenchées à la suite d'erreurs dans le code applicatif et nommées lors de leur déclaration par le développeur.

* **Exceptions internes** (Exceptions système anonymes) : Sont des erreurs qui proviennent de l'environnement Oracle Database et déclenchées automatiquement par le système d'exécution. Elles n'ont pas de nom mais un code d'erreur (par exemple `ORA-27102: mémoire insuffisante`).

### Exceptions prédéfinies

Voici quelques exceptions prédéfinies couramment utilisées :

| Nom d'exception | Erreur Oracle | Détails |
|----------------|---------------|---------|
| NO_DATA_FOUND | ORA-01403 | Déclenché si la commande SELECT INTO ne retourne aucune ligne ou si on fait référence à un enregistrement non initialisé d'un tableau PL/SQL |
| TOO_MANY_ROWS | ORA-01422 | La commande SELECT INTO retourne plus d'une ligne |
| ZERO_DIVIDE | ORA-01476 | Tentative de division par zéro |
| INVALID_CURSOR | ORA-01001 | Opération incorrecte sur un curseur, comme par exemple la fermeture d'un curseur qui n'a pas été ouvert |
| NOT_LOGGED_ON | ORA-01012 | Tentative d'accès à la base sans être connecté |
| STORAGE_ERROR | ORA-06500 | Problème de ressources mémoire dû à PL/SQL |

> Pour plus de détails : [https://docs.oracle.com/cd/B10500_01/appdev.920/a96624/07_errs.htm](https://docs.oracle.com/cd/B10500_01/appdev.920/a96624/07_errs.htm)

**Exemple simple :**

```sql
DECLARE
    v_nom employes.nom%TYPE;
BEGIN
    SELECT nom INTO v_nom
    FROM employes
    WHERE id_emp = 999;
    
    DBMS_OUTPUT.PUT_LINE('Employé trouvé : ' || v_nom);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Aucun employé trouvé avec cet ID');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Plusieurs employés trouvés');
END;
/
```

### Exceptions définies par l'utilisateur

PL/SQL permet aux développeurs de définir ses propres exceptions en suivant les étapes suivantes :

1. **Nommer l'exception** dans la partie DECLARE du bloc PL/SQL
2. **Déclencher explicitement l'exception** dans l'endroit convenable à l'aide de la commande **RAISE**
3. **Définir le traitement à effectuer** dans la partie EXCEPTION du bloc (Interception de l'exception)

**Syntaxe :**

```sql
DECLARE
    Nom_Exception EXCEPTION;
BEGIN
    -- Instructions
    IF (condition_anomalie) THEN 
        RAISE Nom_Exception;
    END IF;
    -- ...
EXCEPTION 
    WHEN Nom_Exception THEN
        -- Instructions de traitement
END;
/
```

**Exemple :**

```sql
DECLARE
    salaire_negatif EXCEPTION;
    v_salaire NUMBER;
BEGIN
    v_salaire := &salaire;
    
    IF v_salaire < 0 THEN
        RAISE salaire_negatif;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salaire valide : ' || v_salaire);
EXCEPTION
    WHEN salaire_negatif THEN
        DBMS_OUTPUT.PUT_LINE('ERREUR : Le salaire ne peut pas être négatif !');
END;
/
```

### Exceptions internes

Pour pouvoir intercepter les exceptions internes (erreur Oracle non prédéfinie), il faut :

1. **Déclarer le nom de l'exception anonyme** dans la partie DECLARE :

   ```sql
   DECLARE Nom_exception EXCEPTION;
   ```

2. **Associer l'exception déclarée au code standard** de l'erreur Oracle dans la partie DECLARE à l'aide de la commande **PRAGMA EXCEPTION_INIT** :

   ```sql
   PRAGMA EXCEPTION_INIT(Nom_exception, Code_erreur_oracle);
   ```

3. **Définir le traitement à effectuer** dans la partie EXCEPTION du bloc (Interception de l'exception)

**Syntaxe complète :**

```sql
DECLARE
    Nom_Exception EXCEPTION;
    PRAGMA EXCEPTION_INIT(Nom_Exception, code_erreur_oracle);
BEGIN
    -- ...
EXCEPTION 
    WHEN Nom_Exception THEN
        -- Instructions de traitement
END;
/
```

**Exemple :**

```sql
DECLARE
    erreur_contrainte EXCEPTION;
    PRAGMA EXCEPTION_INIT(erreur_contrainte, -2292);
    -- ORA-02292: violation de contrainte d'intégrité
BEGIN
    DELETE FROM departements WHERE id_dept = 10;
EXCEPTION
    WHEN erreur_contrainte THEN
        DBMS_OUTPUT.PUT_LINE('Impossible de supprimer : des employés dépendent de ce département');
END;
/
```

### SQLERRM & SQLCODE

On peut récupérer des informations sur l'erreur via deux fonctions :

* **SQLCODE** : récupère la valeur numérique associée à l'erreur
* **SQLERRM** : récupère le message d'erreur associé au code d'erreur

**Exemple :**

```sql
DECLARE
    v_code NUMBER;
    v_message VARCHAR2(255);
BEGIN
    -- Code qui peut provoquer une erreur
    SELECT * INTO v_message FROM dual WHERE 1=0;
EXCEPTION
    WHEN OTHERS THEN
        v_code := SQLCODE;
        v_message := SQLERRM;
        
        DBMS_OUTPUT.PUT_LINE('Code erreur : ' || v_code);
        DBMS_OUTPUT.PUT_LINE('Message : ' || v_message);
END;
/
```

### La portée des exceptions

Les exceptions ont une portée limitée au bloc dans lequel elles sont déclarées. Une exception déclarée dans un bloc interne n'est pas visible dans le bloc externe.

**Exemple :**

```sql
DECLARE
    exception_externe EXCEPTION;
BEGIN
    DECLARE
        exception_interne EXCEPTION;
    BEGIN
        -- exception_externe et exception_interne sont visibles ici
        RAISE exception_interne;
    EXCEPTION
        WHEN exception_interne THEN
            DBMS_OUTPUT.PUT_LINE('Exception interne interceptée');
    END;
    
    -- exception_interne n'est pas visible ici
    -- Seule exception_externe est visible
EXCEPTION
    WHEN exception_externe THEN
        DBMS_OUTPUT.PUT_LINE('Exception externe interceptée');
END;
/
```

---

## 7. Les programmes stockés

### Création d'une procédure stockée

Une procédure stockée est créée de la forme suivante :

```sql
[CREATE [OR REPLACE]] PROCEDURE <nom_procedure>
[(<nom_argument> [{IN | OUT | IN OUT}] TYPE [, ...])]
{IS | AS}
    -- Déclarations
BEGIN
    -- Instructions
EXCEPTION 
    WHEN <nom_exception> THEN 
        <instructions>;
END [<nom_procedure>];
/
```

**Modes de paramètres :**

* **IN** : indique que le paramètre transmis par le programme appelant n'est pas modifiable par la procédure (mode par défaut).
* **OUT** : indique que le paramètre est modifiable par la procédure et retourné au programme appelant.
* **IN OUT** : indique que le paramètre est transmis par le programme appelant et peut être modifié par la procédure.

**Exemple simple :**

```sql
CREATE OR REPLACE PROCEDURE afficher_message
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Bonjour depuis une procédure stockée !');
END afficher_message;
/
```

### Appel d'une procédure stockée

On peut appeler une procédure stockée de plusieurs façons :

1. **Dans un bloc PL/SQL** (anonyme ou programme stocké) :

   ```sql
   <nom_procedure> [(<argument1>, ...)];
   ```

2. **Depuis SQL*Plus ou SQL Developer** :

   ```sql
   EXEC | EXECUTE <nom_procedure> [(<argument1>, ...)];
   ```

3. **Avec l'instruction CALL** :

   ```sql
   CALL <nom_procedure> [(<argument1>, ...)];
   ```

**Exemple :**

```sql
-- Appel depuis un bloc PL/SQL
BEGIN
    afficher_message;
END;
/

-- Appel direct
EXEC afficher_message;
```

### Procédure stockée avec arguments

**Exemple avec paramètre IN :**

```sql
CREATE OR REPLACE PROCEDURE augmenter_salaire(
    p_id_emp IN employes.id_emp%TYPE,
    p_pourcentage IN NUMBER
)
IS
BEGIN
    UPDATE employes
    SET salaire = salaire * (1 + p_pourcentage/100)
    WHERE id_emp = p_id_emp;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Salaire augmenté de ' || p_pourcentage || '%');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur : ' || SQLERRM);
        ROLLBACK;
END augmenter_salaire;
/

-- Appel
EXEC augmenter_salaire(100, 10);
```

### Exemple d'utilisation de OUT

```sql
CREATE OR REPLACE PROCEDURE obtenir_salaire(
    p_id_emp IN employes.id_emp%TYPE,
    p_salaire OUT employes.salaire%TYPE
)
IS
BEGIN
    SELECT salaire
    INTO p_salaire
    FROM employes
    WHERE id_emp = p_id_emp;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_salaire := NULL;
        DBMS_OUTPUT.PUT_LINE('Employé non trouvé');
END obtenir_salaire;
/

-- Appel
DECLARE
    v_salaire NUMBER;
BEGIN
    obtenir_salaire(100, v_salaire);
    DBMS_OUTPUT.PUT_LINE('Salaire : ' || v_salaire);
END;
/
```

### Exemple d'utilisation de IN OUT

```sql
CREATE OR REPLACE PROCEDURE doubler_valeur(
    p_nombre IN OUT NUMBER
)
IS
BEGIN
    p_nombre := p_nombre * 2;
END doubler_valeur;
/

-- Appel
DECLARE
    v_nombre NUMBER := 5;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Avant : ' || v_nombre);
    doubler_valeur(v_nombre);
    DBMS_OUTPUT.PUT_LINE('Après : ' || v_nombre);
END;
/
```

### Qu'est-ce qu'une fonction ?

Une fonction est une procédure qui retourne une valeur.

```sql
[CREATE [OR REPLACE]] FUNCTION <nom_fonction>
[(<nom_argument> TYPE [, ...])]
RETURN <type_valeur>
{IS | AS}
    -- Déclarations
BEGIN
    -- Instructions
    RETURN expression;
EXCEPTION 
    WHEN <nom_exception> THEN 
        <instructions>;
END [<nom_fonction>];
/
```

> **N.B** : SEUL le type d'argument **IN** est acceptable par les fonctions.

**Exemple simple :**

```sql
CREATE OR REPLACE FUNCTION dire_bonjour
RETURN VARCHAR2
IS
BEGIN
    RETURN 'Bonjour depuis une fonction !';
END dire_bonjour;
/

-- Appel
BEGIN
    DBMS_OUTPUT.PUT_LINE(dire_bonjour);
END;
/
```

### Fonction avec arguments

```sql
CREATE OR REPLACE FUNCTION calculer_prime(
    p_salaire IN NUMBER,
    p_taux IN NUMBER DEFAULT 0.1
)
RETURN NUMBER
IS
    v_prime NUMBER;
BEGIN
    v_prime := p_salaire * p_taux;
    RETURN v_prime;
END calculer_prime;
/

-- Appel dans un bloc PL/SQL
DECLARE
    v_prime NUMBER;
BEGIN
    v_prime := calculer_prime(5000, 0.15);
    DBMS_OUTPUT.PUT_LINE('Prime : ' || v_prime);
END;
/
```

### Appel d'une fonction

Les fonctions PL/SQL définies par l'utilisateur peuvent être appelées :

1. **Dans un bloc PL/SQL** (anonyme ou programme stocké). La valeur retournée peut être affectée à une variable.

```sql
DECLARE
    v_resultat NUMBER;
BEGIN
    v_resultat := calculer_prime(5000);
    DBMS_OUTPUT.PUT_LINE('Résultat : ' || v_resultat);
END;
/
```

2. **Depuis une expression SQL** dans laquelle on peut utiliser une fonction prédéfinie. L'utilisateur appelant cette fonction doit avoir le privilège **EXECUTE** sur celle-ci pour pouvoir l'appeler depuis un ordre SQL.

```sql
-- Dans une requête SELECT
SELECT nom, salaire, calculer_prime(salaire, 0.12) AS prime
FROM employes;

-- Dans une clause WHERE
SELECT * FROM employes
WHERE calculer_prime(salaire) > 500;
```

### Passage de paramètres

Comme pour les curseurs, il existe deux types d'affectation de valeur aux paramètres :

1. **Affectation par position** : le paramètre effectif est substitué par la valeur formelle
2. **Affectation par nom** : le paramètre actuel est substitué par la valeur formelle à l'aide du symbole de flèche (`=>`)

On peut mélanger les deux types d'affectation ; cependant, la **notation de position doit précéder** la notation nommée.

Comme pour toutes les variables, il existe une autre manière d'affecter les valeurs à des paramètres en ajoutant le mot clé **DEFAULT**. Ceci est applicable aux curseurs.

**Exemple :**

```sql
CREATE OR REPLACE FUNCTION calculer_total(
    p_montant NUMBER,
    p_taxe NUMBER DEFAULT 0.2,
    p_remise NUMBER DEFAULT 0
)
RETURN NUMBER
IS
BEGIN
    RETURN p_montant * (1 + p_taxe) * (1 - p_remise);
END;
/

-- Différentes façons d'appeler
DECLARE
    v_total NUMBER;
BEGIN
    -- Par position
    v_total := calculer_total(100, 0.2, 0.1);
    
    -- Par nom
    v_total := calculer_total(p_montant => 100, p_taxe => 0.2, p_remise => 0.1);
    
    -- Mixte
    v_total := calculer_total(100, p_remise => 0.1);
    
    -- Avec valeurs par défaut
    v_total := calculer_total(100);
END;
/
```

### Les sous-programmes

Un sous-programme peut être déclaré dans n'importe quel bloc PL/SQL. C'est une alternative à la création de procédures/fonctions à usage unique (sans stockage) pour les appeler depuis d'autres programmes.

Le sous-programme doit être déclaré dans la **section déclarative** du bloc et doit être **le dernier élément de cette section**, après tous les autres éléments du programme.

> ⚠️ Si une variable est déclarée après la fin du sous-programme, cela créera une erreur de compilation.

**Exemple de sous-programme :**

```sql
DECLARE
    -- Déclaration des variables
    v_resultat NUMBER;
    
    -- Sous-programme (doit être le dernier élément de DECLARE)
    FUNCTION carre(p_nombre NUMBER) RETURN NUMBER
    IS
    BEGIN
        RETURN p_nombre * p_nombre;
    END carre;
    
BEGIN
    v_resultat := carre(5);
    DBMS_OUTPUT.PUT_LINE('Le carré de 5 est : ' || v_resultat);
END;
/
```

**Exemple avec procédure et fonction locales :**

```sql
DECLARE
    v_total NUMBER := 0;
    
    -- Procédure locale
    PROCEDURE ajouter(p_valeur NUMBER)
    IS
    BEGIN
        v_total := v_total + p_valeur;
    END ajouter;
    
    -- Fonction locale
    FUNCTION obtenir_total RETURN NUMBER
    IS
    BEGIN
        RETURN v_total;
    END obtenir_total;
    
BEGIN
    ajouter(10);
    ajouter(20);
    ajouter(30);
    
    DBMS_OUTPUT.PUT_LINE('Total : ' || obtenir_total);
END;
/
```

### Procédure VS Fonction

**Procédures :**

* Les procédures sont créées pour stocker une série d'actions à exécuter ultérieurement.
* Une procédure peut accepter ou non des paramètres, qui ne sont pas limités en nombre et peuvent être transférés du et vers l'environnement appelant.
* Peut avoir des paramètres IN, OUT et IN OUT.
* Ne retourne pas de valeur directement (mais peut retourner via des paramètres OUT).

**Fonctions :**

* Les fonctions sont créées pour calculer une valeur.
* Elles doivent retourner une valeur à l'environnement appelant.
* Une fonction peut accepter ou non des paramètres qui sont transmis de l'environnement.
* Une fonction ne peut retourner qu'une seule valeur.
* Ne peut pas accepter de paramètre OUT ou IN OUT.
* Peut être utilisée dans des requêtes SQL.

---

## 8. Les déclencheurs (Triggers)

### Composants de déclencheurs

Les composants d'un déclencheur sont :

1. **Événement** : il s'agit des ordres déclenchant le trigger. Par exemple, pour les triggers LMD, une insertion, une mise à jour ou bien une suppression (INSERT, UPDATE et DELETE).

2. **Synchronisation** : définit le moment où le trigger sera déclenché. Trois valeurs sont possibles : **BEFORE**, **AFTER** et **INSTEAD OF**.

3. **Condition** : il s'agit d'une condition logique (booléenne) optionnelle.

4. **Action** : bloc PL/SQL (programme stocké) exécuté lorsque la condition est vérifiée.

### Création d'un trigger

Un trigger est créé de la forme suivante :

```sql
[CREATE [OR REPLACE]] TRIGGER <nom_trigger>
timing
Event1 [OR Event2 OR Event3]
ON table_name/view_name
Trigger_body
```

* **Timing** : Indique l'instant auquel sera déclenché le trigger en relation avec l'événement déclenchant : BEFORE, AFTER ou bien INSTEAD OF
* **Event** : Identifie l'opération de manipulation de données qui déclenche le trigger : INSERT, UPDATE, DELETE ou bien d'autres.
* **Table/View_name** : Indique la table ou la vue (pour l'option INSTEAD OF) qui sera associée au trigger (LMD).
* **Trigger_body** : Le corps du trigger définissant les actions qui seront exécutées. Il peut être un bloc PL/SQL entre BEGIN et END comme il peut être un appel à une procédure.

### Syntaxe de création d'un trigger LMD

```sql
[CREATE [OR REPLACE]] TRIGGER <nom_trigger>
{BEFORE | AFTER | INSTEAD OF}  -- Événement
{INSERT | DELETE | UPDATE [OF liste_de_colonnes]} 
ON table
[FOR EACH ROW]
[WHEN (condition_de_déclenchement)]  -- Condition
DECLARE
    -- Déclarations
BEGIN
    -- Action avec les données
EXCEPTION
    -- Gestion des exceptions
END;
/
```

> **N.B** : L'option **INSTEAD OF** uniquement pour vues multi-tables.

**Exemple simple :**

```sql
CREATE OR REPLACE TRIGGER trg_audit_employes
AFTER INSERT ON employes
BEGIN
    DBMS_OUTPUT.PUT_LINE('Un nouvel employé a été ajouté');
END;
/
```

**Exemple avec plusieurs événements :**

```sql
CREATE OR REPLACE TRIGGER trg_audit_modifications
AFTER INSERT OR UPDATE OR DELETE ON employes
BEGIN
    INSERT INTO audit_log(table_name, action_date, action_type)
    VALUES ('EMPLOYES', SYSDATE, 'Modification effectuée');
END;
/
```

### Les niveaux d'exécution

Il existe deux types de déclencheurs :

* **Les triggers de tables** (ou bien **triggers statement**) : sont déclenchés une seule fois même si aucune ligne n'est concernée. Ils sont utiles si l'action du trigger ne dépend pas des données des lignes concernées ou des données fournies par l'événement déclenchant lui-même.

* **Les triggers de lignes** (ou bien **triggers row**) : est un trigger dont le corps s'exécute **une fois pour chaque ligne** concernée par l'événement déclenchant. Si l'événement déclenchant n'affecte aucune ligne, le corps du trigger n'est pas exécuté.

> Pour créer un trigger de lignes, on ajoute la clause **FOR EACH ROW**.

**Exemple de trigger de table (statement) :**

```sql
CREATE OR REPLACE TRIGGER trg_controle_horaire
BEFORE INSERT OR UPDATE OR DELETE ON employes
BEGIN
    IF TO_CHAR(SYSDATE, 'HH24') NOT BETWEEN 8 AND 18 THEN
        RAISE_APPLICATION_ERROR(-20001, 
            'Les modifications ne sont autorisées qu''entre 8h et 18h');
    END IF;
END;
/
```

**Exemple de trigger de lignes (row) :**

```sql
CREATE OR REPLACE TRIGGER trg_verif_salaire
BEFORE INSERT OR UPDATE OF salaire ON employes
FOR EACH ROW
BEGIN
    IF :NEW.salaire < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 
            'Le salaire ne peut pas être négatif');
    END IF;
    
    IF :NEW.salaire > 100000 THEN
        RAISE_APPLICATION_ERROR(-20003, 
            'Le salaire ne peut pas dépasser 100000');
    END IF;
END;
/
```

### Utilisation des qualificatifs OLD et NEW

Dans un déclencheur de niveau ligne (Trigger Row), il est possible de faire référence aux valeurs d'une colonne avant et après le changement dû à un ordre DML en préfixant le nom de celle-ci du qualificatif **:OLD** ou **:NEW**.

Les valeurs des qualificatifs OLD et NEW varient selon l'ordre DML effectué :

| Ordre DML | Valeur de OLD | Valeur de NEW |
|-----------|---------------|---------------|
| INSERT | Pas d'accès (NULL) | Valeur insérée |
| UPDATE | Valeur avant la mise à jour | Valeur après la mise à jour |
| DELETE | Valeur avant la suppression | Pas d'accès (NULL) |

**Exemple :**

```sql
CREATE OR REPLACE TRIGGER trg_historique_salaire
AFTER UPDATE OF salaire ON employes
FOR EACH ROW
BEGIN
    INSERT INTO historique_salaires(
        id_emp, 
        ancien_salaire, 
        nouveau_salaire, 
        date_modification
    )
    VALUES(
        :OLD.id_emp,
        :OLD.salaire,
        :NEW.salaire,
        SYSDATE
    );
END;
/
```

### La clause REFERENCING

La clause **REFERENCING** permet de créer un alias pour les qualificatifs OLD et NEW.

**Syntaxe :**

```sql
REFERENCING [OLD AS <nom_ancien>] [NEW AS <nom_nouveau>]
```

**Exemple :**

```sql
CREATE OR REPLACE TRIGGER trg_audit_employe
AFTER UPDATE ON employes
REFERENCING OLD AS ancienne_valeur NEW AS nouvelle_valeur
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('Ancien nom : ' || :ancienne_valeur.nom);
    DBMS_OUTPUT.PUT_LINE('Nouveau nom : ' || :nouvelle_valeur.nom);
END;
/
```

### Déclenchement conditionnel

Grâce à la condition **WHEN**, il est possible de restreindre le déclenchement du trigger row selon certaines conditions.

**Exemple :**

```sql
CREATE OR REPLACE TRIGGER trg_augmentation_importante
AFTER UPDATE OF salaire ON employes
FOR EACH ROW
WHEN (NEW.salaire > OLD.salaire * 1.5)
BEGIN
    INSERT INTO alertes_rh(
        id_emp,
        message,
        date_alerte
    )
    VALUES(
        :NEW.id_emp,
        'Augmentation de salaire supérieure à 50%',
        SYSDATE
    );
END;
/
```

> **Note** : Dans la clause WHEN, on n'utilise pas les deux-points (`:`) devant OLD et NEW.

### Les attributs conditionnels

Il est possible de combiner plusieurs événements déclenchants en une seule déclaration et personnaliser les actions du trigger selon l'événement déclenchant. Ceci est grâce aux attributs conditionnels **INSERTING**, **UPDATING** et **DELETING** à l'intérieur du corps du trigger.

Ces attributs sont inclus dans des expressions conditionnelles de type IF-THEN-ELSE.

**Exemple :**

```sql
CREATE OR REPLACE TRIGGER trg_audit_complet
AFTER INSERT OR UPDATE OR DELETE ON employes
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO audit_log(action, id_emp, date_action)
        VALUES('INSERT', :NEW.id_emp, SYSDATE);
        
    ELSIF UPDATING THEN
        INSERT INTO audit_log(action, id_emp, date_action)
        VALUES('UPDATE', :NEW.id_emp, SYSDATE);
        
    ELSIF DELETING THEN
        INSERT INTO audit_log(action, id_emp, date_action)
        VALUES('DELETE', :OLD.id_emp, SYSDATE);
    END IF;
END;
/
```

**Exemple avec UPDATING pour une colonne spécifique :**

```sql
CREATE OR REPLACE TRIGGER trg_protection_salaire
BEFORE UPDATE ON employes
FOR EACH ROW
BEGIN
    IF UPDATING('salaire') THEN
        IF :NEW.salaire < :OLD.salaire THEN
            RAISE_APPLICATION_ERROR(-20004, 
                'Impossible de diminuer le salaire');
        END IF;
    END IF;
END;
/
```

### Manipulation des triggers

Lorsque l'on a créé un trigger, il existe des commandes permettant de les manipuler afin de les activer, les désactiver, les recompiler après modification et les supprimer.

**Activation/Désactivation d'un trigger :**

```sql
-- Désactiver un trigger spécifique
ALTER TRIGGER trigger_name DISABLE;

-- Activer un trigger spécifique
ALTER TRIGGER trigger_name ENABLE;

-- Désactiver tous les triggers d'une table
ALTER TABLE table_name DISABLE ALL TRIGGERS;

-- Activer tous les triggers d'une table
ALTER TABLE table_name ENABLE ALL TRIGGERS;
```

**Recompilation d'un trigger :**

```sql
ALTER TRIGGER trigger_name COMPILE;
```

**Suppression d'un trigger :**

```sql
DROP TRIGGER trigger_name;
```

**Exemples :**

```sql
-- Désactiver un trigger
ALTER TRIGGER trg_audit_employes DISABLE;

-- Réactiver le trigger
ALTER TRIGGER trg_audit_employes ENABLE;

-- Recompiler après modification
ALTER TRIGGER trg_audit_employes COMPILE;

-- Supprimer le trigger
DROP TRIGGER trg_audit_employes;
```

### Quelques règles sur les déclencheurs

* **Éviter de remplacer une contrainte d'intégrité par un trigger.** Les contraintes d'intégrité sont plus efficaces et plus simples à gérer.

* **Il ne faut utiliser les déclencheurs que si nécessaire.** Son utilisation exagérée peut aboutir à des interdépendances complexes, ce qui peut rendre difficile la maintenance des grosses applications.

* **Éviter les triggers récursifs**, qui contiennent une opération DML modifiant la même table.

* **Éviter les triggers en cascade** dont l'action entraîne le déclenchement d'un second trigger et ainsi de suite.

> **N.B** : Le serveur Oracle autorise l'exécution en cascade de **32 triggers maximum** en même temps, mais on peut limiter le nombre de triggers en cascade en changeant la valeur du paramètre d'initialisation de la base de données **OPEN_CURSORS**.

**Exemples de bonnes pratiques :**

```sql
-- ✅ BON : Utiliser une contrainte CHECK au lieu d'un trigger
ALTER TABLE employes 
ADD CONSTRAINT chk_salaire_positif CHECK (salaire > 0);

-- ❌ MAUVAIS : Utiliser un trigger pour la même chose
CREATE OR REPLACE TRIGGER trg_verif_salaire
BEFORE INSERT OR UPDATE ON employes
FOR EACH ROW
BEGIN
    IF :NEW.salaire <= 0 THEN
        RAISE_APPLICATION_ERROR(-20005, 'Salaire invalide');
    END IF;
END;
```

---

## 10. Résumé des concepts clés

### Curseurs

| Aspect | Description |
|--------|-------------|
| **Types** | Explicites et Implicites |
| **Étapes** | DECLARE → OPEN → FETCH → CLOSE |
| **Attributs** | %ISOPEN, %FOUND, %NOTFOUND, %ROWCOUNT |
| **Gestion automatique** | Boucle FOR |
| **Mise à jour** | FOR UPDATE, WHERE CURRENT OF |

### Exceptions

| Type | Caractéristiques |
|------|------------------|
| **Prédéfinies** | NO_DATA_FOUND, TOO_MANY_ROWS, ZERO_DIVIDE... |
| **Utilisateur** | Déclarées avec EXCEPTION, déclenchées avec RAISE |
| **Internes** | Associées avec PRAGMA EXCEPTION_INIT |
| **Fonctions** | SQLCODE, SQLERRM |

### Programmes stockés

| Type | Retourne une valeur ? | Paramètres | Utilisation SQL |
|------|----------------------|------------|-----------------|
| **Procédure** | Non (mais OUT/IN OUT) | IN, OUT, IN OUT | Non |
| **Fonction** | Oui (RETURN) | IN seulement | Oui |

### Triggers

| Type | Déclenchement | Utilisations |
|------|---------------|--------------|
| **BEFORE** | Avant l'opération | Validation, modification des valeurs |
| **AFTER** | Après l'opération | Audit, mise à jour d'autres tables |
| **INSTEAD OF** | À la place (vues) | Opérations sur vues complexes |
| **Statement** | Une fois par instruction | Contrôles globaux |
| **Row** | Pour chaque ligne | Traitements individuels |

---

## 10. Commandes utiles

### Affichage des informations

```sql
-- Activer l'affichage
SET SERVEROUTPUT ON;

-- Afficher du texte
DBMS_OUTPUT.PUT_LINE('Message');

-- Afficher les erreurs de compilation
SHOW ERRORS;

-- Voir les objets créés
SELECT object_name, object_type, status 
FROM user_objects 
WHERE object_type IN ('PROCEDURE', 'FUNCTION', 'PACKAGE', 'TRIGGER');

-- Voir le code source d'un objet
SELECT text 
FROM user_source 
WHERE name = 'NOM_OBJET' 
ORDER BY line;
```

### Gestion des transactions

```sql
-- Valider les modifications
COMMIT;

-- Annuler les modifications
ROLLBACK;

-- Point de sauvegarde
SAVEPOINT nom_savepoint;

-- Revenir à un point de sauvegarde
ROLLBACK TO nom_savepoint;
```

### Informations sur les triggers

```sql
-- Lister tous les triggers
SELECT trigger_name, table_name, status 
FROM user_triggers;

-- Voir le détail d'un trigger
SELECT trigger_body 
FROM user_triggers 
WHERE trigger_name = 'NOM_TRIGGER';
```

### Informations sur les packages

```sql
-- Lister les packages
SELECT object_name, status 
FROM user_objects 
WHERE object_type = 'PACKAGE';

-- Voir les procédures/fonctions d'un package
SELECT object_name, procedure_name 
FROM user_procedures 
WHERE object_name = 'NOM_PACKAGE';
```

---

## 11. Bonnes pratiques

### Conventions de nommage

```sql
-- Variables : préfixe v_
v_nom VARCHAR2(50);

-- Paramètres : préfixe p_
p_id NUMBER;

-- Constantes : préfixe c_ et MAJUSCULES
c_TVA CONSTANT NUMBER := 0.2;

-- Curseurs : préfixe cur_
CURSOR cur_employes IS SELECT * FROM employes;

-- Exceptions : suffixe _exception
salaire_negatif_exception EXCEPTION;

-- Types : préfixe t_
TYPE t_liste_noms IS TABLE OF VARCHAR2(50);

-- Procédures/Fonctions : verbes d'action
PROCEDURE calculer_prime(...);
FUNCTION obtenir_salaire(...) RETURN NUMBER;

-- Packages : préfixe pkg_
CREATE PACKAGE pkg_gestion_rh;

-- Triggers : préfixe trg_
CREATE TRIGGER trg_audit_employes;
```

### Gestion des erreurs

```sql
-- ✅ BON : Toujours gérer les exceptions
BEGIN
    -- code
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        -- traitement spécifique
    WHEN OTHERS THEN
        -- traitement générique
        DBMS_OUTPUT.PUT_LINE('Erreur : ' || SQLERRM);
        RAISE; -- Propager l'erreur si nécessaire
END;

-- ❌ MAUVAIS : Ignorer les erreurs
BEGIN
    -- code
EXCEPTION
    WHEN OTHERS THEN
        NULL; -- Ne rien faire masque les problèmes
END;
```

### Performance

```sql
-- ✅ BON : Utiliser BULK COLLECT pour les gros volumes
DECLARE
    TYPE t_noms IS TABLE OF employes.nom%TYPE;
    v_noms t_noms;
BEGIN
    SELECT nom BULK COLLECT INTO v_noms
    FROM employes;
END;

-- ✅ BON : Utiliser FORALL pour les insertions multiples
FORALL i IN 1..v_collection.COUNT
    INSERT INTO table VALUES v_collection(i);

-- ✅ BON : Fermer les curseurs explicites
CLOSE cur_employes;
```

### Sécurité

```sql
-- ✅ BON : Valider les entrées
IF p_salaire < 0 OR p_salaire > 1000000 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Salaire invalide');
END IF;

-- ✅ BON : Utiliser des transactions
BEGIN
    UPDATE ...
    DELETE ...
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
```

---

## 📚 Ressources complémentaires

* [Documentation Oracle PL/SQL](https://docs.oracle.com/en/database/oracle/oracle-database/)
* [Oracle Live SQL](https://livesql.oracle.com/) - Environnement en ligne pour tester
* [PL/SQL Best Practices](https://www.oracle.com/database/technologies/appdev/plsql.html)

---

Fin du document
