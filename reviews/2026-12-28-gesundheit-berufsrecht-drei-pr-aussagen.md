# Aussagen-Review: Berufsrecht Sanitäter und Kardiotechniker (SanG, KTG)

Stand 28. 12. 2026. Geprüft: die Lean-Aussagen der Module `SanG/*`, `KardioG/*`, `Fragen/GesundheitsberufeSanKardio` und die Zeile in
`site/befunde.md`. Klassen: 1 falsches Ergebnis, 2 zu fest oder fehlende Prüfung, 3 kleiner, 4 Text.

## Klasse 1

1. **`SanG/Berufsberechtigung.toleranzRechtzeitig`: COVID-Zeitraum fehlt.** § 64 Abs 9 SanG (`NOR40253491`): „In die Fristen zur Aufrechterhaltung der Berufs-
   und Tätigkeitsberechtigungen wird der Zeitraum von 22. März 2020 bis 21. März 2021 nicht eingerechnet.“ Erlangung 15. 6. 2019, Nachweis 15. 8. 2020 ergibt `nein`,
   obwohl die Frist gehemmt war. Das Prüfblatt nennt nur 22. 3. bis 30. 4. 2020 („nicht geprüft“). Fix: für `erlangt ≤ 21. 3. 2021` nach dem rechnerischen Ende
   höchstens `.offen`; § 64 Abs 9 im Kopf zitieren, Beispiel dazu.
2. **`toleranzRechtzeitig`, `toleranz_grenze`, `frage_toleranz_sanitaeter`: `nein` mitten in der laufenden Frist.** § 14 Abs 2 „mit jeweils zwei Jahren befristet“,
   § 15 Abs 2 „auch in der Zeit bis zum Ablauf des zwölften …“. Erlangung 20. 12. 2026, Nachweis 1. 2. 2028 ergibt `nein`, obwohl die zwei Jahre noch laufen.
   Der erste Review hat das offen gelassen; der Kopf nennt die Gegenlesart, die Funktion entscheidet sie trotzdem (AGENTS.md: offene Lesarten ergeben `.offen`).
   Fix: `ja` bis `toleranzEnde`, `.offen` bis zum Ende nach der Gegenlesart (Stichtag + 36 Monate), erst danach `nein`; Beispiel, Frage, Befunde anpassen.
3. **`KardioG/Ausbildung.anerkennbarVorInkraft`: Ausbildungen nach 1998 gelten als anzuerkennen.** § 35 Abs 1: „Eine vor dem Inkrafttreten … im Inland zurückgelegte
   Ausbildung“. 1. 1. 2020 bis 1. 1. 2022 ergibt `true`. `frage_anerkennung_kardio` fragt nach einem Abschluss „vor dem 1. Jänner 1999“, der Satz rechnet mit Ende
   31. 5. 1999; auch die Beispiele und `anerkennbar_grenze` enden 1999. Fix: `Option Bool`, `none` bei `ende ≥ 1. 1. 1999`; Daten auf 1996 bis 1998 legen.

## Klasse 2

4. **`toleranzRechtzeitig`, Personenkreis und Beginn.** Sicheres Ergebnis für Erlangung 1990 (vor dem 1. 7. 2002; 1. 9. 1991 ergibt `nein`); die anderen Module haben eine
   `…Ab`-Funktion, dieses nicht. Abweichende Stichtage stehen in § 54 Abs 2, § 55 Abs 3, **§ 57 Abs 2 und § 58 Abs 3** (die letzten zwei fehlen überall) und § 15 Abs 3.
   Fix: vor dem 1. 7. 2002 `.offen`; §§ 57, 58 unter „Nicht modelliert“; die Frage nennt die Annahme (erstmalige Erlangung, kein anderer Stichtag).
5. **`frage_anerkennung_kardio`, „Nein“.** § 35 Abs 1 „beziehungsweise Tätigkeit als Kardiotechniker“: Wer 17 Monate Ausbildung, aber lange genug Tätigkeit hat, kann
   anzuerkennen sein. Fix: Antwort „Offen“, oder die Frage setzt „keine Tätigkeit als Kardiotechniker“ voraus.
6. **`SanG/Ausbildung.imRahmen`, Grenztag als sicheres `false`.** § 29 nennt keine Zählweise. Nach § 902 Abs 2 ABGB endet eine Monatsfrist am zahlengleichen Tag:
   15. 1. 2027 bis 15. 1. 2029 wäre noch zulässig; 31. 8. 2027 plus sechs Monate reicht bis 29. 2. 2028, das Modell sagt `false` (Klemmen und dann Vortag).
   Fix: Ergebnis `Wertung`, zwischen Vortag und zahlengleichem Tag (bzw. Monatsletztem) `.offen`; Befund und `site/befunde.md` anpassen.
