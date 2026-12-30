# Review TWFG 1991: §§ 19 bis 21, 27 und 28 (Ansuchen, Mietzins, Sanierungsmiete)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut, kein RIS-Abruf (Gesetzestext aus der Gesamtfassung, frühere Fassungen aus dem Zwischenspeicher).

**K1: 2 · K2: 9 · K3: 4 · K4: 2**

## Blind aus dem Gesetzestext (vor dem Lesen des Modells)

Errichtung, Baubeginn 4. 5. 2026: 3. 5. ja, 4. 5. offen, 5. 5. nein. Erwerb 3. 4. 2026 mit Zustimmung: 3. 10. ja, 5. 10. ja oder offen (§ 903 ABGB), 6. 10. nein. § 15 Abs 1, Vollendung 1. 2. 2027: 1. 8. ja, 2. 8. offen, 3. 8. nein. Sanierung 10. 3./10. 6. 2025: 10. 9. 2026 ja, 11. 9. offen, 11. 12. nein. Grundkosten: 1. 7. 2012 3 %; 30. 6. 2012 und 1. 1. 1996 4 %; 31. 12. 1995 6 %, mit Neuvergabe 1. 1. 1996 4 %. 6 von 8 gebunden, 5 von 8 nicht. Alle Tage und Sätze stimmen mit dem Modell überein. Abweichend vom Modell: Baurecht (Baurechtszins), alte Förderungen nach Wohnungsverbesserungs- und Stadterneuerungsgesetz, Erwerb als Vorhaben nach § 15 Abs 1, Vorhaben nach lit f bis i in Frage 6.

## K1: falsches Rechtsergebnis

**K1.1 § 45: § 27 Abs 3, 6, 7 auf Förderungen, für die sie nicht gelten.** `TirWFG/Mietzins.lean`, `hauptmietzins` (Zeile 202), `neuvermietung_mrg`.
§ 45 Abs 9 ordnet § 27 Abs 3, 5, 6 und 7 nur für die Gesetze 1954, 1968, 1984, Wohnhaussanierung und Landeswohnbaufonds an. Für `.wohnungsverbesserung` und `.stadterneuerung` gilt nach Abs 1 das frühere Recht (nur § 11 und § 27 Abs 1 lit d ersetzt). Das Modell prüft `gefoerdert`, `wgg` und `neuvermietungOderEintritt` vor `altesGesetz` und gibt für diese beiden `.nichtGefoerdert`, `.wgg` oder `.mrg46` aus. Es widerspricht damit `Altfoerderungen.regelQuelle … .par27Abs3bis7`, das dort `.frueher` liefert.
Vorschlag: zuerst nach `Altfoerderungen.inAbs9` trennen (außerhalb davon `.altesRecht`), Beispiel dazu.

**K1.2 § 27 Abs 1 lit c: Baurechtszins fehlt.** `TirWFG/Mietzins.lean`, `Lage`, `grundkostenAnteil` (Zeile 189).
Norm: „… zugrunde zu legen sind, im Fall der Einräumung eines Baurechtes aus dem Baurechtszins“. Das Modell kennt kein Baurecht und kappt immer auf den Prozentsatz. Gegenbeispiel: `musterLage` auf Baurecht mit 45 000 Cent Zins ergibt nach dem Text 265 000, das Modell 250 000. Das Zitat im Kopf endet genau vor diesem Halbsatz; weder „Annahmen“ noch „Nicht modelliert“ nennen ihn.
Vorschlag: Feld `baurecht` (lit c = Baurechtszins, ohne Prozentgrenze), Zitat ergänzen; auch in `grundkostenGrenze` und in `frage_grundkosten_2015` nennen.

## K2: fehlende Bedingung, mehr behauptet als bewiesen, Schweigen als Nein

**K2.1 § 27 gilt nur bei Förderung der Errichtung oder des Erwerbes.** `Lage` hat nur `gefoerdert` (§ 2 Abs 3). Eine nur wegen Sanierung geförderte Wohnung bekommt einen Höchstbetrag nach § 27, den es nicht gibt. Vorschlag: Eingabe (oder ausdrückliche Annahme im Kopf und bei `gefoerdert`).

