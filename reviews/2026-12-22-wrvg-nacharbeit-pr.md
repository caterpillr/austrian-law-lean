Inoffiziell, keine Rechtsauskunft.

# Semantische Prüfung: Wiener Veranstaltungsgesetz 2020 (WrVG, Fragen, Fall)

Geprüft gegen die konsolidierte Fassung vom 20. 12. 2026 und die gespeicherten VwGH-Entscheidungen, offline und ohne Build.
Klassen nach `.agents/skills/semantische-pruefung/SKILL.md`: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch,
3 überzogene Behauptung oder fehlender Teil, 4 kleinere Unschärfe.

## Klasse 1

**1.1 Ende nach 6 Uhr des Folgetags gilt als rechtzeitig.** `AustrianLawLean/WrVG/Betrieb.lean` (Zeilen 210 bis 226),
`minutenSeitSechs`, `Ende.eingehalten`. § 24 Abs 1 verlangt das Ende im Freien um 22 Uhr und in Räumen um 2 Uhr. Die Funktion
bekommt nur eine Uhrzeit und zählt ab 6 Uhr, nach 6:00 Uhr beginnt die Zählung also wieder bei null. Gegenbeispiel: Ein Fest im
Freien beginnt am Samstag um 8 Uhr und endet am Sonntag um 6:01 oder 7:00 Uhr; das Ergebnis ist `some true`. Die Lesart im Kopf
nennt die Voraussetzung nicht, unter der das stimmt (Ende vor 6 Uhr des Folgetags). Vorschlag: die Voraussetzung im Kopf und am
Docstring von `Ende.eingehalten` ausdrücklich nennen, oder den Tag des Endes (bzw. den Beginn) als Eingabe nehmen und einen
Grenzfall ergänzen.

## Klasse 2

**2.1 § 47 Abs 2 und 3 auf das falsche Verfahren bezogen.** `WrVG/Verfahren.lean`, Kopf „Altbestand“ (Zeilen 68 bis 72),
`durchfuehrungW`. Der Kopf sagt, früher geeignete Stätten seien bei `eignungRechtskraeftig` mitzuzählen. Diesen Parameter liest nur
der Zweig `.voll` (§ 16). Die Stätten gelten aber als generelle Eignungsfeststellung (Abs 2) oder als geeignet (Abs 3); dann ist
im Rahmen dieser Eignung § 17 Abs 1 anzuwenden, und die Veranstaltung braucht die Kenntnisnahme. Der Zweig `.vereinfacht` liest
`eignungRechtskraeftig` nicht. Vorschlag: schreiben, dass Altstätten das Verfahren bestimmen (vereinfacht, soweit Rahmen und
Umfang reichen) und in `durchfuehrungW .voll` nicht als neue Feststellung zählen.

**2.2 Rechtssätze „alle gelesen“ und „nicht gelesen“.** `WrVG/Anmeldung.lean`, Abschnitt `## Rechtsprechung` (Zeilen 60 und 73).
Oben steht „6 Rechtssätze, alle gelesen“, unten „die Rechtssätze zu dieser Entscheidung sind nicht gelesen“ (Ra 2023/02/0015). Die
gespeicherte Trefferliste führt zu dieser Entscheidung drei Rechtssätze, deren Texte nicht gespeichert sind. Dieselbe Formel „alle
gelesen“ steht in `WrVG/Verfahren.lean` (Aussage „keiner betrifft die Fristen“), `Betrieb.lean`, `Spielapparate.lean` und
`Zuverlaessigkeit.lean` („keiner betrifft §§ 6, 7 oder 9“). Vorschlag: die drei Rechtssätze lesen, oder überall angeben, welche
gelesen sind, und die Negativaussagen darauf beschränken.

**2.3 Rechtssatz zur früheren Fassung als Auslegung des geltenden Abs 2 dargestellt.** `WrVG/Spielapparate.lean`,
`## Rechtsprechung` (Zeilen 42 bis 46). Der Kopf sagt, der Rechtssatz zu § 15 Abs 1 nenne Grenzen, „die im Gesetz in Abs 2
stehen“. In der Stammfassung LGBl. Nr. 53/2020, zu der entschieden wurde, standen sie in Abs 1 selbst (Wiedergabe in
Ra 2023/02/0015, Rz 9). In Abs 2 stehen sie erst in der geltenden Fassung, die auch anders formuliert ist. Vorschlag: den
Rechtssatz als zur Stammfassung ergangen kennzeichnen und sagen, dass das Modell ihn auf den geltenden Abs 2 überträgt.

