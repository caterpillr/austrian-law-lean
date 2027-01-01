# Review: PflSchG 2018 (§ 7 Abs 3 Z 2, § 14 Abs 1) und Rebenverkehrsverordnung (§ 6, § 7 Abs 3)

Geprüft nur gegen die Texte (Stand 1. 1. 2027); kein RIS, kein Netz, kein Build. Keine Rechtsauskunft.

## Funde (Klasse 1 falsches Ergebnis/Aussage, 2 falsche Prosa/Grenze, 3 Formulierung/Name, 4 kosmetisch)

1. **Kl. 1** `Fragen/Saatgut.lean:40-42` (`frage_geldstrafe_wiederholung`). Gesetz: „im Wiederholungsfalle bis zu 60 000 €“. Die Frage setzt den Wiederholungsfall voraus („ist ... ein Wiederholungsfall. Darf die Behörde dann mehr als 30 000 Euro verhängen?“), Antwort „Offen“; richtig: Ja, bis 60 000. Zudem „dieselbe Tat“ (1. 3. 2020), Satz rechnet 1. 6. 2026. Einzeiler: „Ja“, Offen nur als Zusatz.
2. **Kl. 1** `PflSchG/Aufzeichnungen.lean` (Kopf, `aufbewahrungStehtNichtEntgegen`) und `Fragen/Saatgut.lean:47-49`. Gesetz (§ 7 Abs 1, 3): „Die registrierten Unternehmer sind weiters verpflichtet“. Modell und Frage („ein Betrieb ... Ist das erlaubt? Nein“) nennen die Registrierung nirgends. Einzeiler: „registrierter Unternehmer“ nennen.
3. **Kl. 1** `PflSchG/Aufzeichnungen.lean:17-18, 75-76, 93-96`. Gesetz: „mindestens ein Jahr lang“, ohne Beginn und Zählweise. Das Modell gibt für Weggeben am Jahrestag (1. 3. 2021 bei Beginn 1. 3. 2020) sicher `.ja` und legt das im Beispiel fest. Zählt der Beginntag nicht mit (Zählweise wie §§ 902 f ABGB, hier nicht nachgelesen), läuft das Jahr bis Ende 1. 3. 2021: offen. Ebenso 29. 2. 2020 / Weggeben 28. 2. 2021 (`.ja`). Einzeiler: am Jahrestag `.offen`.
4. **Kl. 1** `Fragen/Saatgut.lean:17-20`. § 6 Abs 5: „Reisekosten, die im Zusammenhang mit Untersuchungen anfallen, sind ... zu ersetzen“. „Dürfen dafür mehr als 40 Euro verlangt werden? Nein“ ist falsch, sobald Reisekosten anfallen. Einzeiler: nach der Gebühr ohne Reisekosten fragen.
5. **Kl. 2** `site/beitraege/befunde/APneu.md:113` (Prosa zu diesen Modulen). Gesetz: „Geldstrafe bis zu 30 000 €“. Text: „Die Geldstrafe ... ist 30 000 Euro, im Wiederholungsfall 60 000 Euro“, ein Höchstbetrag als fester Betrag (für Leser Kl. 1). Einzeiler: „höchstens“.
6. **Kl. 2** `PflSchG/Aufzeichnungen.lean:33-34` (Befund 1). „Eine Aufbewahrung bis zum Tag vor dem Jahrestag verletzt die Pflicht (`.nein`)“: Nach Zeile 75-76 ist `ende` der erste Tag ohne Aufbewahrung; Aufbewahrung bis einschließlich Vortag ist `ende` = Jahrestag und ergibt `.ja`. Einzeiler: „Wer vor dem Jahrestag weggibt“.
7. **Kl. 2** `Fragen/Saatgut.lean:47-49`. Satzbau Z 2: „... zu führen und sachdienliche Unterlagen mindestens ein Jahr lang aufzubewahren“. Die Jahresfrist steht bei den „Unterlagen“; die Frage überträgt sie ohne Hinweis auf die „Aufzeichnungen“. Einzeiler: Lesart nennen oder nach Unterlagen fragen.
8. **Kl. 2** `PflSchG/Aufzeichnungen.lean:78-80` (`aufbewahrungAm`). Docstring: „`none` davor und bei ungültigem Datum“. Geprüft wird nur `stichtag`; ungültiges `beginn`/`ende` (31. 2.) liefert `some`. Einzeiler: alle drei prüfen oder Docstring einschränken.
9. **Kl. 2** `PflSchG/Strafen.lean:38-39`. „Jeder Betrag ist nur dann die Grenze, wenn der Wiederholungsfall feststeht (`ja`); bei `nein` gilt der niedrigere“: widerspricht sich; 30 000 gilt gerade bei `nein`. Einzeiler: „wenn feststeht, ob ein Wiederholungsfall vorliegt“.
10. **Kl. 2** `PflSchG/Strafen.lean:44, 55-56`. Z 2: „mit Ausnahme der Grundsatzbestimmungen“; Z 1 erfasst EU-Verordnungen samt Durchführungsvorschriften zu Einfuhr, Ausfuhr „oder das Verbringen im Binnenmarkt“. Z. 56 lässt die Ausnahme und die Verordnungen weg, Z. 55 das Verbringen, Z. 44 die EU-Vorschriften; „§§ 3 bis 13“ ohne die Ausnahme. Einzeiler: ergänzen.
11. **Kl. 2** `RebenVV/Gebuehren.lean:26-27`, `Fragen/Saatgut.lean:26-27`. § 6 Abs 1: „Für Untersuchungen ist eine Grundgebühr von 64 Punkten ...“ (allgemein). „regelt die Verordnung nicht“ ist zu stark: Nach dem Wortlaut liegt Abs 1 nahe; Gegenlesart wäre Abs 6 („sonstige Untersuchungen“). `none` ist als Lesart vertretbar. Einzeiler: beide Lesarten nennen.
12. **Kl. 2** `RebenVV/Gebuehren.lean:111-118`. § 6 Abs 7 rundet „die Endsumme“ bei der Verrechnung. `gebuehrCent` rundet je Untersuchung; dass diese allein die Endsumme ist, steht nirgends als Annahme. Einzeiler: Annahme nennen.
13. **Kl. 3** `RebenVV/Gebuehren.lean:47, 66` und damit `site/module.md:4964`. Die Namen `halbeStunden_grenze`, `beispiel_zwei_stunden_grund`, `rundung_grenze`, `halbe_stunde_grenze` gibt es in diesem Modul nicht (nur anonyme `example`; `rundung_grenze` heißt ein Satz anderer Module). Einzeiler: vorhandene Sätze nennen.
14. **Kl. 4** `PflSchG/Strafen.lean:13`: „Satzteil nach dem Schlussteil“; zitiert ist der Schlussteil selbst.
15. **Kl. 4** `RebenVV/Gebuehren.lean:148-149`: „Ein Punkt weniger bei 30 Minuten wäre ein falscher Betrag“ passt nicht zum Beispiel über halbe Stunden.

