# Review WGG Paket 1 (§§ 1–7, 9, 9a, 9b, 10), Commit 61b967d9

Alle Pfade unter `AustrianLawLean/WGG/`.

## Befunde

1. **Klasse 1**, § 9a Abs 1 mit Abs 4 (`p9a/abs4`, `p9a/abs1`), `EinflussOrgane.lean:314`: `wirkung9a` gibt für Angehörige eines Organmitglieds nach § 9 Abs 1 `.offen`. Abs 4 ordnet die Gleichstellung aber „In Anwendung der vorstehenden Absätze“ an, also auch für Abs 1; richtig ist `.unwirksam` (samt Anpassung von `wirkung9a_angehoerige`, Doc-Kommentar und der Wortlautfrage im Kopf).
2. **Klasse 1**, § 7 Abs 4 Satz 1 mit Abs 4a und 4b (`p7/abs4/satz1`), `Geschaeftskreis.lean:568`: `zustimmungNoetig4 .nein .ja = .ja` auch für Dienstleistungen nach Abs 4a und Beteiligungen nach Abs 4b, für die `dienstleistungOhneZustimmung4a` und `zustimmungsfrei4b` „keine Zustimmung“ (`.ja`) sagen (mit `#eval` nachgerechnet). Richtig wären beide Ausnahmen als Eingaben: feststehend ausgenommen ergibt `.nein`, offene Ausnahme `.offen`.
3. **Klasse 1**, § 10 Abs 2 mit RS0083255 (`p10/abs2`), `Gewinnverteilung.lean:44` und `:181`: Die Spannung sagt „bei Veräußerung an Dritte kein Höchstbetrag“. Nach der heutigen Fassung braucht der Erwerb von GmbH-Anteilen und Aktien aber die Zustimmung der Landesregierung (§ 10a Abs 1 lit a), die zu untersagen ist, wenn der Kaufpreis die eingezahlten Einlagen übersteigt (§ 10a Abs 2 lit a; Ausnahme Abs 3 beachten). Richtig: Der Rechtssatz (1987) sagt nur, dass § 10 Abs 2 nicht gilt; Spannung und Doc-Kommentar müssen § 10a nennen, und `none` darf nur „§ 10 Abs 2 sagt nichts“ heißen.
4. **Klasse 1**, § 3 (`p3/t1`), `AnerkennungAufbau.lean:322`: `eignung3 .nein .ja .ja = .nein` macht die mit „insbesondere“ eingeleiteten Umstände zu notwendigen Voraussetzungen. Der Text verlangt ein Gesamturteil („nach ihrem Aufbau … als geeignet erscheinen“); richtig wäre, das Gesamturteil entscheiden zu lassen oder bei einem fehlenden Einzelmerkmal `.offen` zu geben (Lesart als Eingabe).
5. **Klasse 1**, § 7 Abs 6a (`p7/abs6a/satz1`), `Bautaetigkeit.lean:166` (Kopf Zeile 31): Der Kopf nennt die Frage, ob nur einer der beiden Werte erhöht werden darf, „offen gelassen“, der Code gibt aber `.ja` (`erhoehungZulaessig6a 110 2`, `20 3`). Richtig wäre `.offen`, wenn nur ein Wert erhöht ist.
6. **Klasse 1**, § 2 Z 1 (`p2/z1`), `AnerkennungAufbau.lean:215`: `errichtungOrdnungsgemaess1` gibt `true` („rechtmäßig vorgenommen“) für Tätigkeiten, zu deren Befugnis die Ziffer schweigt. Richtig wäre nur die Aussage „von § 2 Z 1 keine Befugnis verlangt“ (`errichtungVonBefugtenNoetig` reicht) oder `.offen`.
7. **Klasse 2**, § 9a Abs 2 mit Abs 3 (`p9a/abs2/s1`, `p9a/abs3/satz1`), `EinflussOrgane.lean:303`: `wirkung9a` kennt die Ermächtigung nach Abs 3 nicht; ein von `gedecktDurchErmaechtigung` gedecktes Geschäft ohne Einzelzustimmung ist `.unwirksam`. Richtig wäre die Deckung als Eingabe (oder ein Satz und Doc-Hinweis, dass sie je Bauvereinigung als Zustimmung zählt).
8. **Klasse 2**, § 7 Abs 5 Satz 2 (`p7/abs5/satz2`), `Bautaetigkeit.lean:85`: `festlegbar5 12 true = .ja` ohne Antrag und ohne die Voraussetzungen des Satz 1, die `verlaengerbar5` für die Verlängerung verlangt. Richtig wären beide als Eingaben.
9. **Klasse 2**, § 10 Abs 1 mit Abs 4 (`p10/abs4`), `Gewinnverteilung.lean:131` und `:143`: Abs 4 gilt für „Abs. 1 bis 3“, `verteilbarerGewinn` und `ausschuettungZulaessig1` ziehen die Kapitalberichtigung aber nicht ab (die Höchstbeträge nach Abs 2 und 3 schon). Richtig wäre dieselbe Schnittstelle mit `eingezahlt10`.
10. **Klasse 2**, § 2 Z 2 und § 7 Abs 3 Z 4b (`p2/z2`, `p7/abs3/z4b`), `AnerkennungAufbau.lean:258`, `Geschaeftskreis.lean:436`: „ausreichende Anschlußmöglichkeiten“ und „Sanierung größeren Umfanges“ sind Wertungen, stehen aber als `Bool` (die Sanierung ist an anderen Stellen des Pakets eine `Wertung`). Richtig wäre `Wertung`.
11. **Klasse 2**, § 7 Abs 1 Satz 2 (`p7/abs1/satz2`), `Geschaeftskreis.lean:168`: `errichtungNachAbs1` prüft nur „im eigenen Namen“, „auf eigene Rechnung“ fehlt. Richtig wäre es als zweite Eingabe.
12. **Klasse 3**, § 7 Abs 5 Satz 3 (`p7/abs5/satz3`), `Bautaetigkeit.lean:104` und `:35`: Name `unterbrechung_hoechstens_sechs_jahre` und Befund „zweimal höchstens drei Jahre“ behaupten eine Gesamtgrenze; bewiesen ist nur a + b ≤ 72 für eine Festlegung und eine Verlängerung, und ob nochmals verlängert werden darf, sagt der Text nicht ausdrücklich. Richtig wäre ein engerer Name und Befund mit der Wortlautfrage.
13. **Klasse 3**, § 10 Abs 4 (`p10/abs4`), `Gewinnverteilung.lean:198`: `aufloesung_ohne_berichtigung` (≤ e + g) gilt inhaltlich auch, wenn die Berichtigung gar nicht abgezogen wird; nur das Zahlenbeispiel fängt das. Richtig wäre die Gleichung mit (e − k) + g oder ein ehrlicher Doc-Kommentar.
14. **Klasse 4**, § 7 Abs 3 (`p7/abs3/satz2`), `Geschaeftskreis.lean:456`: Der Doc-Kommentar sagt „`nein`: keine Ziffer (dann Abs 4)“, bei Z 6 mit Geschäft nach Abs 1a Z 2 ist es aber ein Hauptgeschäft und kein Fall des Abs 4. Richtig wäre der Vorbehalt „sofern nicht Abs 1 bis 2“.
15. **Klasse 4**, Satznamen (AGENTS.md: projektweit eindeutig): `verwaltung_beispiele`, `nebengeschaeft_beispiele`, `feststellung_beispiele`, `uebermittlung_beispiele`, `erhoehung_grenzen`, `stiftung_beispiele`, `vorteil_beispiele`, `ausscheiden_beispiele`, `aufloesung_beispiele` kommen anderswo im Projekt auch vor. Richtig wären eindeutige Namen.
16. **Klasse 4**, § 2 Z 1, `AnerkennungAufbau.lean:67`: „Die Hälfte der Wohnungen muss genau erreicht sein“ ist missverständlich. Richtig: „mindestens die Hälfte“.