**2.4 Falsche Strafdrohung für Grenzverstöße.** `WrVG/Spielapparate.lean`, `## Nicht modelliert` (Zeile 80). Als Strafe wird nur
§ 43 Abs 3 Z 4 genannt (4 000 Euro). Der Betrieb eines Apparats, der § 15 Abs 1 und 2 nicht entspricht, ist nach § 42 Z 4 eine
verbotene Veranstaltung; § 43 Abs 1 Z 8 droht dafür bis 12 000 Euro an, Abs 8 mindestens 1 200 Euro. Das betrifft genau die
Grenzen, die `grenzenEingehalten` prüft (auch den Fall in `frage_spielautomat_tickets`). Vorschlag: § 42 Z 4 mit § 43 Abs 1 Z 8
und Abs 8 nennen (`hoechststrafe .verboteneVeranstaltung`), Abs 3 Z 4 für die übrigen Zuwiderhandlungen gegen § 15.

## Klasse 3

**3.1 Reichweite des § 47 Abs 3 für § 21.** `WrVG/Verfahren.lean`, `wiederkehrendePruefung` und Kopf „Altbestand“. § 21 Abs 1
spricht von „auf Dauer bewilligten“ Stätten. § 47 Abs 3 wendet § 21 auch auf Stätten an, die früher keine Eignungsfeststellung
brauchten und nur „als geeignet“ gelten. Wer für eine solche Stätte mit 600 Plätzen `aufDauerBewilligt := false` eingibt, bekommt
`false`. Vorschlag: am Parameter und im Kopf sagen, dass Stätten nach § 47 Abs 3 mitzuzählen sind.

**3.2 „Zählen als geeignet“ zu weit.** `WrVG/Anmeldung.lean`, Kopf „Altbestand“ (Zeilen 93 bis 97). Abs 2 betrifft nur auf Dauer
errichtete Stätten, nicht alle früheren Eignungsfeststellungen. Ob eine Stätte, die nach Abs 3 nur „als geeignet“ gilt, „bereits
dafür als geeignet festgestellt“ ist (§ 5 Z 1, § 23 Abs 8, also für Musik im Freien), sagt der Text nicht. Das Mitzählen bei
`staetteGeeignetFestgestellt` lässt die Anzeigepflicht entfallen. Vorschlag: Abs 2 auf Dauerstätten beschränken und das
Mitzählen nach Abs 3 als offene Lesart bezeichnen.

**3.3 § 15 Abs 6 fehlt bei der Anmeldepflicht.** `WrVG/Anmeldung.lean`, `anmeldepflichtW`. Die Aufstellung von
Kinderunterhaltungsapparaten, ausschließlich mechanischen Apparaten und solchen für den sportlichen Wettbewerb „bedarf weder einer
Anmeldung noch einer Anzeige noch einer persönlichen Bewilligung“. Das Modul hat dafür keine Eingabe und führt die Ausnahme auch
nicht unter „Nicht modelliert“ (`Spielapparate.lean` tut es). Vorschlag: dort aufnehmen.

**3.4 Bedingung der Entscheidung Ra 2023/02/0015 ausgelassen.** `WrVG/Anmeldung.lean`, `## Rechtsprechung`, Docstring
`einfacherBau`. Auf das »kann … zu subsumieren sein« folgt in Rz 26: Dafür wären noch Feststellungen nötig, ob die
Kindereisenbahn wiederholt ohne Substanzverlust aufgestellt werden kann. Vorschlag: diesen Satz als Teil der Wertung nennen.

## Klasse 4

**4.1** `WrVG/Anmeldung.lean`, „Altbestand“: § 47 Abs 9 fehlt, obwohl er `inVolksbelustigungsort` (§ 4 Abs 2 Z 5, § 5 Z 4)
betrifft; `Betrieb.lean` und `Spielapparate.lean` nennen ihn.

**4.2** `Fragen/Veranstaltungen.lean`, `frage_gartenfest_22_uhr`: Die Antwort „Nein“ setzt voraus, dass keine abweichende Sperrzeit
festgelegt ist (§ 24 Abs 4 und 5) und keine Heurigenmusik nach Abs 3 Z 2 vorliegt (dort 23 Uhr). Als Annahme nennen; Abs 4 gilt
nicht nur auf Antrag (Z 1).

**4.3** `Fragen/Veranstaltungen.lean`, `frage_strafe_ohne_anmeldung`: § 43 Abs 11 Satz 2 fehlt (die Veranstalterin ist bei
Vorwissen oder mangelnder Sorgfalt daneben verantwortlich).

