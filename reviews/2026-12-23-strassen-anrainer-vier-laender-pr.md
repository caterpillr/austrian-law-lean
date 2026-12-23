# Semantische Prüfung: Bauabstände an Landesstraßen (NÖ, Vbg, Sbg, Bgld), 23. 12. 2026

Geprüft: vier Module `Bauabstand.lean` und `Fragen/StrassenRest.lean` gegen die gespeicherten RIS-Gesamttexte. Keine RIS- oder Webabfrage, kein Build.
Zahlen und Vergleichsrichtungen der Definitionen entsprechen dem Wortlaut, bis auf die offene Grenze in Fund 1. Die Antworten in Fragen stimmen im Modell (Einschränkung: Fund 1). Keine verdrehte Ungleichung (Klasse 1).

## Klasse 2: Widerspruch zu Rechtstext oder Rechnung

1. **Vbg, Grenze 6 m / 4 m, Gegenlesart fehlt** (`VbgStrG/Bauabstand.lean`, `pruefe`, `zone_grenze`, Befund 1; `Fragen/StrassenRest.lean`, `frage_vbg_mauer_fuenf_meter`).
   § 43 Abs 1 sagt „innerhalb einer Entfernung von 6 m“, Abs 3 aber: „Die Unterschreitung der im Abs. 1 angeführten Abstände bedarf der Zustimmung“. Bei genau 600 cm (400 cm) ist der Abstand nicht unterschritten. Das Modell verlangt dort fest die Zustimmung bzw. gibt `keinAnspruchAufZustimmung`; die Frage sagt „Bei 4 m oder weniger wäre die Zustimmung nötig“.
   Behebung: Genau auf der Grenze `.offen` liefern (beide Lesarten), oder mindestens die Gegenlesart aus Abs 3 im Befund und in der Antwort nennen.
2. **NÖ, Docstring verkehrt** (`NOeStrG/Bauabstand.lean` Z. 111, `pruefe`): „Steht die Pflicht fest, gewinnt sie über offene Gesichtspunkte.“ Die Pflicht steht erst fest, wenn alle fünf `nein` sind. Vor offenen Gesichtspunkten geht die festgestellte Beeinträchtigung (`ausnahmeNichtPflichtig`).
   Behebung: „Steht eine Beeinträchtigung fest, geht sie offenen Gesichtspunkten vor.“

## Klasse 3: Überzogene oder nicht mitbewiesene Behauptungen, Reichweite

3. **Vbg § 44 Abs 2 nur Landes- und Gemeindestraßen** (`einfriedungStacheldraht`, `elektrozaunAbstandEingehalten`, Befund „Einfriedungen“). Beide Funktionen haben keine Straßenart; für Genossenschafts- und öffentliche Privatstraßen (§ 2 Abs 3) käme `hoehenregelVerletzt` heraus, obwohl die Regel dort nicht gilt.
   Behebung: Straßenart als Eingabe mit `nichtErfasst`, oder die Beschränkung im Docstring und im Befund zur Höhenregel als Voraussetzung nennen.
4. **Vbg § 45 Abs 1, Angrenzen und Messpunkt fehlen** (`baumZustimmungNoetig`, Befund „Bäume“): Der Text gilt nur „Auf Grundstücken, die an öffentliche Straßen grenzen“ und misst „von der Straße (§ 43 Abs. 1)“. Der Befund sagt: „Ein Baum braucht die Zustimmung, wenn er in weniger als 3 m Entfernung steht.“
   Behebung: beides in Docstring und Befund aufnehmen (oder Angrenzen als Eingabe).
5. **Vbg § 43 Abs 3, Bedingungen verschwiegen** (`pruefe`, Befund „Zustimmung“): „erforderlichenfalls ist die Zustimmung an Bedingungen zu knüpfen“. Lassen sich Rückwirkungen durch Bedingungen vermeiden, ist `ja` nicht der Schluss auf `keinAnspruchAufZustimmung`. Auch „Die Zustimmung ist nicht zu erteilen“ (Z. 90, 100) sagt mehr als „kein Anspruch“.
   Behebung: Wertung als „auch mit Bedingungen nicht vermeidbare Rückwirkungen“ beschreiben; Docstrings auf „kein Anspruch auf Zustimmung“ ändern; `zustimmungZuErteilen` mit „gegebenenfalls unter Bedingungen“.
6. **NÖ, Beispielsatz** (`ergebnis_offen_beispiel`): Docstring „Solange alle Gesichtspunkte offen sind“, der fünfte ist aber `nein`.
   Behebung: `⟨offen, offen, offen, offen, offen⟩` oder „vier offen, einer nicht beeinträchtigt“.
7. **Sbg § 42** (`SbgStrG/Bauabstand.lean`, `gemeindestrasse_nichterfasst`, Feld `landesstrasse`): § 42 Abs 1 erstreckt §§ 25, 26 auf andere Straßen; die Feststellung durch Verordnung steht in Abs 2. Der Satz hat keine Eingabe „ohne Verordnung“, sein Docstring („ohne Verordnung nach § 42 Abs 1“) behauptet sie. Bei `false` kommt `nichtErfasst` auch für verordnete Straßen.
   Behebung: Feld beschreiben als „Landesstraße oder durch Verordnung nach § 42 Abs 2 gleichgestellt“ (mit Hinweis, dass dann die zuständige Straßenverwaltung zustimmt), Docstring auf Abs 2 berichtigen.

## Klasse 4: Kleinere Unschärfen