## Werkzeuge

* **stellen** (`--streng`): 47/47 Absätze, 106/106 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Die vier `@nicht-modelliert` tragen (`p7/abs3/satz1` knapp: Pflicht ohne Maß).
* **hinweise**: 0 Fehler, 0 Hinweise, 6 Rechtssatz-Zitate geprüft.
* **mutiere**: nicht selbst gelaufen; Bericht und `~/scratch/mut/wgg1/mut.txt` gelesen (erster Lauf), `mutiere2.json` nur angelesen. Laut Bericht: 528 Mutanten, 508 gültig, 494 getötet, 14 überlebt, 20 ungültig. Die 14 sind als gleichwertig begründet (Argumenttausch bei `Wertung.und`, Lesartpaare mit Einschluss); das trägt. Fünf Sätze ohne brechenden Mutanten und drei nicht erreichte Definitionen sind im Bericht behandelt (Handmutanten nicht nachgeprüft).

## Satz für Satz

| § | Ergebnis |
|---|---|
| 1 | in Ordnung |
| 2 | Befunde 6, 10, 16 |
| 3 | Befund 4 |
| 4 | in Ordnung |
| 5 | in Ordnung |
| 6 | in Ordnung |
| 7 Abs 1 bis 4e | Befunde 2, 10, 11, 14 |
| 7 Abs 5 bis 7 | Befunde 5, 8, 12 |
| 9 | in Ordnung |
| 9a | Befunde 1, 7 |
| 9b | in Ordnung |
| 10 | Befunde 3, 9, 13 |

