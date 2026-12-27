# Review: StKBBG 2019 und Bgld. KBBG 2009, Gruppen, Personal, Betrieb (27. 12. 2026)

Unabhängige Gegenprüfung: zuerst Normtext und Signaturen, dann Code. Kein Build. Inoffiziell, keine Rechtsauskunft.
`S/` = `AustrianLawLean/StmkKBBG/`, `B/` = `AustrianLawLean/BgldKBBG/`.

## Klasse 1: falsches Ergebnis

1. `S/Personal.lean`, `gemeinsameLeitung`: `9 1 false` ergibt `some false`. § 19 Abs 2 begrenzt nur, wenn sich die Einrichtungen „nicht am selben Standort“ befinden. Vorschlag: bei einem Standort `true`.
2. `S/Personal.lean`, `gruppePersonal`: 25 Kinder, 1 Fachkraft, 1 Hilfe ergibt `some true`. § 17 Abs 3 lit. b verlangt über der Höchstzahl „und fehlender Genehmigung einer Überschreitung mindestens eine weitere Kinderbetreuerin“. Der Kopf zitiert das, die Funktion rechnet es nicht, „Nicht modelliert“ nennt es nicht. Vorschlag: Einrichtungsart, Stichtagshöchstzahl und Genehmigung als Eingaben.
3. `S/Betrieb.lean`, `anwesenheitGenug`: `false false 4 240` ergibt `some true`, `false false 2 240` `some false`. § 32 Abs 1: Vier Tage sind nur die Untergrenze für „Abweichungen … aus familiären und beruflichen Erfordernissen“ (Einschreibung: fünf Tage); ohne Erfordernis ist ein Fehlen am fünften Tag nicht gedeckt. Dagegen ist „im Fall einer gerechtfertigten Verhinderung“ ein Fernbleiben zulässig; diese Eingabe fehlt. Vorschlag: ohne Erfordernis alle fünf Tage, Verhinderung als Eingabe. § 32 Abs 2 (ganztags: am Vormittag) nennen oder modellieren.
4. `S/Gruppen.lean`, `aegZulaessig`: `3 4 9 false false true` ergibt `some .offen`. § 14 Abs 9 Z 4 erlaubt außerhalb der Ferien höchstens „maximal acht Volksschulkinder“; neun sind nach jeder Lesart unzulässig. Ursache ist `|| decide (unterDrei = 4)` in `moeglich`. Vorschlag: `unterDrei = 4 ∧ schueler ≤ 8`, Grenzsatz mit 8 und 9.
5. `B/Personal.lean`, `vertretungZulaessig`: Hilfskraft, 20 Tage ergibt immer `some false`. § 14 Abs 7: „In den Ferienzeiten … kann statt der pädagogischen Fachkraft eine pädagogische Assistenz- oder Hilfskraft eingesetzt werden.“ Vorschlag: Eingabe `ferien`.

## Klasse 2: fehlend oder überzogen

6. `S/Gruppen.lean`, `kindergartenZulaessig` und `Fragen/KinderbetreuungBetrieb.lean`, `frage_steiermark_gruppe`: 23 ohne Zusatzkraft ist „Nein“. Möglich bleiben die Bewilligung nach § 14 Abs 10 Z 2 und, gerade für den gefragten Winter 2026, § 68c Abs 2: „Bereits erteilte Ausnahmebewilligungen für das Kinderbetreuungsjahr 2026/27 bleiben aufrecht.“ Vorschlag: Eingabe `bewilligt`, Antwort mit diesem Vorbehalt.
7. `S/Gruppen.lean`, `kindergartenZulaessig`, `krippeZulaessig`, `hortZulaessig`: `eingeschraenkt` sperrt nur die Überschreitung. Eine „bescheidmäßige Einschränkung der Kinderhöchstzahlen“ senkt die Zahl: bei Bescheid über 18 sind 22 nicht zulässig, das Modell sagt `true`. Vorschlag: `Option Nat` mit der Bescheidzahl.
8. `S/Gruppen.lean`, `kindergartenHoechst`: ohne Stichtagsgrenze, für 2019 kommt 22; der Kopf sagt `none` für frühere Tage, `kiga_hoechst_bereich` behauptet 20 bis 22 für jeden Tag. Vorschlag: `Option Nat`.
9. `S/Personal.lean`, `gruppePersonal`, `einePersonGenuegt`: für Kinderhäuser falsch (1 + 1 genügt), § 17 Abs 3 lit. d verlangt „mindestens drei Personen“. Lit. d fehlt in der Funktion und in „Nicht modelliert“.
10. `S/Personal.lean`, `gemeinsameLeitung`: „die in einem örtlichen Naheverhältnis liegen“ (8 Gruppen) und das „sehr enge“ Naheverhältnis (12) sind weder Eingabe noch Annahme.
11. `S/Personal.lean`, `vertretungPflicht`: `some false` bis 42 Tage, obwohl § 24 Abs 2 Satz 2 schon „während der Zeit von sechs Wochen“ in Kindergärten zwei Personen je Gruppe verlangt; § 55 Abs 2 verlangt in der Nachmittagsbetreuung Vertretung „für einen Verhinderungsfall“. Eingrenzen und nennen.
12. `S/Betrieb.lean`, `ausschluss`: ohne Mahnung und Rückstand `some .nicht`, obwohl lit. b (Störung) nicht modelliert ist und allein zum Ausschluss genügen kann. Vorschlag: Störung als `Wertung`.
13. `S/Gruppen.lean`, `aegZulaessig`: Die Summe „sieben“ zählt Köpfe. Nach „doppelt zählen … darf dabei“ ist auch die doppelte Zählung lesbar (3 unter drei und 4 Volksschüler: 7 oder 10). Die Lesart steht nicht im Kopf.