**K2.2 § 28: Förderung und Übergangsrecht fehlen.** `TirWFG/Sanierungsmiete.lean`, `Vereinbarung`, `alleGebunden`, `erhoehungHoechstens`. § 28 Abs 1 setzt „Wohnungen, für deren Sanierung eine Förderung gewährt wurde“ voraus; `alleGebunden` liefert `some true` auch ohne jede Förderung. § 45 Abs 9 nennt § 28 nicht: Für Sanierungen nach den früheren Gesetzen gilt er nicht. Vorschlag: Eingabe für die Förderung nach diesem Gesetz (sonst `none`).

**K2.3 Frage „sechs von acht“.** `Fragen/TirWFGMiete.lean`, `frage_drei_viertel`. „eine der im Gesetz genannten Sanierungen“ ist falsch weit: § 2 Abs 8 nennt lit a bis i, § 28 Abs 2 bindet nur bei lit a bis e (nicht etwa umweltfreundliche Maßnahmen, lit f, oder Teilung und Vergrößerung, lit g). Vorschlag: Vorhaben aufzählen (Dach, fehlende Ausstattung, Schall-, Wärme-, Feuchtigkeitsschutz, Energie und Heizung, Fernwärme) und die Förderung als Bedingung nennen.

**K2.4 Docstring beschreibt einen anderen Satz.** `eigenheim_ohne_zustimmung_nach_baubeginn` (`Ansuchen.lean:184`): Der Docstring sagt „Die Zustimmung schadet beim Eigenheim nie … für einen Tag vor dem Baubeginn“. Bewiesen ist: ohne Zustimmung nach dem Baubeginn `nein`. Docstring ersetzen.

**K2.5 Erwerb und Dienstnehmerwohnung stehen auch in § 15 Abs 1.** `ansuchenRechtzeitig`, `.erwerb`, `.errichtung`. § 5 Abs 1 lit b fördert im 2. Abschnitt nur den Ersterwerb; der sonstige Erwerb ist ein Vorhaben nach § 15 Abs 1 lit a, die Errichtung von Dienstnehmerwohnungen nach lit c. § 19 Abs 3 Satz 4 gibt dafür sechs Monate ab Vollendung, ohne Zustimmung, neben Satz 2 bzw. Satz 1. Das Modell entscheidet still für Satz 1 und 2 (`errichtung_nach_baubeginn_nein`: „verspätet“). Vorschlag: Lesart im Kopf und im Docstring von `Vorhaben` nennen: `.erwerb` und `.errichtung` meinen Vorhaben des 2. Abschnitts (beim Erwerb den Ersterwerb), § 15 Abs 1 ist `.sonstiges`; wo beides passt, offen.

**K2.6 Fragen zu allgemein.**
- `frage_nach_baubeginn`: § 19 Abs 3 Satz 1 nennt nur Förderungskredite und Zuschüsse, nicht Beihilfen und Bürgschaften. „Nein“ zur „Wohnbauförderung“ geht zu weit.
- `frage_nach_erwerb`: ebenso („die Förderung“); § 15 Abs 1 siehe K2.5.
- `frage_neuvermietung`: „Nein, § 46 MRG“ gilt nicht, wenn die Wohnung dem WGG unterliegt (§ 27 Abs 7).
- `frage_grundkosten_2015`: ohne WGG, ohne Baurecht, und nur solange die Wohnung als gefördert gilt und nicht neu vermietet wurde (sonst § 46 MRG).
Das Befundwort „Eigenheim … auch noch nach Baubeginn“ (`Ansuchen.lean`, Befunde) braucht „binnen sechs Monaten“.

**K2.7 § 19 Abs 5: drei Monate nur bei Arbeitnehmern.** `zeitraumZulaessig`. „in Fällen nach Abs. 4 lit. a vom Einkommen der letzten drei Jahre oder der letzten drei Monate“; für lit b nur „die letzten drei veranlagten Kalenderjahre“. Die Funktion hat keine Eingabe lit a/b und erlaubt `.letzteDreiMonate` immer. Vorschlag: Eingabe ergänzen.

**K2.8 § 20 Abs 3 und 7.** `widerrufMoeglich` gibt nach der Zuzählung `some false`; Abs 7 gibt nur eine Befugnis für vorher und schweigt sonst (Name verspricht „Widerruf möglich?“; Auflagen und §§ 23, 24 bleiben). Vorschlag: `none` oder als `…NachAbs7` mit diesem Hinweis. `zusatzRueckzahlungHoechstens` setzt „Förderung für Wohnungen für Dienstnehmer“ und „Kündigung oder Fälligstellung“ nicht als Eingaben; sie liefert den Höchstbetrag für jede Wohnung.