## Eigene Mutanten

* `hoechstbetragAufloesung` := `einlagenCent + gewinnanteilCent` (`Gewinnverteilung.lean:195`): `aufloesung_beispiele` bricht; `aufloesung_ohne_berichtigung` bricht nur technisch (`unfold eingezahlt10`), die Aussage bliebe wahr (Befund 13).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Zusatzfragen

1. **§ 6:** 218 € und volle Einzahlung, 60 Genossenschafter, je 3 Mio. € für GmbH und AG mit voller Einzahlung, Namensaktien und Ausschluss der Umwandlung nur bei AG: stimmt. Die Stimmrechtsausnahme greift erst bei mehr als der Hälfte (mehrere Gebietskörperschaften zusammen) und erlaubt dann nur, dass der Satz nichts verbietet: stimmt. **§ 3:** „insbesondere“ trägt die Notwendigkeit nicht (Befund 4).
2. **§ 7 Abs 3 Z 2** (Drittel „nicht übersteigt“, Ausnahme mit zwei Lesarten), **Z 4a**, **Abs 4** („darf nur … wenn“ ergibt nie ein Ja), **Abs 4b** (alle fünf, mehr als die Hälfte; zwei Lesarten zum Inland) und **Abs 4a** selbst: stimmen. **Abs 4d:** Die Übernahme der öffentlichen Finanzierung in Satz 2 ist als Annahme ausgewiesen; ohne öffentlichen Bezug gibt das Modell `.offen`, nicht `.nein`, das ist vertretbar. Der Katalog des Abs 3 ergibt kein Verbot, aber `zustimmungNoetig4` verlangt Zustimmung, wo Abs 4a/4b sie ausschließen (Befund 2).
3. **Abs 5 bis 6a:** „höchstens drei Jahre“ und „weitere drei“ richtig begrenzt; zweite Verlängerung nicht als offen ausgewiesen (Befund 12). Reservekapital (20 vH, Bezugsgröße als Eingabe, zwei Geschäftsjahre, Nichteinrechnung unterbrochener Jahre) in Ordnung; Höchstwerte 110 vH und fünf Jahre richtig, Einzelerhöhung siehe Befund 5.
4. **§ 9/9a/9b:** Viertelgrenze als „mehr als“, „insbesondere“ ohne Umkehrschluss, Personenkreise in Abs 1 und 2, einstimmige Zustimmung, alle beteiligten Bauvereinigungen, Grade und Verschwägerte, Neueintritt und die Ausnahmen des § 9b (Satz 1 für §§ 9 und 9a, Satz 2 für den Kreis): in Ordnung bis auf Befunde 1 und 7. `wirkung9a2a` hat keinen Schalter für § 9b; der Aufrufer muss ihn selbst beachten (unter `tochterNach7Abs4oder4b` kaum praktisch).
5. **§ 10:** Bemessungsgrundlage, Zinssatz des Geschäftsjahres über `eigenzinsHoechstBp`, Deckel durch den Überschuss, Abs 3, Abs 6 (Zuführung nur soweit gedeckt, Auflösung bis zum Stand als Annahme) in Ordnung; Abs 4 siehe Befunde 9 und 13. RS0083255 ist wörtlich belegt, gegen die heutige Fassung aber unvollständig eingeordnet (Befund 3).
6. **Hash § 2:** Nachgerechnet: `621e9d1e…` ist der Hash von NOR40216867 und von „Art. 1 § 2“ der Gesamtfassung (Stand im Zwischenspeicher: 13. 12. 2026); „Art. 10 § 2“ hat `ba26f57a…`. Stimmt.
7. **Häufigste Fehler:** `true` bei Schweigen (Befund 6), zwei Funktionen mit verschiedener Antwort (Befunde 2, 7, 9), Wertung als `Bool` (Befund 10). Gegen die vorhandenen WGG-Module (nur per Suche nach den Berührungspunkten und `eigenzinsHoechstBp` angesehen) kein Widerspruch gefunden.