## Klasse 3: kleiner

14. `S/Betrieb.lean`, `aufenthaltZulaessig`: Halbtag mit Nachmittagsbetreuung läuft als `.erweitert` mit zehn Stunden; § 13 Abs 2 nennt diese Verbindung nicht (offene Lesart).
15. `S/Personal.lean`, `fortbildungErfuellt`: Der Kindernotfallkurs ist „regelmäßig aufzufrischen“, nicht jährlich. Parameter als „gültig aufgefrischt“ beschreiben.
16. `S/Betrieb.lean`, `ausschluss`: ein `gemahnt` für lit. a und c; die Mahnung zu einer anderen Pflicht trägt den Beitragsausschluss.
17. `B/Gruppen.lean`, `ueberschreitungZulaessig`: Mitteilung nach `ab` ergibt `none`; die zwei Wochen sind dann sicher versäumt (`some false`).
18. `B/Personal.lean`, `assistenzHalbStunden`: Öffnung nur in ganzen Stunden; Minuten verwenden.
19. `S/Gruppen.lean`, `nachmittagBetreuer`: 11 und mehr Kinder (nach § 54 Abs 1 unmöglich) ergeben 2 statt `none`.
20. `S/Gruppen.lean`, `erhoeht`: bündelt „keine Bedenken“ (Wertung), Zustimmung und Bedarf in einem `Bool`; die Docstrings von Krippe und Hort nennen nicht alle.

## Klasse 4: Prosa

21. `S/Personal.lean`, Befund: Zehn Kleinkinder (errechnet 15) liegen über der Höchstzahl 14; „mit Überschreitung nach § 14 Abs 9“ ergänzen.
22. `B/Personal.lean`, `fortbildungTage`: § 32 sagt „im Ausmaß von“, nicht „mindestens“.
23. Prüfblatt Steiermark: „§ 9-11 M“, aber § 9 steht in `S/Betrieb.lean` unter „Nicht modelliert“.

## Ohne Fund

Stufen 22/21/20 (11. 9. 2028, 8. 9. 2031), Faktor 1,5, Strafrahmen beider Länder, Burgenland: Gruppenzählung, Schließtage, Kündigung am 6. 1. 2027 zum 31. 3. (Lesart ausgewiesen). Stichprobe der mit „-“ markierten Stellen (StKBBG §§ 28, 31; Bgld. KBBG §§ 15, 20, 25): ohne Wirkung. Wiederholte Abfrage „Bgld KBBG“ (LVwG): 3 Treffer zu §§ 24 und 31, wie im Prüfblatt.

## Erledigung

Jeder Befund wurde am Gesetzestext geprüft.

| Befund | Erledigung |
|---|---|
| 1, 10 | am selben Standort keine Gruppengrenze; Eingabe `nahe` |
| 2, 9 | `gruppePersonal` mit Einrichtungsart und Überschreitung ohne Genehmigung; Kinderhaus drei Personen |
| 3 | Verhinderung als Eingabe, ohne Erfordernis zwischen Mindesttagen und fünf `none`; § 32 Abs 2 unter „Nicht modelliert“ |
| 4 | höchstens acht Volksschulkinder auch bei vier unter drei |
| 5 | Eingabe `ferien` (§ 14 Abs 7 Satz 2) |
| 6, 7, 8 | Eingaben `bescheid` und `ausnahmeBewilligt`; `kindergartenHoechst` mit `none` vor dem Stichtag; Frage ergänzt |
| 11 | unter „Nicht modelliert“ |
| 12, 16 | lit. b als Eingabe, getrennte Mahnungen |
| 13 | Lesart im Kopf mit Beispiel |
| 14 | eigene Form für Halbtag mit Nachmittag, Aufenthalt `none` |
| 15, 20, 22 | Doc-Kommentare präzisiert |
| 17 | Mitteilung nach Beginn ergibt „nein“ |
| 18 | Ausmaß in Minuten |
| 19 | mehr als zehn Kinder `none` |
| 21 | Befund ergänzt |
| 23 | Prüfblatt berichtigt |