**K2.9 Rechtsprechung zu § 28.** `Sanierungsmiete.lean`, Kopf: „zu § 28 keine eigene Abfrage mit Treffern“ liest sich als erfolglose Suche; laut Prüfblatt gab es zu §§ 20, 21, 28 keine eigene Abfrage. Vorschlag: „Zu § 28 nicht abgefragt.“

## K3: kleiner

**K3.1** `.altesRecht` („rechnet lit a bis c nicht“): lit d gilt nach § 45 Abs 1 und 9, wird aber auch nicht ausgegeben, und bei `.nichtGefoerdert`/`.wgg` vorher gar nicht erreicht. Im Docstring sagen.

**K3.2** `abwesenheitVermietung`: Der Docstring fragt „Kann das Land zustimmen?“, die Funktion gibt zurück, ob es zugestimmt hat (`some false` bei gerechtfertigter Abwesenheit ohne Zustimmung heißt nicht „kann nicht“).

**K3.3** `erhoehungHoechstens`: „unter Berücksichtigung der Mietzinsreserve“ als voller Abzug ist eine nicht genannte Lesart.

**K3.4** § 21 Abs 1: „Fälle des § 19 Abs. 3“ als „wo nachträglich angesucht werden darf“ (Frage) ist eine nicht genannte Lesart; `frage_tirwfgmiete_vorzeitiger_baubeginn` beweist diesen zweiten Teil der Antwort nicht (`fall19Abs3 = true` fehlt).

## K4: Text

**K4.1** `einkommen_mindestens_lohnzettel`: Docstring („kommt es auf den besonderen Fall nicht an“) und Aussage (jeder ausgegebene Betrag ist mindestens der Lohnzettel) sind verschieden.

**K4.2** Prüfblatt (nicht im Projekt): „§45 … altesGesetz -> .altesRecht“ stimmt nicht (K1.1). Stichprobe „ohne Wirkung“: § 43a trägt; § 1 ändert kein Ergebnis (Abs 4 „kein Rechtsanspruch“ steht neben § 21 Abs 3 nur als Hintergrund); § 5 ist **nicht** ohne Wirkung (Abs 1 lit b Ersterwerb, siehe K2.5).

## Ohne Befund

Zitate zu § 19 Abs 3 entsprechen dem Text; Abs 3 ist in `LTI40006192`, `LTI40033767`, `LTI40045114` bis auf „Förderungsdarlehen“ gleich. Stufen der Grundkostengrenze samt `LTI40006200` richtig. Reihenfolge WGG vor Neuvermietung richtig (Abs 7 schließt Abs 3 aus). §§ 20 Abs 8 und 9, 21 Abs 2 und 3, 27 Abs 3 Satz 1 und Abs 4 ohne Befund.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| K1.1 alte Förderungen | `Mietzins.hauptmietzins` prüft zuerst `abs3bis7Gelten` (§ 45 Abs 9); für andere frühere Gesetze nur `.altesRecht`. Beispiel ergänzt. |
| K1.2 Baurechtszins | Feld `Lage.baurechtszinsCent`, Zitat vervollständigt, Beispiel ergänzt. |
| K2.1, K2.2 | Eingaben `errichtungOderErwerb`, `sanierungGefoerdert`, `altesGesetz`. |
| K2.3, K2.6 | Fragen eingeschränkt (Kredit und Zuschüsse, § 2 Abs 8 lit a bis e, gemeinnützige Wohnungen, Baurecht, Neuvermietung). |
| K2.4, K4 Docstrings | berichtigt. |
| K2.5 | Konstruktor `erwerbSonstig` (`offen`), Lesart im Kopf; Dienstnehmerwohnungen dort genannt. |
| K2.7, K2.8 | Eingaben ergänzt; Schweigen des Textes ergibt `none`. |
| K2.9, Prüfblatt | berichtigt. |
| K3 | `.altesRecht` nennt lit d; Docstring zu Abs 5; Lesarten zu § 28 Abs 4 und § 21 Abs 1 genannt; Frage zum Baubeginn beweist beide Teile. |