## Nicht geprüft

* Gate, Axiome, Seitenbau, `zitate`, `src`.
* `tools/mutiere.py` nicht neu gerechnet, die Handmutanten des Agenten nicht nachgeprüft.
* Rechtsprechung nur RS0083255 im Volltext; die nicht übernommenen Rechtssätze nicht. Materialien nicht gelesen. Seit wann § 10a in dieser Form gilt, nicht geprüft.
* Vorhandene WGG-Module nicht inhaltlich gelesen.

Keine Rechtsauskunft. Siehe README.

## Behebung

Alle 16 Befunde wurden am Normtext geprüft (`tools/saetze.py`) und übernommen.

1. § 9a Abs 1 mit Abs 4: Lesart als Eingabe (`wirkung9a`, `angehoerigeWieOrganmitglied`, Voreinstellung offen); beide Argumente im Kopf; Angehörige mit eigener Kapitaleinlage sind als Eingabe erfasst (`angehoeriger_lesart_ja`, `wirkung9a_angehoerige`).
2. § 7 Abs 4: `zustimmungNoetig4` hat den Gegenstand als Eingabe (`Gegenstand4`, `ausnahme4`); `zustimmungNoetig4_folgt_abs4a_4b`.
3. § 10 Abs 2: Spannung und Doc-Kommentar nennen § 10a Abs 1 lit a, Abs 2 lit a, Abs 3; `none` heißt nur, dass § 10 Abs 2 nichts sagt.
4. § 3: `eignung3` folgt allein dem Gesamturteil; die genannten Umstände sind keine Voraussetzungen (Parameter ohne Wirkung, ausgewiesen: `eignung3_gesamturteil_entscheidet`).
5. § 7 Abs 6a: Nur ein erhöhter Wert ergibt offen.
6. § 2 Z 1: `errichtungOrdnungsgemaess1` gestrichen; `errichtungVonBefugtenNoetig` sagt nur, ob die Ziffer eine Befugnis verlangt.
7. § 9a Abs 3: `wirkung9a` nimmt je Bauvereinigung `Zustimmung9a` (Einzelzustimmung oder `gedecktDurchErmaechtigung`).
8. § 7 Abs 5 Satz 2: `festlegbar5` verlangt Antrag und Voraussetzungen.
9. § 10 Abs 1 mit Abs 4: `verteilbarerGewinn` und `ausschuettungZulaessig1` ziehen die Kapitalberichtigung ab.
10. § 2 Z 2, § 7 Abs 3 Z 4b: Anschlussmöglichkeiten und Sanierung sind `Wertung`.
11. § 7 Abs 1 Satz 2: `errichtungNachAbs1` hat Name und Rechnung.
12. § 7 Abs 5 Satz 3: Satz heißt `festlegung_und_verlaengerung_zusammen_hoechstens_72_monate`; weitere Verlängerung als Wortlautfrage.
13. § 10 Abs 4: `aufloesung_ohne_berichtigung` ist die Gleichung mit (e − k) + g, als ausgewiesen gekennzeichnet.
14. § 7 Abs 3: Doc-Kommentar mit Vorbehalt „sofern nicht Abs 1 bis 2“.
15. Satznamen: neun doppelte umbenannt (`…3_`, `…4c_`, `…6a_`, `…7_`, `…10_`, `…3a_`, `stiftungsEinfluss_beispiele`).
16. § 2 Z 1: „mindestens die Hälfte“.
