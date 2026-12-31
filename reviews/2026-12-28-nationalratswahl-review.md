# Review Nationalratswahl mit Mandatsrechner (Branch nrwo-rechner)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Befunde: K1: 4, K2: 1, K3: 4, K4: 5.** Die Mandatsrechnung selbst: kein Befund.

## K1 (falsches Rechtsergebnis)

### 1. Entscheidungsbaum: „Frist von 6 Monaten danach“ läuft scheinbar ab dem Urteil
`AustrianLawLean/NRWO/DiagrammWahlrecht.lean:180`, `site/dot/waehlbarkeit.dot:9`: „… verurteilt …, und ist die Frist von 6 Monaten danach noch nicht um?“
§ 41 Abs 1: „Die Frist beginnt, sobald die Strafe vollstreckt ist und mit Freiheitsentziehung verbundene vorbeugende Maßnahmen vollzogen oder weggefallen sind“.
Wer vor mehr als 6 Monaten verurteilt wurde und noch in Haft ist, antwortet „nein“ und bekommt „Ja“.
Vorschlag: „… und sind seit dem Ende der Strafe (bei ganz bedingter Strafe: seit der Rechtskraft) noch keine 6 Monate vergangen?“

### 2. Ausschluss endet nach dem Stichtag: Seite sagt, der Stichtag zähle
`site/nationalratswahl.md:20` („Außer beim Alter zählt der Stichtag“), Baum `w-ausschluss` → „Nein, solange der Ausschluss dauert“.
§ 22 Abs 2: „Fällt das Ende des Ausschlusses vom Wahlrecht in die Zeit nach dem Stichtag, so kann bis zum Ende des Einsichtszeitraums (§ 25 Abs. 1) die Aufnahme in das Wählerverzeichnis begehrt werden.“
Folge: Die Person versäumt den Antrag und verliert die Stimme. Vorschlag: diesen Satz auf der Seite und im Kasten unter den Bäumen nennen.

### 3. Beschriftetes Wahlkuvert fehlt
`site/nationalratswahl.md:113-115`: nur „leeres Wahlkuvert“, danach „Bemerkungen auf dem Stimmzettel schaden nicht“.
§ 81 Abs 2: „Leere oder abgesehen vom Aufdruck gemäß § 64 Abs. 1 beschriftete Wahlkuverts zählen als ungültige Stimmzettel.“ § 60 Abs 3 Z 9: Briefwahl nichtig, wenn „das Wahlkuvert, abgesehen vom Aufdruck …, beschriftet ist“.
Vorschlag: „Schreiben Sie nichts auf das Wahlkuvert, sonst zählt die Stimme nicht.“ (bei Briefwahl und Ungültigkeit).

### 4. § 41 Abs 2 fehlt: falsches „nicht wählbar“
`site/nationalratswahl.md:41`, Baum `k-waehlbarkeit` → `kb-waehlbarkeit`.
§ 41 Abs 2: „Ist nach anderen gesetzlichen Bestimmungen der Eintritt von Rechtsfolgen ausgeschlossen, sind die Rechtsfolgen erloschen oder sind dem Verurteilten alle Rechtsfolgen nachgesehen worden, so ist er auch von der Wählbarkeit nicht ausgeschlossen.“ (etwa Jugendstraftaten; JGG hier nicht nachgelesen).
Vorschlag: Ausnahme auf der Seite und in der Frage nennen.

## K2

### 5. „Was bewiesen ist“ lässt eine Voraussetzung weg
`site/nationalratswahl.md:145`: „Gibt es keine Überhang-Partei, ist das Ergebnis das gewöhnliche D’Hondt-Verfahren.“ Der Satz `ohne_ueberhang_dhondt` (DrittesVerfahren.lean:568) verlangt auch `keinLos` (kein Gleichstand). Vorschlag: „Ohne Überhang und ohne Gleichstand …“.

## K3