## Geprüft und richtig

- Beträge 30 000 / 60 000 Euro in Cent; Inkrafttreten 14. 12. 2019 (§ 19 Abs 1), Grenze 13./14. 12.; ungültiges Tatdatum `none`.
- Punkte 64, 16, 8, 16; 0,98 Euro; Pauschale nur bei Abs 2, auf Verlangen und außerhalb der Dienstzeit; Vorführung als Bedingung.
- Rundung (Rest 0 bis 4 ab, 5 bis 9 auf); 62,70 / 39,20 / 54,90 Euro nachgerechnet; 1. 1. 2002 (§ 7 Abs 3); § 7 Abs 1 und 2 richtig wiedergegeben.
- Wortlautzitate zu § 14, § 7 Abs 3 Z 2 und § 6 Abs 1 bis 4, 7 stimmen. Nicht geprüft: NOR-Nummern, Aussagen zur Rechtsprechungssuche, Beweise im Kernel.

## Eigene Antworten aus Schritt 1, mit denen das Modell übereinstimmt

- (a) Tat 13. 12. 2019: nicht dieses Gesetz; ab 14. 12. 2019 und 1. 6. 2026: höchstens 30 000, wiederholt höchstens 60 000; Wiederholung unbekannt: offen.
- (b) Weg am 28. 2. 2021 (Beginn 1. 3. 2020) und am 27. 2. 2021 (Beginn 29. 2. 2020): Verstoß. Abweichung beim 1. 3. 2021: Fund 3.
- (c) 0/30/31/45 Minuten: 62,70 / 78,40 / 94,10 / 94,10 Euro (64/80/96/96 Punkte); Ausfuhr mit Vorführung: 7,80 / 23,50 / 39,20 / 39,20; außerhalb der Dienstzeit +16 Punkte. Abweichung ohne Vorführung: Fund 11.
- (d) Vor 2002 kein Betrag ableitbar, ab 1. 1. 2002 0,98 Euro je Punkt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Wiederholung, Datum) | Frage und Satz auf den 1. März 2020 gestellt: `frage_geldstrafe_wiederholung` |
| 2 (registrierte Unternehmer) | Frage nennt den registrierten Unternehmer; Modul `Aufzeichnungen.lean`, Abschnitt Lesarten (Geltungsbereich) |
| 3 (Jahrestag) | `aufbewahrungStehtNichtEntgegen` dreiwertig: vor dem Jahrestag `nein`, am Jahrestag `offen`, danach `ja`; Sätze und Beispiele angepasst |
| 4 (Reisekosten) | Frage ausdrücklich „ohne Reisekosten nach § 6 Abs 5“ |
| 5 (Befund APneu) | Befund auf „höchstens“ umgestellt (Datei `site/beitraege/befunde/APneu.md` und Übergabe) |
| 6 (Tag vor Jahrestag) | Kopf und Befunde an die dreiwertige Fassung angepasst |
| 7 (Unterlagen) | Frage übernimmt den Wortlaut „Unterlagen“ |
| 8 (ungültiges Datum) | Doc-Kommentar präzisiert: `none` bei ungültigem Stichtag; Beginn und Ende werden nicht auf Gültigkeit geprüft |
| 9 (Strafen, Befund) | Satz zu Grenze und Wiederholungsfall umformuliert |
| 10 (Ausnahmen) | Nicht modelliert: Z 1 und Z 2 als Tatbestände ohne Zahl benannt; Grundsatzbestimmung und Binnenmarkt in Z 1 nicht gesondert modelliert |
| 11 (Ausfuhr ohne Vorführung) | Lesart ausdrücklich genannt; die Formulierung „nicht geregelt“ ist zur Lesart abgeschwächt |
| 12 (Rundung je Untersuchung) | Lesart im Doc-Kommentar von `gebuehrCent` genannt |
| 13 (Modultabelle) | Namen auf vorhandene Sätze umgestellt |
| 14, 15 (Wortlaut) | Nicht geändert: die betroffenen Sätze sind im Ergebnis richtig; Stil nur in Prosa |
