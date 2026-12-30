# Review: K-WFG §§ 9 und 35, K-LWG § 6b Abs 3, Fragen FoerderungKaernten

Gelesen: `KrntWFG/Foerderung.lean`, `KrntLWG/Alm.lean`, `Fragen/FoerderungKaernten.lean` gegen die lokalen Volltexte und `ris-cache`. Kein Build. Schritt 1 lief vor dem Lesen der Module, die Satzaussagen waren aber schon aus einer Namenssuche sichtbar.
Keine verdrehte Ungleichung; Schwellen und Stichtage stimmen.

## 1. Funde

### Klasse 1 (falsches Ergebnis oder Fehllesung)
1. `KrntWFG/Foerderung.lean`, Kopf „Nicht modelliert“: nennt „die Übergangsregel des § 39 Abs 2 (bis 31. Dezember 2001: zehn Millionen Schilling)“. § 39 Abs 2 sagt etwas anderes: „Der Fonds hat auf Förderungen, die vor dem Inkrafttreten dieses Gesetzes beantragt worden sind, die bisherigen Rechtsvorschriften anzuwenden.“
   Die Schilling-Regel steht in Anl. 1, Art II Abs 2 LGBl Nr 48/2000. Die echte Regel des § 39 Abs 2 (Altanträge, betrifft auch § 9) fehlt.
2. `KrntLWG/Alm.lean`, `almNach`, Befund 1, `alm_flaeche_fehlt_nein`: Abs 3 nennt als Alm auch „sowie sonstige dazugehörige Grundflächen, Gebäude und andere Anlagen (zB Viehunterstände, Zäune, Wege, …)“. Das fehlt im Modell und unter „Nicht modelliert“; der Auszug im Kopf endet genau davor.
   Beispiel: 0,1 ha dazugehörige Grundfläche oder eine Hütte einer 8-ha-Alm gehört nach dem Text dazu, `almNach .ja .ja 1000 0 = nein`. Mindestens ausweisen und Befund/Docstring auf die Kulturfläche einschränken („die weidewirtschaftlich genutzte Kulturfläche selbst“).
3. `verzinsung`: `basis : Nat` schließt einen negativen Basiszinssatz aus, den § 9 Abs 2 („verändert sich in dem Ausmaß …“) nicht ausschließt. Hypothetisch Basis −0,62 %: richtig 3,38 % (bei Referenz darunter), eingeben lässt sich nur 0, Ergebnis 4,00 %. `Int` verwenden oder als Annahme nennen.

### Klasse 2 (Behauptung stärker als belegt)
4. `KrntLWG/Alm.lean`, „Nicht modelliert“: Abs 4 bis 8 seien Regeln „ohne eigene Rechtsfolge für Personen“. Falsch: Abs 5 „Der Eigentümer und der Nutzungsberechtigte einer Alm haben der Landesregierung auf ihr Verlangen hin die für die Führung des Almkatasters erforderlichen Auskünfte zu erteilen.“ Abs 6 und 7 lit a geben Zugangsrechte. Grund berichtigen oder modellieren.

### Klasse 3 (Wortlaut, Benennung, Vollständigkeit)
5. `Alm.lean`, Befund 2: „49 999 m² … genügen nicht, 50 000 m² genügen (`alm_grenze_gesamt`, `alm_grenze_futter`)“. Den 49 999-Fall beweist `alm_grenze_gesamt_unter` (mit Futter 29 999); `alm_grenze_futter` betrifft 30 000 m² Futterfläche. „strikt“ passt nicht zu inklusiven Grenzen.
6. `alm_grenze_futter` (`0 30000`): Futterfläche größer als Gesamtfläche, vermutlich unmöglich (der Text regelt das Verhältnis nicht). Besser `30000 30000`.
7. `frage_alm_eignung_offen`: Die Frage nennt nur fünf Hektar, der Satz setzt `kulturflaeche = .ja`. Die Annahme „landwirtschaftliche Kulturfläche“ gehört in Frage oder Antwort.
8. `zustimmungErforderlich`: Kein Beispiel, in dem lit c (`befangen = .ja`) entscheidet; ein Weglassen von `befangen` in der `oder`-Verknüpfung bliebe vermutlich unentdeckt (nicht per Mutationslauf geprüft). Satz `zustimmungErforderlich 0 nein ja = ja` ergänzen.
9. § 9: „vom Tag der Auszahlung der Fondsmittel an“ (Zinsbeginn) sowie Rückerstattung bzw. „nach Kündigung vorzeitig fällig“ (Darlehen) sind weder modelliert noch unter „Nicht modelliert“ genannt. `verzinsungAusgeloest` ist der Auslöser des ganzen Vorbehalts, nicht nur der Verzinsung.
10. § 35 Abs 3: „vor Zusicherung“ und „unter Vorlage einer Stellungnahme zum Förderungsfall“ fehlen unter „Nicht modelliert“.
11. Kopf § 9, Kurzfassung c): „Auflagen nicht eingehalten“ lässt „den Erfolg … sichernde“ weg; b) lässt „nicht innerhalb eines zumutbaren Zeitraumes“ weg.

