# Review: Fischereireviere, Pacht und Aufsicht (Wien, Vorarlberg), zweiter Durchgang

Stand 25. 12. 2026. Geprüft: `VbgFischG/{Revier,Aufsicht}.lean`, `WrFischG/{Pacht,Aufsicht}.lean`, `Fragen/FischereiReviere.lean`.
Zuerst Gesetzestext und eigene Antworten, dann das Modell, danach die Fixes des früheren Reviews. Die Beispiele unten sind von Hand
aus den Definitionen nachgerechnet, nicht ausgeführt. Ohne RIS-Abfragen und ohne `lake`. Keine Rechtsauskunft.

Die elf Fragen kommen zum selben Ergebnis wie die eigene Lösung.

## Klasse 1: falsches Ergebnis (keine Funde)

## Klasse 2: fehlende Bedingung oder offene Frage fest entschieden

1. **Frühjahr 2020: feste Antworten statt `offen`** (`WrFischG/Pacht.lean`: `nachfolge`, `ansuchenEnde`, `erlagEnde`,
   `anteilVerlangenRechtzeitig`, `begehrenRechtzeitig`, `ausscheidungsantragRechtzeitig`; `VbgFischG/Revier.lean`:
   `vorlageRechtzeitig`, `vertragWirksam`). Die Köpfe sagen „die Antworten gelten nicht“, die Funktionen antworten trotzdem.
   * Tod 15. 1. 2020, Erklärung 20. 4. 2020: `nachfolge` sagt am 1. 6. 2020 `erloschen`.
   * Fällig 1. 10. 2019, Verlangen 15. 4. 2020: `nein`.
   * Vbg: Vorlage 2. 3. 2020, Beanstandung 20. 4. 2020: `vertragWirksam` sagt `ja`.
   §§ 1, 2 und 6 COVID-19-VwBG können diese Fristen verlängert haben. Das Repo hat dafür schon ein Muster
   (`Grundlagen/GrundverkehrFrist.lean`, `offenBis`: bis zum verlängerten Ende `offen`). **Vorschlag:** so übernehmen, oder für
   berührte Fristen `none`.
2. **`VbgFischG/Aufsicht.lean`, `darfAuffordern` / `Betretung`:** § 22 Abs 4 lit c hat zwei Hälften: „in der Fortsetzung der
   strafbaren Handlung verharren **oder sie zu wiederholen suchen**“. Feld `verharrtTrotzAbmahnung` und Docstring nennen nur die erste.
   Wer nach der Abmahnung aufhört und es dann erneut versucht, wird mit `false` eingegeben und bekommt `nein`. **Vorschlag:** zweites
   Feld oder umbenennen und beide Hälften nennen, mit Beispiel.
3. **`WrFischG/Aufsicht.lean`, `wiederholungZulaessig`:** Antritt 1. 3., Wiederholung 1. 6. ergibt fest `true`. § 57c Abs 6 sagt
   „frühestens **nach** drei Monaten“; nach § 32 Abs 2 AVG endet die Dreimonatsfrist erst mit Ablauf des 1. 6. Die Gastkarte im selben
   Modul führt den gleichartigen Grenztag als offen. **Vorschlag:** 1. 6. offen (`Wertung`) oder die Lesart im Kopf begründen.

## Klasse 3: schwach oder Lesart nicht ausgewiesen

4. **`WrFischG/Pacht.lean`, `anteilVerlangenRechtzeitig`:** Ein Verlangen vor der Fälligkeit (fällig 1. 3. 2026, verlangt
   1. 3. 2025) ergibt `ja`. § 21 Abs 4: „binnen einer Frist von sechs Monaten **ab** dem Fälligkeitstermin“. **Vorschlag:** vor
   `faellig` `offen` oder `nein`.
5. **`nachfolge`:** Eine Erbenerklärung **vor** der Einantwortung zählt und führt nach ihr zu `eingetreten`. § 20 Abs 3 sagt
   „innerhalb von drei Monaten **nach** rechtskräftiger Einantwortung“. **Vorschlag:** Lesart nennen und Gegenfall `none`.