8. Vbg Z. 100: „Umkehrschluss aus Abs 3 Satz 1“ ist Satz 2; Z. 48 „Satz 3 und 4“: Abs 3 hat nur drei Sätze. Z. 149: „bei 1 cm“, das Beispiel hat 100 cm (1 m).
9. Vbg `frage_vbg_stacheldraht`: „nur über 2 m Höhe“ ergänzen um „über der Straße“; die Frage misst „über dem Bankett“.
10. Sbg Befunde: Der Ausgang `.offen` bei Baulinie und Ortsumfahrung innerhalb 12 m (Z. 110) steht in keinem Befund; er gehört dazu (Abs 1 und Abs 3 nebeneinander). Befund 1 „jede Bauführung“: außer üblichen Weidezäunen.
11. Sbg Weidezaun im Ort ohne Baulinie: Die Gegenlesart (der Verweis auf Satz 1 nimmt dessen Ausnahme in Satz 2 mit; sonst wäre der Zaun im Ort strenger behandelt als außerhalb) beim Befund `ortschaft_satz1` nennen.
12. Bgld Kopfzitat § 32 Abs 1: Der letzte Satz („Die einschlägigen straßenpolizeilichen Vorschriften bleiben unberührt.“) fehlt ohne Auslassungszeichen. Ergänzen.
13. NÖ § 27 Abs 3: Für am 1. 1. 2026 anhängige Verfahren gilt die alte Rechtslage; „wird hier nicht untersucht“ um „das Ergebnis gilt für sie nicht“ ergänzen.
14. NÖ § 4 Z 3: Eine öffentliche Straße „liegt jedenfalls“ schon mit der ersten Information über ein Straßenbauvorhaben vor. Bei der Eingabeannahme „bestehende Landesstraße“ (Befund 1) darauf hinweisen, dass offen ist, ob eine bloß geplante Straße darunter fällt.

## Zweite Prüfung: nur die Lean-Aussagen

Eine weitere unabhängige Prüfung las nur Definitionen, Sätze und Docstrings. Funde: Vbg `ja` der Rückwirkungen als Umkehrschluss ausgegeben;
Sbg § 42 und Weidezaun als `Bool` statt `Wertung`; Baulinie mit Ortsumfahrung nicht in den Befunden; NÖ Beispiel „alle offen“; Allaussagen in
Prosa, aber nur Beispiele bewiesen; Modultabellen nennen entfaltende Sätze; Satznamen im Projekt nicht eindeutig.

## Nachrechnung ohne Modell

Die acht Fragen wurden allein aus den Gesetzestexten beantwortet. Die Antworten stimmen mit den Modellantworten unter deren genannten Annahmen überein.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Grenze 6 m / 4 m) | Genau auf der Grenze `offen`; Befund, Satz und Frage nennen beide Stellen des Textes. |
| 2 | Docstring von `NOeStrG.Bauabstand.pruefe` berichtigt. |
| 3, 4 | Voraussetzungen (Landes- oder Gemeindestraße, angrenzendes Grundstück, Messpunkt) in Docstrings und Befund genannt. |
| 5 und Umkehrschluss | `keinAnspruchAufZustimmung` heißt `zustimmungNoetig` und sagt nicht, dass zu versagen ist; Bedingungen genannt. |
| 6 | Beispiel mit fünf offenen Gesichtspunkten. |
| 7 | Sbg: Eingabe `gilt25` (Landesstraße oder nach § 42 gleichgestellt), Satz `sbg_strasse_ohne_25`. |
| 8, 9 | Satzzählung und Stacheldraht-Antwort berichtigt. |
| 10, 11 | Baulinie mit Ortsumfahrung und Gegenlesart zum Weidezaun in den Befunden. |
| 12 | Kopfzitat Bgld § 32 Abs 1 vollständig. |
| 13, 14 | NÖ: Übergangsfälle und geplante Straßen als nicht entschieden genannt. |
| Weidezaun als `Bool` | Jetzt `Wertung`; offen bleibt offen. |
| Allaussagen nur als Beispiele | Äquivalenzen `noe_pflicht_ja_gdw`, `noe_pflicht_nein_gdw`, `bgld_pflicht_ja_gdw`, `bgld_pflicht_nein_gdw`; Sätze für jeden Abstand (`sbg_jenseits_12m`, `vbg_jenseits_zone`, `noe_ueber_oder_unter_jeder_abstand`). |
| Modultabellen, Satznamen | Modultabellen nennen die allgemeinen Sätze; Namen mit Länderkürzel. |

Nicht geändert: Die verbleibenden Beispiele mit festen Werten belegen Grenzen und Ausgänge und behaupten nicht mehr.

Nachtrag 23. 12. 2026: Die offenen Abfragen (Salzburg § 25, Burgenland § 32, NÖ § 13b, Vorarlberg § 43 und die Vorgängerbestimmung § 36 LStG
1969 samt 93/06/0230 und 95/06/0168) sind nachgeholt und in den Modulköpfen unter ‚Rechtsprechung‘ eingetragen.

Letzte Durchsicht 23. 12. 2026: Bei offenem Widerspruch (Salzburg) und offenen Rückwirkungen (Vorarlberg) gab das Modell nur `offen` aus, obwohl
feststeht, dass die Zustimmung erforderlich ist. Dafür gibt es jetzt die Sicht `zustimmungErforderlichW` mit `sbg_zustimmung_steht_fest` und
`vbg_zustimmung_steht_fest`; `pruefe` ist unverändert. Beispiele mit Zufahrten (eigene Regel in § 26 des Salzburger Gesetzes) sind durch Garage
und Schuppen ersetzt.