## 2. Bestandene Prüfungen
* `verzinsung` = max(Basis + 4 Punkte, Referenz); beide `verzinsung_mindestens_*` und beide Beispiele (750, 500) nachgerechnet.
* `verzinsungAusgeloest`: a, b, c alternativ („oder“); `ausgeloest_bei_a/b/c`, `beispiel_ausgeloest_nein/offen` richtig.
* „überschreiten“ strikt: `zustimmung_genau_schwelle_nein`, `zustimmung_ueber_schwelle_ja`, Cent-Umrechnung; lit a, b, c alternativ; Monotonie.
* § 35: `LKT40010737` (04.05.2016 bis 31.12.2024) und `LKT40020086` (ab 01.01.2025) im Cache, Abs 3 in der Schwelle und lit a bis c gleich; `beispiel_zustimmung_stichtag_*` passen.
* § 9: `LKT12002530` (15.04.1993) gleicht dem Volltext.
* `flaecheReicht`: „zumindest“ inklusiv, „oder“ zwischen den Flächen; `alm_grenze_gesamt`, `alm_grenze_gesamt_unter`, `alm_flaeche_monoton`.
* `LKT40015134` ab 16.12.2020; `LKT40012691` ohne „Hektar“ (und ohne „Mahd“); Stichtagsbeispiele 15./16.12.2020 richtig, davor `none`.
* Fragen `frage_zustimmung_800000`, `frage_zustimmung_750000`, `frage_alm_zu_klein` passen zum Text.

## 3. Offene Punkte
* „§ 9 seit 1993 unverändert“: nur das eine Dokument `LKT12002530.txt` liegt vor; eine frühere Fassungsgeschichte ist daraus nicht belegbar.
* Rechtsprechung: Die Titelsuche ohne Treffer ist aus den lokalen Quellen nicht nachprüfbar; die Normsuche zu §§ 9, 35, 6b ist laut Kopf noch offen.
* „Referenzzinssatz“ wird in `Krnt-10000161.txt` § 9 nicht definiert; als Eingabe vertretbar.
* Ob § 35 Abs 3 auch für Aufgaben gilt, die der Fonds nach § 3 Abs 1a, 1b und § 5 für das Land wahrnimmt, lässt Abs 4 (`Krnt-10000161.txt`) offen.

## Erledigung

| Nr | Klasse | Erledigung |
| --- | --- | --- |
| 1 | 1 | Kopf von `KrntWFG/Foerderung.lean` korrigiert: die Schilling-Regel steht im Anhang (Zeile „Bis zum Ablauf des 31. Dezember 2001 …“), nicht in § 39 Abs 2; Fundstelle als nicht eindeutig zugeordnet genannt. |
| 2 | 1 | `KrntLWG/Alm.lean`: die Flächenmerkmale gelten für die Kulturfläche; die dazugehörigen Grundflächen, Gebäude und Anlagen zählen nicht zu den Hektar und sind im Kopf ausgewiesen. Frage `frage_alm_eignung_offen` nennt die Kulturfläche. |
| 3 | 1 | `verzinsung` mit `Int` (Basiszinssatz kann negativ sein); Beispiel `beispiel_verzinsung_negativ` (-62 bei Referenz 0 gibt 338). |
| 4 | 2 | Nicht-modelliert-Liste zu § 6b Abs 4 bis 8 korrigiert: Auskunftspflicht (Abs 5) und Einsicht (Abs 6, 7 lit a) genannt. |
| 5 | 3 | Befund 2 umformuliert; „strikt“ entfernt, Sätze genannt. |
| 6 | 3 | `alm_grenze_futter` mit 30 000 / 30 000 m². |
| 7 | 3 | Frage nennt die Kulturfläche (`.ja`). |
| 8 | 3 | Beispiel `beispiel_zustimmung_befangen` (lit c allein ja). |
| 9 | 3 | Zinsbeginn (Auszahlung) und Rückerstattung im Kopf unter „Nicht modelliert“. |
| 10 | 3 | Stellungnahme und „vor Zusicherung“ unter „Nicht modelliert“. |
| 11 | 3 | Kopf: § 9 Abs 1 Buchstaben a bis c ausgeschrieben. |