### 6. Eingaben im Rechner werden still umgedeutet
`web/src/scripts/rechner/mandate.ts` (`ganz`, `feld`): In `type=number` ist „420.000“ eine gültige Dezimalzahl und ergibt 420 Stimmen. Mehr als 100 Mio. Stimmen oder mehr als 183 Mandate werden ohne Hinweis gekappt (das Feld zeigt weiter die Eingabe); negative Werte und „1.290.000“ werden 0. Vorschlag: `step`/Gültigkeit prüfen (`validity`) und eine Meldung zeigen, oder Textfeld mit eigenem Einlesen.

### 7. Rechner sagt nicht, dass alle Parteien einzutragen sind
4 % und Wahlzahl beziehen sich auf die Summe der eingetragenen Zeilen (§§ 96 Abs 7, 100, 107: alle gültigen Stimmen). Lässt man „Sonstige“ weg, kann eine Partei fälschlich über 4 % kommen. Vorschlag: ein Satz bei beiden Rechnern.

### 8. Ende des Ausschlusses unvollständig (§§ 22, 41)
`site/nationalratswahl.md:26, 43`. Es fehlen: „und mit Freiheitsentziehung verbundene vorbeugende Maßnahmen vollzogen oder weggefallen sind“ (sonst zu frühes Ende) und „ist die Strafe nur durch Anrechnung einer Vorhaft verbüßt worden, so endet der Ausschluss mit Rechtskraft“ (§ 22; bei § 41 beginnt dann die 6-Monats-Frist).

### 9. Wahlkarte schriftlich: „einlangen“ fehlt
`site/nationalratswahl.md:81` (Zeile „4 Tage“). § 39 Abs 1: „Der Antrag muss spätestens am vierten Tag vor dem Wahltag bei der zuständigen Behörde einlangen.“ Wer am 4. Tag die Post aufgibt, ist zu spät. Vorschlag: „Schriftlicher Antrag muss eingelangt sein“.

## K4

10. `site/nationalratswahl.md:139`: „Alle 183 Mandate“; § 107 Abs 3: 183 abzüglich der Mandate von Parteien ohne Bundeswahlvorschlag (Rechner und Lean rechnen richtig).
11. `site/nationalratswahl.md` „Wählbar ist …“: B-VG Art 26 Abs 4 (laut Zitat in Wahlrecht.lean) verlangt auch die Wahlberechtigung. Die Seite sagt das nicht, der Baum schon (dort mit Link auf § 22 statt auf das B-VG).
12. Aus dem Ausland „nur auf Antrag“: § 2 Abs 3 WEviG führt auch, wer beim Wegzug den Umstand schriftlich anzeigt, bis zu zehn Jahre weiter.
13. Wahlkarte: Kein Duplikat bei Verlust (§ 39 Abs 7). Das fehlt; für Laien wichtig.
14. Bedienung: Nach Umbenennen behalten `aria-label` und Löschen-Knopf den alten Namen; nach „Löschen“ geht der Tastaturfokus verloren. Ohne JavaScript steht „Ändern Sie sie nach Belieben“, ändern geht dann nicht.

## Seite: Aussage gegen Paragraf

