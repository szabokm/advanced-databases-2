--1
--Tranzakcióvezérlés: SQL utasítások része. Egy vagy több sql utasításból álló műveletsor, melyet egy logikai egységként kezel az adatbázis.
--Célja a módosítások szabályozása.
--Alapvető utasítások:
--COMMIT: véglegesít
--ROLLBACK: visszavonja a nem véglegesített utasításokat


--2
--A PL/SQL az SQL nyelv procedurális programozási nyelve.
--Változókat hozhatunk létre
--Logikát adhatunk hozzá
--Hibát kezelhetünk
--Alapegység a blokk
--
--DECLARE: változók deklarálása
--BEGIN: végrehajtandó utasítások
--EXCEPTION: hibakezelés
--END: blokk zárása

-- Alkalmazása: SQL utasításokat és a logikát fogja össze egy adatbázis egységbe.
--Egyszerre elküldi a szervernek.

--3

SET SERVEROUTPUT ON;

DECLARE
  CURSOR c_pokemonok IS
    SELECT nev, tipus
      FROM pokemonok;

  p_talal BOOLEAN := FALSE;
BEGIN
  FOR p_pok IN c_pokemonok LOOP
    p_talal := TRUE;
    DBMS_OUTPUT.PUT_LINE('Név: ' || p_pok_nev || ' | Típus: ' || p_pok_tipus);
  END LOOP;

  IF NOT p_talal THEN
    DBMS_OUTPUT.PUT_LINE('Nincs megjelenítendő Pokémon a táblában!');
  END IF;
END;
/


--4

CREATE OR REPLACE FUNCTION fn_fib (
  p_n IN NUMBER
) RETURN NUMBER
IS
  e_ervenytelen_bem EXCEPTION;
  PRAGMA EXCEPTION_INIT(e_ervenytelen_bem, -20001);

  v_eloz_2 NUMBER := 0; 
  v_eloz_1 NUMBER := 1; 
  v_mst  NUMBER;
BEGIN
  -- Ell: NULL, negatív vagy nem egész szám kizárása
  IF p_n IS NULL OR p_n < 0 OR TRUNC(p_n) <> p_n THEN
    RAISE_APPLICATION_ERROR(-20001, 'Nemnegatív egész számot adj meg!');
  END IF;

  IF p_n = 0 THEN
    RETURN 0;
  ELSIF p_n = 1 THEN
    RETURN 1;
  END IF;

  FOR i IN 2..p_n LOOP
    v_mst  := v_eloz_1 + v_eloz_2;
    v_eloz_2 := v_eloz_1;
    v_eloz_1 := v_mst;
  END LOOP;

  RETURN v_mst;
END fn_fib;
/



--5