**4.4** `Faelle/Veranstaltung.lean`, „Was der Fall zeigt“ (Zeilen 28 und 29): Satz zerbrochen („(§ 6 Abs 3 Z 1); die § 9 Abs 1
spricht …“). „die“ streichen.

**4.5** Befunde, die nur eine Definition oder Tabelle wiedergeben: `Betrieb.lean` „Anmeldung“ und „Rauchen“;
`Spielapparate.lean` „Tickets“ (`tickets_nie` ist als ausgewiesen bezeichnet und steht jetzt auch in
`site/befunde.md` als Beleg); `Anmeldung.lean` „Familienfeier ist nie
anmeldepflichtig“. Als Wiedergabe kennzeichnen oder streichen. Bei „Drei sind in jeder Betriebsstätte zulässig“ sagt Abs 4 nur
„höchstens drei“; besser „die Zahl verstößt nicht gegen Abs 4“.

**4.6** `WrVG/Verfahren.lean`, `vorlaufZweiWochen`: kein Beispiel und kein Grenzsatz (14 gegen 13 Tage, § 36 Abs 4); § 36 fehlt in
der Zeile „Fassung“.

**4.7** `WrVG/Verfahren.lean`, `zusatzunterlagen`: § 32 Abs 2 sagt für dasselbe Konzept „insgesamt mehr als 2 000“. Das `offen`
bei mehr als 2 000 insgesamt sollte diese Stelle als Argument für `ja` nennen.

**4.8** „…“ um Wörter, die nicht Normtext sind (Hausstil ‚…‘): „Um 24 Uhr“ (`Betrieb.lean`; der Text sagt „24 Uhr“),
„übersteigt“ (`Zuverlaessigkeit.lean`), der RIS-Normname „VeranstaltungsG Wr …“ (`Anmeldung.lean`, `Zuverlaessigkeit.lean`),
„Grätzelverein“ (`Faelle/Veranstaltung.lean`).

## Ohne Fund

Zahlen und Grenzen der §§ 4, 6 Abs 3, 14, 15 Abs 2 und 5, 16, 17, 21, 23 Abs 8, 24 und 43; die wörtlichen Zitate in „…“ aus dem
Gesetz und die Zitate in »…« (maschinell verglichen, außer den Fällen in 4.8); die Wiedergabe des § 47 Abs 9 in `Betrieb.lean` und
`Spielapparate.lean`; die Strafrahmen und die Mindeststrafe.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | Voraussetzung ausgewiesen (`Ende.eingehalten`, Dateikopf `WrVG.Betrieb`, `frage_gartenfest_22_uhr`): Das Ende liegt vor 6 Uhr des Folgetags; spätere Enden beantwortet das Modell nicht. |
| 2.1 | Kopf `WrVG.Verfahren` geändert: vereinfachtes Verfahren statt neuer Feststellung. |
| 2.2 | Die Rechtssätze zu Ra 2023/02/0015 gelesen; der Kopf von `WrVG.Anmeldung` zitiert nun `…L04`. |
| 2.3 | Kopf `WrVG.Spielapparate`: erging zur Stammfassung; Übertragung auf Abs 2 als Lesart. |
| 2.4 | `WrVG.Spielapparate`, „Nicht modelliert“: § 42 Z 4, § 43 Abs 1 Z 8 und Abs 8 genannt. |
| 3.1 | Docstring `wiederkehrendePruefung` ergänzt. |
| 3.2 | Als offene Lesart ausgewiesen. |
| 3.3 | § 15 Abs 6 unter „Nicht modelliert“ in `WrVG.Anmeldung`. |
| 3.4 | Bedingung (Substanzverlust) im Kopf ergänzt. |
| 4.1 bis 4.4 | Behoben. |
| 4.5 | „Drei sind zulässig“ umformuliert. Die übrigen Befunde bleiben: Die genannten Sätze halten fest, was der Wortlaut bzw. der Rechtssatz anordnet. |
| 4.6 | Grenzbeispiel für `vorlaufZweiWochen` ergänzt. § 36 ist in der Fassungszeile nicht geführt, weil das Modell ihn nur an zwei Stellen nennt. |
| 4.7 | Nicht geändert: `zusatzunterlagen` bleibt bei `offen`; ein Schluss aus § 32 Abs 2 auf § 16 Abs 3 Z 8 wäre eine eigene Lesart. |
| 4.8 | Behoben. |