| Aussage | § | Urteil |
|---|---|---|
| 183 Abgeordnete; Stichtag 82. Tag | 1 | stimmt |
| Staatsbürgerschaft, 16 am Wahltag, kein Ausschluss | 21 | stimmt |
| Stichtag außer beim Alter | 21 Abs 2, 22 Abs 2 | Befund 2 |
| Ausschluss: kann, ≥ 1 Jahr Delikte bzw. > 5 Jahre | 22 Abs 1 | stimmt |
| Ende mit Vollstreckung | 22 Abs 2 | unvollständig (8) |
| Verzeichnis Hauptwohnsitz; ab 21. Tag, 10 Tage; 61–52 bzw. ab 58 | 24, 25 | stimmt |
| Berichtigung in der Einsichtsfrist | 28 | stimmt |
| Ausland: Antrag, alle 10 Jahre | WEviG 2, 3 | im Kern stimmt (12) |
| Wählbar: Stichtag, 18 am Wahltag | 41 Abs 1 | stimmt (11) |
| 6 Monate unbedingt / 1 Jahr bedingt / Korruption | 41 Abs 1 Z 1–3 | stimmt |
| Ende 6 Monate nach Vollstreckung | 41 | unvollständig (4, 8) |
| 3 Abgeordnete oder 100/200/400/500 je Land | 42 Abs 2 | stimmt |
| persönlich, Lichtbild, kostenlos, einmal | 42 Abs 3, 4 | stimmt |
| 435 Euro bar, sonst nicht eingebracht | 43 Abs 4 | stimmt |
| Bundeswahlvorschlag mitunterschrieben | 106 Abs 2 | stimmt |
| 58/17 Uhr, 55/17 Uhr, 52, 48, 44 | 42, 47, 50, 49, 106 | stimmt |
| Wahlkarte 4. Tag / 2. Tag 12 Uhr / Bote | 39 Abs 1 | stimmt bis auf „einlangen“ (9) |
| Wahlzeit endet spätestens 17 Uhr | 52 | stimmt |
| Verhinderung, Grund, nicht telefonisch, kein Vertreter | 38, 39 | stimmt |
| Briefwahl: Schritte, 17 Uhr, Abgabe, Überbringer | 60 Abs 2 | stimmt |
| Ausland 6. Tag, außerhalb EWR/Schweiz 9. Tag | 60 Abs 2 | stimmt |
| Wahllokal mit Ausweis | 70, 56 | stimmt |
| Ungültigkeitsgründe (8 Punkte), Bemerkungen | 81 Abs 1, 3 | stimmt |
| leeres Kuvert, mehrere Stimmzettel | 81 Abs 2 | unvollständig (3) |
| je eine Vorzugsstimme Bund/Land/Region | 79 | stimmt |
| 14 % / 10 % oder Wahlzahl / 7 % | 98, 102, 108 | stimmt |
| Mandate auf Länder, 39 Regionalwahlkreise | 3, 4 | 4 stimmt; Zahl 39 nicht nachgezählt |
| Wahlzahl aufrunden, Grundmandate | 96 Abs 7, 97 | stimmt |
| Grundmandat oder 4 %, Abzug | 100, 101 | stimmt |
| D’Hondt, Los, Überhang mit Wiederholung | 107 | stimmt bis auf „alle 183“ (10) |

## Entscheidungsbäume
Reihenfolge (Staatsbürgerschaft, Alter, Ausschluss, Verzeichnis, Wahlkarte) passt; §§ 22 und 41 sind getrennt, „Wählen dürfen Sie aber“ ist durch die Reihenfolge gedeckt. Befunde 1, 2, 4. Der Endknoten „Ja. Beantragen Sie eine Wahlkarte“ nennt keine Frist (Vorschlag: „rechtzeitig, schriftlich bis 4 Tage vorher“).

## Rechner gegen Lean und Gesetz
Wahlzahl `floor+1` (auch bei glatter Teilung), Grundmandat oder 4 % aller Stimmen (`Stimmen*25 ≥ Summe`), Abzug von Parteien ohne Bundeswahlvorschlag, Abs 6 Satz 3/4 (Los), Abs 7 mit Wiederholung: deckt sich. Beispieltabellen der Seite mit node nachgerechnet: stimmen. Vergleichsfälle an den Rändern vorhanden (3,99/4/4,01 %, Überhang ein- und zweimal, drei Losfälle, leere Liste, 1500 + 500 gewürfelte). Die Oberfläche `mandate.ts` (Kappen, „Warum“-Texte) hat keinen Test.

## Werkzeuge
`stellen.py --streng` (NRWO) 0 Fehler; `stellen.py` 0 Fehler; `hinweise.py` 0; `zitate.py --offline` meldet 1 (Seitenzeile 4, eigene Überschriftsfrage in Anführungszeichen, wohl Fehlalarm, 3 Dokumente ohne Text); `kernlogik.py` 0 harte Verstöße; `test_uebersicht_nationalratswahl.py` OK.

## Nicht geprüft
Nichts gebaut (kein Lean, kein web-Test, kein Browser, CSS/Halbkreis nicht angesehen); Lean-Beweise und die neuen Module nicht Funktion für Funktion verglichen (Auftrag: Seite, Bäume, Rechner); keine Judikatur; aktueller Text B-VG Art 26 nicht im Zwischenspeicher.