6. **`VbgFischG/Aufsicht.lean`, `andererAufseherNoetig`:** § 20 Abs 2 Satz 2 erklärt §§ 21 und 22 für sinngemäß anwendbar, wenn
   der Bewirtschafter selbst beaufsichtigt. Ob er dann eine Bewilligung der Behörde braucht (§ 21 Abs 1), ist weder Eingabe noch
   im Docstring genannt; `true ja` ergibt `nein` (kein anderer nötig). **Vorschlag:** im Docstring und unter ‚Nicht modelliert‘ sagen.

## Klasse 4: Prosa und Kleinigkeiten

* `Fragen`, `frage_wien_gastkarte_grenze`: Frage und Antwort nennen Wien nicht.
* `letzterTagVorAblauf`, Rest von Fund 1 des früheren Reviews: bei Pachtende 30. 5. 2027 ist der letzte Tag der 27. 2., der
  28. 2. ergibt fest `nein`, obwohl 28. 2. plus drei Monate (28. 5.) noch vor dem Ablauf liegt. Ebenso möglich um den 30. 12.
  (30. 9.). Im Kopf als Lesart nennen oder diese Tage offen lassen.
* `VbgFischG/Revier.lean`, Docstring `wirksam_ohne_beanstandung`: „auch wenn er nicht behoben werden musste“ ergibt keinen Sinn.
  Docstring des Beispiels zu `vorlageRechtzeitig`: „Vor dem 1. Februar 2027 fällt …“ meint „Bei Beginn am 1. Februar 2027“.
* `wirksam_ohne_beanstandung`, `hoechststrafe_hoechstens`, `strafrahmen_hoechstens`, `dreimal_nicht_getilgt`,
  `bestellbar_kein_inlaender` entfalten im Wesentlichen nur die Definition; nicht so ausgewiesen, teils in der Modultabelle.
* `sperreImRahmen`: `bestraft`, 0 Monate ergibt `some true`, § 29 Abs 5 sagt „hat … zu verweigern“.
* `beitragZehntelCent`: `wesentlichDarunter = ja` bei Zins über dem erzielbaren Betrag ist unmöglich und liefert trotzdem eine Zahl.
* `PRUEFBLATT.md`, Zeile § 31: nennt noch `vertragEntspricht` (jetzt `vertragFormEntspricht`).

## Frühere Fixes und Prüfblatt
* Die Funde 1 bis 13 des früheren Reviews sind im Code umgesetzt und halten (Rest bei Fund 1 siehe oben). `tools/stellen.py`
  über die vier Module: 0 Fehler, 0 Warnungen.
* Stichprobe ‚ohne Wirkung‘: Vbg § 7 (Abs 4 betrifft nur das Wirksamwerden von Revieränderungen), Vbg §§ 32 bis 34, Wien § 57a:
  kein modelliertes Ergebnis ändert sich.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Frühjahr 2020 | Alle Fristfunktionen geben `none`, wenn die Frist (rückwärts: ihr letzter Tag) die Zeit vom 22. März bis 30. April 2020 berührt; Beispiele, Köpfe angepasst. |
| 2 § 22 Abs 4 lit c | Feld `verharrtOderVersuchtWiederholung` nennt beide Hälften. |
| 3 Wiederholung | `wiederholungZulaessig`: am Tag des Fristablaufs offen, vorher nein, danach ja. |
| 4 Verlangen vor Fälligkeit | offen, mit Beispiel. |
| 5 Erklärung vor Einantwortung | `nachfolge` gibt `none`; im Docstring genannt. |
| 6 § 20 Abs 2 Satz 2 | Im Docstring von `andererAufseherNoetig` genannt, dass die Bewilligung nicht geprüft wird. |
| Klasse 4 | Frage nennt Wien; Randfall im Kopf; Docstrings berichtigt; Entfaltungssätze ausgewiesen; Prüfblatt berichtigt. `sperreImRahmen` mit 0 Monaten und die unmögliche Eingabe bei `beitragZehntelCent` bleiben: beide ändern kein Ergebnis für mögliche Fälle. |