7. **`KardioG/Berufsberechtigung.ausschlussgrundAbs2Ab`, `inkrafttreten`.** Der Kommentar sagt, Verurteilungen vor 1999 seien „nach den Übergangsbestimmungen (§ 35)“
   zu beurteilen. § 35 sagt über Verurteilungen nichts; § 9 Abs 2 stellt nur auf „nicht getilgt“ ab. Ebenso `SanG/Strafen.inkrafttreten` („Übergangsbestimmungen“ für
   Taten). Fix: Kommentar streichen bzw. berichtigen; beim KTG das `none` nach Strafbeginn entfernen oder als Lesart auf den Beurteilungstag beziehen.

## Klasse 3

8. **Definitionen als Befunde.** `toleranzEnde_monatsindex`, `stichtag_erster_des_monats`, `hoechstbetrag_hoch_le`, `verordnung_hoechstens_3600`, `teilzeit_ohne_zahl`,
   `getilgt_kein_ausschluss`, `ausschlussgrund_braucht_befuerchtung`, `anerkennbar_grenze` entfalten nur die Definition. Fix: als „ausgewiesen“ kennzeichnen, aus „Befunde“ nehmen.
9. **§ 26 Abs 1 Z 1, 2 SanG.** Der Befund in `Berufsberechtigung` sagt, was nach der Toleranzfrist gilt, regle § 14 Abs 2. Es regelt § 26: Die Berechtigung ruht.
   Der erste Befund nennt zudem eine Funktion, keinen Satz. Fix: § 26 nennen.
10. **`mehrAlsEinJahr`.** Ein ausgesprochenes Strafausmaß hat keinen Beginn- und Endtag; Eingabe wäre die Dauer in Monaten und Tagen (dann entfällt die Schaltjahrlesart).
11. **`site/fristen.md`.** Es fehlt die Zeile zur Rezertifizierung der Sanitäter (alle zwei Jahre, Nachfrist nach § 15 Abs 2, sonst Ruhen); betrifft auch Ehrenamtliche.

## Klasse 4

12. **Fragen.** Alle Antworten sagen „nach dem Modell“, eine verweist auf den „Dateikopf“ eines Moduls. Fix: Alltagssprache, Lesart in Worten nennen.
13. **`site/befunde.md`.** „schließt nach § 9 KTG die Berufsausübung nur aus, wenn …“ ist zu weit: § 9 Abs 1 verlangt mehr; gemeint ist der Ausschlussgrund des Abs 2.
    Die Toleranzfrist steht als Tatsache, ist aber eine Lesart (Punkt 2).
14. **§ 14 Abs 2.** Kopf und PR nennen die zweijährige Befristung als umgesetzt; gerechnet werden nur Stichtag und Nachfrist. `KardioG/Ausbildung` sagt „volle Kalendermonate“,
    gerechnet wird ab dem Monatstag des Beginns.
15. **Prüfblatt und Abgleich.** Tabelle 1 endet bei § 56, §§ 57 bis 65 fehlen (darunter § 64 Abs 9, Punkt 1); `Abgleich` nennt `toleranzEingehalten`, das es nicht gibt.

Ohne Beanstandung: Beträge des § 53 samt Bereich bei offener Gefahr, keine stillen Voreinstellungen, keine ungelesenen Parameter, jede Wertung bleibt dreiwertig.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Wie Fund 3 der Rechtsprüfung |
| 2 | Wie Fund 1 der Rechtsprüfung |
| 3 | Wie Fund 2 der Rechtsprüfung |
| 4 | Vor dem 1. 7. 2002 `offen`; §§ 57, 58 unter „Nicht modelliert“; Frage sagt „erstmals“ |
| 5 | Frage setzt voraus, dass nie als Kardiotechniker gearbeitet wurde |
| 6 | `imRahmen` ist eine `Wertung` mit `offen` am Grenztag |
| 7 | Kommentare berichtigt; `ausschlussgrundAbs2Ab` bezieht `none` auf den Beurteilungstag |
| 8 | Als ausgewiesen gekennzeichnet, aus „Befunde“ entfernt |
| 9 | § 26 im Docstring genannt; der Befund ist durch einen mit Satz ersetzt |
| 10 | Eingabe in Monaten und Tagen |
| 11 | Nicht ergänzt: das Ende der Zweijahresfrist ist nicht modelliert, eine Fristenzeile hätte kein belegtes Datum |
| 12 | Fragen neu gefasst |
| 13 | Zeile neu gefasst |
| 14 | Kopf von `KardioG/Ausbildung` berichtigt; im PR-Text § 14 Abs 2 nicht mehr als umgesetzt genannt |
| 15 | Prüfblatt ergänzt; `Abgleich` ist eine Arbeitsnotiz außerhalb des Beitrags |
