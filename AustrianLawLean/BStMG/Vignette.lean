import AustrianLawLean.AVG.Fristen

/-!
# Mautpflicht und Vignette (§§ 2, 5, 6, 10, 11, 12, 13 BStMG 2002; § 9 Abs 5, § 32 Abs 1 und § 33 Abs 19)

Fassung: RIS, geltende Fassung am 5. Dezember 2026; die Abfrage mit Datum 1. Jänner 2027 liefert für
§§ 11, 12, 19 und 20 dieselben Dokumentnummern, es ändert sich also nichts. BStMG 2002
(Gesetzesnummer 20002090): § 2 (`NOR40033297`), § 5 (`NOR40180763`), § 6 (`NOR40256514`), § 9
(`NOR40272737`), § 10 (`NOR40256520`), § 11 (`NOR40272738`), § 12 (`NOR40282979`), § 13
(`NOR40272740`), § 32 (`NOR40256533`), § 33 (`NOR40282980`). Für AP 105 (Lesarten der Formel „ab dem 1. Dezember
2026“) am 7. Dezember 2026 zusätzlich abgefragt: Vignettenpreisverordnung 2025 (Gesetzesnummer 20012985) § 6
(`NOR40272309`) und die Vignettenpreisverordnung 2024 (Gesetzesnummer 20012731, außer Kraft seit Ablauf des
30. November 2025, Fassung vom 1. Juni 2025) § 6 (`NOR40266259`).

§ 12 und § 33 in der Fassung BGBl. I Nr. 117/2026 (Abs 6 und Abs 20, in Kraft seit 29. Dezember 2026) am 30. Dezember 2026
gelesen. Nach § 33 Abs 20 ist die Vignettenpreisverordnung 2025 damit außer Kraft getreten (mit Ausnahme ihres § 5); ihre
§§ 1 bis 4 und 6 sind unten in der früheren Fassung zitiert, ihre Preise gelten nach § 12 Abs 6 weiter.

Zitate:
* **§ 2 BStMG:** „Die Maut ist entweder für zurückgelegte Fahrstrecken (fahrleistungsabhängige Maut)
  oder für bestimmte Zeiträume (zeitabhängige Maut) zu entrichten.“
* **§ 6 Satz 1 BStMG:** „Die Benützung von Mautstrecken mit mehrspurigen Kraftfahrzeugen, deren
  technisch zulässige Gesamtmasse mehr als 3,5 Tonnen beträgt, unterliegt der fahrleistungsabhängigen
  Maut.“
* **§ 10 Abs 1 BStMG:** „Die Benützung von Mautstrecken mit einspurigen Kraftfahrzeugen und mit
  mehrspurigen Kraftfahrzeugen, deren technisch zulässige Gesamtmasse nicht mehr als 3,5 Tonnen
  beträgt, unterliegt der zeitabhängigen Maut.“
* **§ 10 Abs 3 Satz 3 BStMG:** „Kraftfahrzeuge mit drei Rädern gelten als einspurige Kraftfahrzeuge.“
* **§ 10 Abs 2 BStMG** (Auszug): „Von der Pflicht zur Entrichtung der zeitabhängigen Maut sind
  ausgenommen: 1. A 9 Pyhrn Autobahn in den Abschnitten zwischen der Anschlussstelle Spital/Pyhrn und
  der Anschlussstelle Ardning und zwischen der Anschlussstelle St. Michael und Anschlussstelle
  Übelbach, 2. A 10 Tauern Autobahn im Abschnitt zwischen der Anschlussstelle Flachau und der
  Anschlussstelle Rennweg, 3. A 11 Karawanken Autobahn im Abschnitt zwischen der Anschlussstelle St.
  Jakob im Rosental und der Staatsgrenze im Karawankentunnel, 4. A 13 Brenner Autobahn, 5. S 16
  Arlberg Schnellstraße im Abschnitt zwischen der Anschlussstelle St. Anton und der Anschlussstelle
  Langen.“
* **§ 32 Abs 1 Satz 1 BStMG** (Streckenmaut, Auszug): „Die Benützung der in § 10 Abs. 2 genannten
  Mautabschnitte mit einspurigen Kraftfahrzeugen und mit mehrspurigen Kraftfahrzeugen, deren technisch
  zulässige Gesamtmasse nicht mehr als 3,5 Tonnen beträgt, unterliegt der Bemautung nach den
  Bestimmungen des Arlberg Schnellstraßen-Finanzierungsgesetzes […] (Streckenmaut).“
* **§ 13 Abs 1a BStMG** (Auszug): „Von der Pflicht zur Entrichtung der zeitabhängigen Maut werden
  ausgenommen 1. die Mautstrecke A 1 Westautobahn zwischen der Staatsgrenze am Walserberg und der
  Anschlussstelle Salzburg Nord, 2. die Mautstrecke A 12 Inntalautobahn zwischen der Staatsgrenze bei
  Kufstein und der Anschlussstelle Kufstein-Süd, 3. die Mautstrecke A 14 Rheintal/Walgau Autobahn
  zwischen der Staatsgrenze bei Hörbranz und der Anschlussstelle Hohenems und 4. die Mautstrecke A 26
  Linzer Autobahn.“
* **§ 11 Abs 1 BStMG:** „Die Jahresvignette hat eine Gültigkeit von einem Kalenderjahr und berechtigt
  zur Benützung aller Mautstrecken auch im Dezember des Vorjahres und im Jänner des Folgejahres. Die
  Zweimonatsvignette berechtigt zur Benützung aller Mautstrecken im Zeitraum von zwei Monaten. Die
  Gültigkeit endet mit Ablauf jenes Tages, der durch sein Tagesdatum dem ersten Gültigkeitstag
  entspricht. Fehlt dieser Tag im zweiten Monat, so endet die Gültigkeit mit Ablauf des letzten Tages
  dieses Monats. Die Zehntagesvignette berechtigt zur Benützung aller Mautstrecken während zehn
  aufeinanderfolgender Kalendertage. Die Eintagesvignette hat eine Gültigkeit von einem Kalendertag.“
* **§ 11 Abs 2 BStMG:** „Die zeitabhängige Maut ist vor Benützung von Mautstrecken durch Ankleben einer
  Klebevignette am Fahrzeug oder durch Registrierung des Kennzeichens und des Zulassungsstaates eines
  Fahrzeuges im Mautsystem der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft zu
  entrichten (digitale Vignette). Abweichend davon erfolgt für Eintagesvignetten und für
  Zehntages-, Zweimonats- und Jahresvignetten, die ab dem 1. Dezember 2026 zur Benützung der
  Mautstrecken berechtigen, die Entrichtung der zeitabhängigen Maut vor Benützung der Mautstrecken
  ausschließlich durch Registrierung des Kennzeichens und des Zulassungsstaates eines Fahrzeuges im
  Mautsystem der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft.“
* **§ 12 Abs 2 BStMG:** „Der Preis der Jahresvignette samt Umsatzsteuer beträgt: 1. für einspurige
  Kraftfahrzeuge: 38,50 Euro, 2. für mehrspurige Kraftfahrzeuge: 96,40 Euro.“
* **§ 12 Abs 3 BStMG:** „Für mehrspurige Kraftfahrzeuge mit einer technisch zulässigen Gesamtmasse
  von nicht mehr als 3,5 Tonnen, beträgt der jeweils auf volle zehn Cent abgerundete Preis der
  Zweimonatsvignette 30 vH, der Preis der Zehntagesvignette 12 vH und der Preis der Eintagesvignette
  9 vH des Preises der Jahresvignette.“
* **§ 12 Abs 4 BStMG:** „Für einspurige Kraftfahrzeuge betragen die jeweils auf volle zehn Cent
  abgerundeten Vignettenpreise jeweils 40 vH der Vignettenpreise für mehrspurige Kraftfahrzeuge,
  deren technisch zulässige Gesamtmasse nicht mehr als 3,5 Tonnen beträgt.“
* **§ 12 Abs 5 BStMG** (Auszug): „Die Preise der Jahresvignette gelten für die Benutzung der
  Mautstrecken im Jahr 2024 und die Preise gemäß Abs. 3 und 4 ab dem 1. Dezember 2023. Der
  Bundesminister für Innovation, Mobilität und Infrastruktur hat im Einvernehmen mit dem
  Bundesminister für Finanzen jährlich, erstmals im Jahr 2024, auf Grundlage des von der Bundesanstalt
  Statistik Österreich verlautbarten Harmonisierten Verbraucherpreisindex oder des an seine Stelle
  tretenden Index die Preise der Jahres-, Zweimonats-, Zehntages- und Eintagesvignetten mit
  Verordnung anzupassen […]“
* **§ 12 Abs 5 letzter Satz BStMG:** „Die geänderten Preise gelten für Jahresvignetten, die in dem der Erlassung der
  Verordnung folgenden Jahr zur Benützung der Mautstrecken berechtigen, und für Zweimonats-, Zehntages- und
  Eintagesvignetten, die ab dem 1. Dezember des Jahres der Erlassung der Verordnung zur Benützung der Mautstrecken
  berechtigen.“
* **§ 12 Abs 6 BStMG** (`NOR40282979`): „Abweichend von Abs. 5 zweiter und letzter Satz gelten die in der
  Vignettenpreisverordnung 2025, BGBl. II Nr. 225/2025, festgelegten Preise auch für Vignetten, die bis einschließlich 31.
  Dezember 2026 erworben werden, und werden von Gesetzes wegen einmalig diese Preise für Vignetten, die ab 1. Jänner 2027
  erworben werden, um 2 vH erhöht, wobei die errechneten Beträge nach Maßgabe des Abs. 5 dritter bis fünfter Satz zu runden
  und von der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft in der Mautordnung zu verlautbaren sind.“
* **§ 33 Abs 20 BStMG** (`NOR40282980`): „§ 12 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2026 tritt mit Ablauf
  des Tages der Kundmachung des genannten Bundesgesetzes in Kraft. Gleichzeitig tritt die Vignettenpreisverordnung 2025,
  BGBl. II Nr. 225/2025, mit Ausnahme des § 5 außer Kraft.“
* **§ 33 Abs 19 Satz 1 BStMG** (Auszug): „§ 1 Abs. 2, […] § 11 Abs. 2, […] in der Fassung des Bundesgesetzes BGBl. I
  Nr. 83/2025 treten mit Ablauf des Tages der Kundmachung in Kraft.“ Eine Übergangsbestimmung zur Klebevignette
  enthält § 33 nicht; die RIS-Fassungsliste führt § 11 seit 13. Dezember 2025 in der geltenden Fassung.
* **Vignettenpreisverordnung 2025, BGBl. II Nr. 225/2025, §§ 1 bis 4** (`NOR40272304` bis `NOR40272307`; §§ 1 bis 4
  gelten nach § 6 Abs 2 für Vignetten, die ab dem 1. Dezember 2025 berechtigen; abgefragt
  `ris.py gesetz "Vignettenpreisverordnung" --text`, keine Verordnung für 2026 kundgemacht): Jahresvignette
  einspurig 42,70 Euro, mehrspurig 106,80 Euro; Zweimonatsvignette 12,80 und 32 Euro; Zehntagesvignette 5,10
  und 12,80 Euro; Eintagesvignette 3,80 und 9,60 Euro.
* **§ 6 Abs 2 und 3 Vignettenpreisverordnung 2025, BGBl. II Nr. 225/2025** (`NOR40272309`): „Die §§ 1 bis 4 gelten für
  Vignetten, die ab dem 1. Dezember 2025 zur Benützung der Mautstrecken berechtigen.“ und „Die
  Vignettenpreisverordnung 2024, BGBl. II Nr. 307/2024, tritt mit Ablauf des 30. November 2025 außer Kraft.“
* **§ 6 Abs 2 und 3 Vignettenpreisverordnung 2024, BGBl. II Nr. 307/2024** (`NOR40266259`): „§ 1 gilt für
  Jahresvignetten, die im Jahr 2025 zur Straßenbenützung berechtigen.“ und „Die §§ 2 bis 4 gelten für Vignetten, die
  ab dem 1. Dezember 2024 zur Straßenbenützung berechtigen.“
* **§ 13 Abs 2 Satz 1 BStMG** (kostenlose digitale Jahresvignette): „Menschen mit Behinderungen, die im
  Inland ihren Wohnsitz oder gewöhnlichen Aufenthalt haben und im Besitz eines Behindertenpasses gemäß
  den §§ 40 bis 47 Bundesbehindertengesetz, BGBl. Nr. 283/1990, sind, in dem die Unzumutbarkeit der
  Benützung öffentlicher Verkehrsmittel oder die Blindheit eingetragen sind (Anspruchsberechtigte),
  haben nach Maßgabe des Abs. 3 Anspruch auf die Zurverfügungstellung einer kostenlosen digitalen
  Jahresvignette für ein auf sie zugelassenes mehrspuriges Kraftfahrzeug mit einer technisch
  zulässigen Gesamtmasse von nicht mehr als 3,5 Tonnen.“
* **§ 5 Abs 1 BStMG** (Auszug): „Von der Mautpflicht sind ausgenommen: 1. Fahrzeuge, an denen gemäß
  § 20 Abs. 1 Z 4 und Abs. 5 Kraftfahrgesetz 1967 Scheinwerfer oder Warnleuchten mit blauem Licht
  sichtbar angebracht sind […]; 2. Heeresfahrzeuge (§ 2 Z 38 Kraftfahrgesetz 1967); 3. Fahrzeuge, die
  im Rahmen des Übereinkommens zwischen den Vertragsstaaten des Nordatlantikvertrages und den anderen
  an der Partnerschaft für den Frieden teilnehmenden Staaten über die Rechtsstellung ihrer Truppen
  („PfP-SOFA“, BGBl. III Nr. 136/1998) eingesetzt werden; 4. Fahrzeuge, die in Durchführung von
  Maßnahmen der Friedenssicherung im Rahmen einer internationalen Organisation, der Organisation für
  Sicherheit und Zusammenarbeit in Europa oder der Europäischen Union auf Grund eines Beschlusses im
  Rahmen der gemeinsamen Außen- und Sicherheitspolitik eingesetzt werden.“
* **§ 9 Abs 5 Satz 1 BStMG** (Staffel der fahrleistungsabhängigen Maut): „Die Mauttarife zur
  Anlastung der Infrastrukturkosten werden nach folgenden Fahrzeugkategorien gestaffelt: 1.
  Kraftfahrzeuge mit zwei Achsen: 100 vH, 2. Kraftfahrzeuge und Fahrzeugkombinationen mit drei Achsen:
  140 vH, 3. Kraftfahrzeuge und Fahrzeugkombinationen mit vier und mehr Achsen: 210 vH.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "BStMG 2002 §20" --gericht Vwgh` (80 Treffer) und `"BStMG 2002 §19"`. Zur
Mautpflicht und zu den Vignettenpreisen selbst steht im Rechtssatzbestand nichts, was über den Wortlaut
hinausgeht; die für die Strafe wichtigen Rechtssätze stehen in `BStMG/Mautprellerei.lean`. Die
Entscheidungen Ra 2026/06/0105 (ECLI:AT:VWGH:2026:RA2026060105.L03) und Ra 2025/06/0196
(ECLI:AT:VWGH:2025:RA2025060196.L01) nennen § 10 Abs 1, § 11 Abs 1 und 2 BStMG als Grundlage der
Bestrafung des Lenkers ohne gültige Vignette (die Rechtssätze betreffen die Strafzumessung, nicht die
Vignette).
Für AP 105 zusätzlich am 7. Dezember 2026: `"BStMG 2002 §11"` beim VwGH (24 Rechtssätze, alle gelesen), beim
VfGH und bei `Justiz` (je 0 Treffer) und `"BStMG 2002 §12"` beim VwGH (4 Rechtssätze, alle VwGH 2003/03/0163, zum
Gemeingebrauch, nicht zu den Vignettenpreisen) und bei `Justiz` (0 Treffer). Keine Rechtsprechung zur Formel „ab dem
1. Dezember … zur Benützung berechtigen“ und zur Gültigkeit der Klebevignette 2026 nach dem 30. November 2026.
Zur Zahl der Tage, an denen eine Vignette berechtigt (Abschnitt »An wie vielen Tagen jede Vignette berechtigt«), am 12. Dezember 2026 erneut `"BStMG 2002 §11"` beim VwGH:
dieselben 24 Rechtssätze (der jüngste vom 10. Juli 2026, Ra 2026/06/0105); nach der Durchsicht vom 7. Dezember betrifft
keiner die Zahl dieser Tage. § 11 BStMG hat am 12. Dezember 2026 dieselbe Dokumentnummer (`NOR40272738`).
Zum Beginn der Berechtigung nach dem Kauf einer digitalen Vignette (nicht modelliert, `## Nicht modelliert`) gibt es
die Rechtssätze VwGH Ra 2023/06/0158 (8. 9. 2023) und Ra 2023/06/0250 (6. 2. 2024, ECLI:AT:VWGH:2024:RA2023060250.L01); der
zweite sagt für den Konsumenten: »ist der Erwerber frühestens ab dem 18. Tag nach Bezug der digitalen Vignette zur Benützung der
Autobahnen und Schnellstraßen berechtigt«, für den Unternehmer (kein Rücktrittsrecht) kann »als erster Tag der Gültigkeit der
digitalen Vignette der Tag des Bezugs gewählt werden«. Das betrifft den frühesten wählbaren ersten Gültigkeitstag, nicht die Zahl
der Tage ab diesem (Ergänzung im Review PR #888).
Zur Rechtsnatur der Mautordnung (siehe `## Spannungen`): VwGH Ra 2020/06/0156 (23. 3. 2022), Rechtssatz 4: „Zur
Rechtsnatur der auf Grundlage des Bundesstraßenfinanzierungsgesetzes erlassenen Mautordnung hat der VwGH bereits
ausgesprochen, dass diese als Durchführungsverordnung im Sinne des Art. 18 Abs. 2 B-VG zu qualifizieren ist“. Der
VfGH und der OGH sahen das 2025 anders: VfGH 24. 6. 2025, V 3/2025 ua (Beschluss, `ECLI:AT:VFGH:2025:V3.2025`), Rz 62: »Daraus folgt, dass das
BStMG die Mautordnung nicht als Verordnung, sondern als Rechtsakt des Privatrechts konzipiert hat.«; OGH 12. 8. 2025,
8 Ob 102/25w (`ECLI:AT:OGH0002:2025:0080OB00102.25W.0812.000`), Rz 15: Die Regelungen der Mautordnung „sind deshalb
nicht als Durchführungsverordnung, sondern als Allgemeine Geschäftsbedingungen zu qualifizieren“. Der Rechtssatz
RS0124049 (»ist als Durchführungsverordnung im Sinne des Art18 Abs2 B-VG zu qualifizieren«) verzeichnet seither 8 Ob
102/25w mit dem Vermerk „gegenteilig“ (Beisatz T3). Eine Entscheidung des VwGH nach dem 24. 6. 2025 zur Rechtsnatur fand das RIS nicht (am 7. Dezember
2026: `"BStMG 2002 §14"` und `"§16"` beim VwGH nur die Rechtssätze zu Ra 2020/06/0156; Volltextsuche ‚Mautordnung‘
seit 25. 6. 2025: 0 Treffer).

## Spannungen

### Die Rechtsnatur der Mautordnung: Durchführungsverordnung nach dem VwGH 2022, Rechtsakt des Privatrechts nach VfGH und OGH 2025
**Art:** Gerichte

**Wortlaut:** § 14 Abs 1 und 2 BStMG: „Die Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft hat
Bestimmungen über die Benützung der Mautstrecken festzulegen (Mautordnung).“ und „Die Mautordnung bedarf der
Genehmigung des Bundesministers für Innovation, Mobilität und Infrastruktur im Einvernehmen mit dem Bundesminister für
Finanzen.“ (`NOR40272741`). Das Gesetz nennt die Mautordnung nicht Verordnung.

**Rechtsprechung:** VwGH Ra 2020/06/0156, 23. 3. 2022, Rechtssatz 4 (`ECLI:AT:VWGH:2022:RA2020060156.L04`): Die
Mautordnung sei „als Durchführungsverordnung im Sinne des Art. 18 Abs. 2 B-VG zu qualifizieren“ und treffe „für den
allgemein bestimmten Adressatenkreis der Benützer von mautpflichtigen Straßen unmittelbar verbindliche Regelungen“.
Dagegen VfGH 24. 6. 2025, V 3/2025 ua, Rz 62 (Zurückweisung von Anträgen des OGH auf Aufhebung von Teilen der
Mautordnung): „Daraus folgt, dass das BStMG die Mautordnung nicht als Verordnung, sondern als Rechtsakt des Privatrechts
konzipiert hat.“ Die Genehmigung durch den Bundesminister „lässt ebenfalls keine Rückschlüsse auf die Qualität der
Mautordnung zu“ (Rz 58); die gerichtliche Kontrolle „umfasst auch die Prüfung, ob die angefochtenen Bestimmungen in der
Sache dem BStMG widersprechen und gegebenenfalls mit Nichtigkeit bedroht sind“ (Rz 60); § 20 Abs 1 bis 3 BStMG, der
bestraft, wer die Maut nicht „ordnungsgemäß“ (im Sinne der Mautordnung) entrichtet, schließe die Deutung als
nicht-hoheitliche Anordnung nicht aus (Rz 61). OGH 12. 8. 2025, 8 Ob 102/25w, Rz 15: Die frühere Ansicht (RS0124049)
„kann [...] angesichts der nunmehr vorliegenden Entscheidung des Verfassungsgerichtshofs zu V 3/2025 nicht mehr
aufrecht erhalten werden“; die Regelungen der Mautordnung seien Allgemeine Geschäftsbedingungen, deren Zulässigkeit
„der Nachprüfung durch die ordentlichen Gerichte“ unterliege.

**Modell:** Das Modell nimmt aus der Mautordnung nur Zahlen (Punkt 1.5 und 2.1, `mautordnung_punkt_1_5`) und nie eine
Aussage über das Gesetz; die Voreinstellung `.beginn` ist als Wertung ausgewiesen. Die Rechtsnatur ändert an den Sätzen
zu `LesartAb` nichts; sie bestimmt, wie viel Punkt 1.5 für die Wahl der Lesart wiegt. Als Verordnung wäre er am Gesetz
zu messen, als Allgemeine Geschäftsbedingungen prüfen ihn nach VfGH und OGH die ordentlichen Gerichte auch darauf, ob
er in der Sache dem BStMG widerspricht. In beiden Fällen ist offen, ob Punkt 1.5 mit § 11 Abs 2 Satz 2 BStMG vereinbar
ist (Issue 78). Der Wortlaut von § 11 Abs 2 Satz 2 allein gegen die Mautordnung ist hier keine Spannung im Sinn von
AGENTS.md 4.8: Dass beide auseinandergehen, hängt an der Lesart der Formel und ist nicht belegt.

## Befunde

* **Die Grenze bei 3,5 Tonnen (`grenze_3500`, `einspurig_nie_fahrleistung`, `leichter_bleibt_zeitabhaengig`):**
  Ein mehrspuriges Kraftfahrzeug mit 3 500 kg technisch zulässiger Gesamtmasse braucht die Vignette,
  eines mit 3 501 kg die fahrleistungsabhängige Maut; Einspurige (auch dreirädrige) haben immer die
  Vignette. Wer leichter ist, bleibt bei der Vignette.
* **Die Preise sind aus § 12 abgeleitet (`preise_2024`, `preis_monoton`, `kuerzere_vignette_nie_teurer`):**
  Aus dem Jahrespreis 96,40 Euro folgen mit Abs 3 und 4 genau die Preise der übrigen Vignetten; je
  kürzer die Vignette, desto billiger, und ein höherer Jahrespreis macht keine Vignette billiger. Dies
  sind die gesetzlichen Preise für 2024.
* **Die Preise 2026 und 2027 stehen im Gesetz (`preise_vpv_2025`, `preise_2027`, `preisgrundlage_grenzen`):** Nach § 12 Abs 6
  zählt der Tag des Erwerbs, nicht der erste Gültigkeitstag. Bis 31. Dezember 2026 gekauft, gelten die Preise der
  Vignettenpreisverordnung 2025 (Jahresvignette Pkw 106,80 Euro), auch für die Jahresvignette 2027; ab 1. Jänner 2027
  gekauft, sind es um 2 vH mehr (108,90 Euro). Für spätere Jahre und für Vignetten, die erst ab dem 1. Dezember 2027
  berechtigen, hat das Modell keinen Preis (nach Abs 5 ist dafür eine Verordnung vorgesehen).
* **Zweimonatsvignette (`zweimonats_ende`):** Beginnt sie am 1. Oktober, gilt sie bis Ablauf des 1.
  Dezember; beginnt sie am 31. Dezember, endet sie mit Ablauf des 28. Februar (29. im Schaltjahr). Das folgt dem
  Wortlaut („Ablauf jenes Tages, der durch sein Tagesdatum dem ersten Gültigkeitstag entspricht“); eine
  Rechtsprechung dazu gibt es im RIS nicht, es ist eine Lesart.
* **Nur noch digital (`klebevignette_nur_vor_dezember_2026`, `LesartAb`, `lesarten_weichen_ab_gdw`):**
  Wer ab dem 1. Dezember 2026 gültig sein soll (auch die Jahresvignette 2027, die schon ab 1. Dezember 2026
  gilt), kann keine Klebevignette mehr verwenden; die Eintagesvignette gibt es immer nur digital (Satz 2 nennt
  sie ohne Stichtag; ebenso Punkt 1.5.4 der Mautordnung und die Erläuterungen zur Regierungsvorlage; vor AP 105
  ergab das Modell für eine Eintagesvignette ab 30. November 2026 irrig `true`, behoben). **Zwei Lesarten
  (`LesartAb`) der Formel „ab dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen“:** `.wortlaut`:
  jede Vignette, die an einem Tag ab dem 1. Dezember 2026 berechtigt, nur digital, also auch die Jahresvignette
  2026 (gilt vom 1. Dezember 2025 bis 31. Jänner 2027, § 11 Abs 1 Satz 1); `.beginn`: nur Vignetten, deren erster
  Gültigkeitstag der 1. Dezember 2026 oder später ist, sind digital; die Klebevignette 2026 gilt bis 31. Jänner 2027.
  **Die Voreinstellung `.beginn` ist eine Wertung**, nicht entschieden: Sie folgt der Mautordnung (siehe unten).
  Die Lesarten weichen genau dann ab, wenn eine Zehntages-, Zweimonats- oder Jahresvignette vor dem 1. Dezember
  2026 beginnt und an diesem Tag oder später noch gilt (`lesarten_weichen_ab_gdw`, Beispiele
  `lesarten_beispiele`: Jahresvignette 2026, Zweimonatsvignette mit erstem Gültigkeitstag vom 1. Oktober bis
  30. November 2026, Zehntagesvignette mit erstem Gültigkeitstag vom 22. bis 30. November 2026); sonst stimmen sie überein (`lesarten_gleich_sonst`); der Wortlaut ist
  strenger, er lässt nie eine Klebevignette zu, die die Beginn-Lesart verbietet (`wortlaut_strenger`).
  **Dieselbe Formel in den Preisnormen:** § 12 Abs 5 letzter Satz BStMG verwendet sie für den Beginn der neuen
  Preise der Zweimonats-, Zehntages- und Eintagesvignetten („die ab dem 1. Dezember des Jahres der Erlassung der
  Verordnung zur Benützung der Mautstrecken berechtigen“), und alle acht Vignettenpreisverordnungen, die
  das RIS für 2017 bis 2025 zeigt (BGBl. II Nr. 251/2017, 225/2018, 244/2019, 410/2020, 387/2021, 405/2022,
  307/2024, 225/2025; eine für 2023 gibt es nicht), wiederholen sie mit dem Stichtag 1. Dezember des Jahres. Wörtlich gelesen reichte eine neue Preisverordnung auf Vignetten zurück, die vor ihrem Stichtag
  begonnen haben und über ihn hinaus gelten, sogar auf solche, die vor ihrer Kundmachung begonnen haben
  (`rueckwirkung_woertlich`: Zweimonatsvignette ab 2. Oktober 2025, die Verordnung von 2025 ist seit 23. Oktober 2025 in
  Kraft); eine Vignette zwischen zwei Stichtagen fiele unter zwei aufeinanderfolgende Preisverordnungen
  zugleich (`bruecke_zwei_preise`, `bruecke_beispiele`: Zweimonatsvignette ab 15. November 2025 unter die Verordnungen
  von 2024 und 2025; die Jahresvignette 2025 wäre wörtlich von § 1 der Verordnung von 2025 erfasst). Als Beginn
  gelesen erfasst eine Verordnung nur Vignetten, die am Stichtag oder später beginnen (`erfasst_beginn_iff`).
  Auch die Jahres-Formel „im Jahr 2026 berechtigen“ ist wörtlich nicht
  eindeutig (`im_jahr_formel_nicht_woertlich`). Das ist ein Schluss aus dem Wortlaut und der Funktion der
  Preisnormen (Auslegung), keine Entscheidung; er zeigt, dass der Gesetzgeber dieselbe Formel dort als Beginn
  verwendet, nicht, dass § 11 Abs 2 Satz 2 dasselbe meint. Dagegen spricht, dass § 11 Abs 1 die „Gültigkeit“
  der Jahresvignette (ein Kalenderjahr) von der Berechtigung „auch im Dezember des Vorjahres und im Jänner des
  Folgejahres“ trennt und § 11 Abs 2 Satz 2 sie gerade für die Vignetten „berechtigen“ nennt; die Preisnormen
  wenden die „ab dem 1. Dezember“-Formel erst seit der Vignettenpreisverordnung 2025 auch auf die Jahresvignette
  an (davor galt für sie „im Jahr … berechtigen“). **Materialien:** Die Erläuterungen zur Regierungsvorlage
  (227 BlgNR XXVIII. GP, zu Z 6, § 11 Abs 2, BGBl. I Nr. 83/2025) nennen als Ziel den „Übergang zu einer Entrichtung
  der zeitabhängigen Maut für alle Vignettentypen ausschließlich durch Registrierung des Kennzeichens und des
  Zulassungsstaates eines Fahrzeuges im Mautsystem der ASFINAG unter Entfall der Klebevignette“, das Vorblatt zur
  Regierungsvorlage nennt die Maßnahme „Vollständiger Umstieg auf die digitale Vignette ab dem Vignettenjahr
  2027“; zur Gültigkeit der Jahresvignette 2026 nach dem 30. November 2026 sagen beide nichts. Der
  Ausschussbericht (288 BlgNR XXVIII. GP) nahm den Gesetzesvorschlag unverändert an. BGBl. I Nr. 83/2025 enthält
  keine Übergangsbestimmung (§ 33 Abs 19: Inkrafttreten mit Ablauf des Tages der Kundmachung). Die ASFINAG
  (Mautbetreiberin) teilte am 24. 11. 2026 mit, dass die Jahres-Klebevignetten und digitalen Vignetten 2026 „noch
  bis 31. Jänner 2027 gültig“ bleiben und der Verkauf der Klebevignette am 1. Dezember 2026 endet
  (https://www.ots.at/presseaussendung/OTS_20261124_OTS0116/asfinag-aera-der-klebevignette-endet-endgueltig-ab-1-dezember-nur-noch-digitale-vignetten; eine
  Veröffentlichung, keine Rechtsnorm, sie bindet kein Gericht). **Mautordnung:** Die Mautordnung der ASFINAG
  (Version 89, gültig mit 1. 12. 2026, nach § 14 Abs 2 BStMG vom Bundesminister genehmigt, auf asfinag.at gelesen),
  Teil A I, Punkt 1.5.1, sagt: „Klebe-Jahresvignetten wurden nur bis einschließlich 30.11.2026 angeboten und
  berechtigen bis 31.1.2027 zur Straßenbenützung.“ Punkt 1.5.2 und 1.5.3 sagen dasselbe für Klebe-Zweimonatsvignetten
  („längstens jedoch bis 30.1.2027“) und Klebe-Zehntagesvignetten („längstens jedoch bis 9.12.2026“), Punkt 2.1:
  „Klebevignetten wurden nur bis einschließlich 30.11.2026 angeboten.“ Die Beginn-Lesart ergibt genau diese Tage
  (`mautordnung_punkt_1_5`). Der letzte Verkaufstag der Klebevignette ist damit nach der Mautordnung der
  30. November 2026; das Gesetz selbst nennt keinen Verkaufsschluss (Satz 2 regelt die Entrichtung vor der
  Benützung, nicht den Verkauf). Die Mautordnung ist anders als die Mitteilung der ASFINAG keine bloße
  Veröffentlichung, ihre Rechtsnatur ist aber umstritten (siehe `## Spannungen`): Der VwGH (Ra 2020/06/0156, 23. 3.
  2022, Rechtssatz `ECLI:AT:VWGH:2022:RA2020060156.L04`) sah in ihr eine Durchführungsverordnung im Sinne des Art 18
  Abs 2 B-VG, der VfGH (24. 6. 2025, V 3/2025 ua, Rz 62) einen „Rechtsakt des Privatrechts“ und der OGH (12. 8. 2025,
  8 Ob 102/25w, Rz 15) Allgemeine Geschäftsbedingungen; RS0124049 vermerkt seither „gegenteilig“ (8 Ob 102/25w). Als
  Verordnung müsste sie dem Gesetz entsprechen, als Allgemeine Geschäftsbedingungen unterliegt sie nach VfGH und OGH
  der Prüfung durch die ordentlichen Gerichte, auch darauf, ob sie in der Sache dem BStMG widerspricht; ob Punkt 1.5
  mit § 11 Abs 2 BStMG (Entfall der Klebevignette) vereinbar ist, ist in beiden Fällen nicht belegt,
  und eine Entscheidung eines Gerichts zur Gültigkeit der Klebevignette 2026 nach dem 30. November 2026 gibt es nicht
  (VwGH: 24 Rechtssätze zu § 11 BStMG, alle gelesen, sie betreffen Lenkerpflichten, Strafzumessung und die
  digitale Vignette für Unternehmer, keiner die Formel oder die Gültigkeit nach dem 30. November 2026; OGH und
  VfGH: 0 Treffer zu § 11 BStMG, Abfrage 7. Dezember 2026; die Entscheidungen von 2025 betreffen die Ausnahme von
  der Vignettenpflicht für Einsatzfahrzeuge in der Mautordnung, nicht Punkt 1.5). Der Gesetzestext allein entscheidet die
  Auslegung nicht. Abgefragt (Issue 78, Stand 10. Dezember 2026, ohne neuen Fund): VwGH `ris.py judikatur "BStMG 2002 §11"`
  (24 Treffer, keiner nach dem 10. Juli 2026, keiner zu Punkt 1.5), VwGH und VfGH mit Suchwort Vignette und
  Entscheidungsdatum ab 1. November 2026 (0 Treffer), `ris.py gesetz "Vignettenpreisverordnung"` (nur die Verordnung 2025,
  keine für Vignetten ab 1. Dezember 2026), `ris.py aenderungen --tage 14 --teil alle` (keine Kundmachung zu BStMG,
  Vignette oder Maut). Das Papier dazu: `paper/vignette/vergessene-uebergangsregel.tex`.
* **An wie vielen Tagen jede Vignette berechtigt (`tage_zweimonats`, `tage_zweimonats_grenzen`, `zweimonats_gleiches_ende`,
  `zweimonats_klemmung`, `tage_jahresvignette`, `tage_zehntages_eintages`):** Für jeden gültigen ersten Gültigkeitstag ab
  dem Jahr 2000 berechtigt die Zweimonatsvignette an 60 bis 63 Kalendertagen (erster und letzter Tag mitgezählt, der
  erste als ganzer Tag; wann eine gekaufte digitale Vignette wirksam wird, ist nicht modelliert), und
  beide Grenzen werden erreicht: ab 31. Dezember 2026 bis 28. Februar 2027 sind es 60, ab 1. Juli 2027 bis 1. September
  2027 sind es 63. Wer am 28., 29., 30. oder 31. Dezember 2026 beginnt, hat dasselbe Ende (28. Februar 2027) und damit
  63, 62, 61 oder 60 Tage; allgemein endet eine Zweimonatsvignette, deren Tagesdatum im zweiten Monat fehlt, wie die
  ab dem Tag desselben Monats, dessen Zahl die Länge des zweiten Monats ist (ab 31. Juli wie ab 30. Juli,
  `zweimonats_klemmung`), und ein späterer Beginn ergibt nie ein
  früheres Ende (`zweimonats_ende_monoton`). Die
  Jahresvignette für das Kalenderjahr `k` (ab 2001) berechtigt an 427 Tagen, an 428, wenn `k` ein Schaltjahr ist (die
  für 2028 schließt den 29. Februar 2028 ein); die Zehntagesvignette an 10, die Eintagesvignette an einem Tag
  (ausgewiesen: unmittelbar aus der Definition). Das folgt aus dem Wortlaut von § 11 Abs 1 in der Umsetzung des Modells
  (`Vignette.letzterTag`, für die Zweimonatsvignette mit der Lesart des Befunds oben).
* **Die Stafflung der fahrleistungsabhängigen Maut (`achsenfaktor_monoton`):** Mehr Achsen sind nie
  billiger (100, 140, 210 vH des Grundtarifs).

**Annahmen:** (1) „Technisch zulässige Gesamtmasse“ in ganzen Kilogramm; die Sonderregel für noch nie
zugelassene Fahrzeuge mit Probefahrt- oder Überstellungskennzeichen (§ 6 Satz 2 und 3, § 10 Abs 3) ist
nicht modelliert. (2) Die Vignettenpreise aus § 12 Abs 2 gelten für 2024; die jährliche Anpassung
(Abs 5) ist ein Parameter; die Preise der früheren Vignettenpreisverordnung 2025 (Jahr 106,80 Euro, für Vignetten, die ab dem
1. Dezember 2025 berechtigen) stehen als `preise2025`, die nach § 12 Abs 6 um 2 vH erhöhten als `preise2027`. Die Erhöhung wird
am Jahrespreis für mehrspurige Fahrzeuge kaufmännisch gerundet und dann auf die übrigen Vignetten umgelegt (das liest der
Verweis auf Abs 5 vierter Satz so); wer jeden Preis einzeln um 2 vH erhöhte und abrundete, käme bei der Eintagesvignette auf
9,70 statt 9,80 Euro (Motorrad 3,80 statt 3,90 Euro). Die Verlautbarung in der Mautordnung ist nicht geprüft. (3) Beträge in Cent. (4) Ein Kraftfahrzeug mit drei
Rädern gilt nach § 10 Abs 3 als einspurig (auch wenn es mehr als 3,5 Tonnen wiegt). (5) Der erste und der letzte Gültigkeitstag
einer Vignette liegen in dieser Reihenfolge (`erster ≤ letzterTag`); die Sätze zu `LesartAb` setzen das als Annahme `h`
voraus. Für jede Vignette, deren erster Gültigkeitstag ein gültiges Datum ab dem Jahr 1600 ist, ist sie bewiesen
(`erster_le_letzter`); `lesarten_weichen_ab_gdw_gueltig` und `wortlaut_strenger_gueltig` kommen ohne sie aus.

## Nicht modelliert

* Der Verkauf der Klebevignette (letzter Verkaufstag 30. November 2026 nach Punkt 2.1 der Mautordnung; das Gesetz
  nennt keinen) und welche Preisverordnung für welche Vignette gilt (nur die Formel „ab dem 1. Dezember“ in den
  beiden Lesarten, `LesartAb`, nicht das Außerkrafttreten und nicht die Reihenfolge der Verordnungen).
* Ob die Mautordnung (Punkt 1.5) mit § 11 Abs 2 Satz 2 BStMG vereinbar ist (Issue 78): keine Entscheidung, auch
  keine Prüfung durch das Modell; die Voreinstellung `.beginn` ist eine Wertung.
* Der Beginn der Wirksamkeit einer digitalen Vignette nach dem Kauf (Verbraucherrecht, Mautordnung; VwGH Ra 2023/06/0250: für den
  Konsumenten frühestens ab dem 18. Tag nach dem Bezug, siehe `## Rechtsprechung`),
  Ersatz- und Umregistrierung (§ 11 Abs 4 bis 6), Mitführen der Klebevignette (§ 11 Abs 3), Mautordnung.
* Die Verordnungen: Mautabschnitte, Ausnahmen nach § 13 Abs 1 und 1b, § 1 Abs 2; die Tarife pro
  Kilometer (§ 9 Abs 2, Verordnung), die Emissionsklassen (§ 9 Abs 8 und 9), Entgelt der Streckenmaut
  (§ 32 Abs 2, Mautordnung), Rückerstattung (§ 13 Abs 7), Anhänger und Beiwagen (§ 10 Abs 4).
* Die Rückerstattung nach § 13 Abs 7 und die Dauer der kostenlosen digitalen Vignette (§ 13 Abs 6).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 6, 9 Abs 5, 10, 11, 12, 13, 32, 33 Abs 19 und 20 BStMG 2002, Vignettenpreisverordnung 2025 § 6 | `grenze_3500`, `preise_2024`, `preise_vpv_2025`, `preise_2027`, `preisgrundlage_grenzen`, `preis_monoton`, `kuerzere_vignette_nie_teurer`, `zweimonats_ende`, `klebevignette_nur_vor_dezember_2026`, `lesarten_weichen_ab_gdw`, `lesarten_gleich_sonst`, `wortlaut_strenger`, `mautordnung_punkt_1_5`, `bruecke_zwei_preise`, `rueckwirkung_woertlich`, `erster_le_letzter`, `tage_zweimonats`, `zweimonats_gleiches_ende`, `zweimonats_klemmung`, `tage_jahresvignette`

namespace AustrianLawLean.BStMG.Vignette

open AustrianLawLean.AVG.Fristen

/-! ## Mautart: Vignette oder fahrleistungsabhängige Maut (§§ 2, 6, 10) -/

/-- Ein- oder mehrspurig (§§ 6, 10 Abs 1). -/
inductive Spurigkeit where
  | einspurig
  | mehrspurig
  deriving DecidableEq, Repr

/-- Die für die Mautart maßgeblichen Eigenschaften eines Kraftfahrzeugs. -/
structure Kfz where
  /-- Ein- oder mehrspurig. -/
  spur : Spurigkeit
  /-- Technisch zulässige Gesamtmasse in Kilogramm (§ 6, § 10 Abs 1). -/
  gesamtmasseKg : Nat
  /-- Kraftfahrzeug mit drei Rädern; gilt als einspurig (§ 10 Abs 3 Satz 3). -/
  dreiraedrig : Bool := false
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 3 BStMG: Dreirädrige Kraftfahrzeuge gelten als einspurig. -/
def Kfz.spurWirksam (f : Kfz) : Spurigkeit :=
  if f.dreiraedrig then .einspurig else f.spur

/-- Die zwei Arten der Mauteinhebung (§ 2 BStMG). -/
inductive Mautart where
  /-- Fahrleistungsabhängige Maut (§ 6). -/
  | fahrleistungsabhaengig
  /-- Zeitabhängige Maut, die Vignette (§ 10 Abs 1). -/
  | zeitabhaengig
  deriving DecidableEq, Repr

/-- § 6 Satz 1 und § 10 Abs 1 BStMG: Mehrspurige Kraftfahrzeuge über 3,5 Tonnen technisch zulässiger
    Gesamtmasse unterliegen der fahrleistungsabhängigen Maut, einspurige und mehrspurige bis
    einschließlich 3,5 Tonnen der zeitabhängigen. -/
def mautart (f : Kfz) : Mautart :=
  match f.spurWirksam with
  | .einspurig => .zeitabhaengig
  | .mehrspurig => if 3500 < f.gesamtmasseKg then .fahrleistungsabhaengig else .zeitabhaengig

/-- Befund: 3 500 kg sind noch Vignette, 3 501 kg fahrleistungsabhängige Maut; einspurige und
    dreirädrige Fahrzeuge brauchen immer die Vignette. -/
theorem grenze_3500 :
    mautart { spur := .mehrspurig, gesamtmasseKg := 3500 } = .zeitabhaengig ∧
    mautart { spur := .mehrspurig, gesamtmasseKg := 3501 } = .fahrleistungsabhaengig ∧
    mautart { spur := .einspurig, gesamtmasseKg := 300 } = .zeitabhaengig ∧
    mautart { spur := .mehrspurig, gesamtmasseKg := 5000, dreiraedrig := true } = .zeitabhaengig := by
  decide

/-- Befund: Einspurige Fahrzeuge unterliegen nie der fahrleistungsabhängigen Maut. -/
theorem einspurig_nie_fahrleistung (m : Nat) (d : Bool) :
    mautart { spur := .einspurig, gesamtmasseKg := m, dreiraedrig := d } = .zeitabhaengig := by
  cases d <;> simp [mautart, Kfz.spurWirksam]

/-- Befund: Wer als mehrspuriges Fahrzeug bei der Vignette ist, bleibt es bei jeder kleineren Masse. -/
theorem leichter_bleibt_zeitabhaengig (m n : Nat) (h : m ≤ n)
    (hn : mautart { spur := .mehrspurig, gesamtmasseKg := n } = .zeitabhaengig) :
    mautart { spur := .mehrspurig, gesamtmasseKg := m } = .zeitabhaengig := by
  simp only [mautart, Kfz.spurWirksam, Bool.false_eq_true, ↓reduceIte] at hn ⊢
  split at hn <;> split <;> simp_all <;> omega

/-! ## Mautstrecken und was dort zu entrichten ist (§ 10 Abs 2, § 13 Abs 1a, § 32 Abs 1) -/

/-- Die Art der Mautstrecke, soweit für die zeitabhängige Maut von Belang. Welche Strecke welche Art ist,
    steht im Gesetz (§ 10 Abs 2, § 13 Abs 1a) und in Verordnungen und ist ein Parameter. -/
inductive Strecke where
  /-- Vignettenpflichtige Mautstrecke (der Regelfall). -/
  | vignettenpflichtig
  /-- Abschnitt nach § 10 Abs 2 (Pyhrn, Tauern, Karawanken, Brenner, Arlberg): Streckenmaut nach § 32. -/
  | streckenmaut
  /-- Von der zeitabhängigen Maut ausgenommene Strecke (§ 13 Abs 1a, auch Abs 1b nach Verordnung). -/
  | vignettenfrei
  deriving DecidableEq, Repr

/-- Was auf der Strecke für das Fahrzeug zu entrichten ist. -/
inductive Entrichtung where
  /-- Zeitabhängige Maut durch Vignette (§ 10 Abs 1, § 11). -/
  | vignette
  /-- Streckenmaut nach § 32 Abs 1 für die Abschnitte nach § 10 Abs 2. -/
  | streckenmaut
  /-- Fahrleistungsabhängige Maut (§ 6); die Ausnahmen nach § 10 Abs 2 und § 13 Abs 1a gelten nur für
      die zeitabhängige Maut. -/
  | fahrleistung
  /-- Auf dieser Strecke ist für dieses Fahrzeug keine Maut zu entrichten (§ 13 Abs 1a). -/
  | keine
  deriving DecidableEq, Repr

/-- §§ 6, 10 Abs 1 und 2, 13 Abs 1a, 32 Abs 1 BStMG. -/
def entrichtung (f : Kfz) (s : Strecke) : Entrichtung :=
  match mautart f, s with
  | .fahrleistungsabhaengig, _ => .fahrleistung
  | .zeitabhaengig, .vignettenpflichtig => .vignette
  | .zeitabhaengig, .streckenmaut => .streckenmaut
  | .zeitabhaengig, .vignettenfrei => .keine

/-- Befund: Die Streckenausnahmen wirken nur für die zeitabhängige Maut; ein schwerer Lkw zahlt auch
    auf den Abschnitten des § 10 Abs 2 und des § 13 Abs 1a die fahrleistungsabhängige Maut. -/
theorem ausnahmen_nur_zeitabhaengig (f : Kfz) (s : Strecke) (h : mautart f = .fahrleistungsabhaengig) :
    entrichtung f s = .fahrleistung := by
  simp [entrichtung, h]

/-- Beispiele: alle vier Ausgänge von `entrichtung`. -/
example :
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 1800 } .vignettenpflichtig = .vignette ∧
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 1800 } .streckenmaut = .streckenmaut ∧
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 1800 } .vignettenfrei = .keine ∧
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 18000 } .vignettenfrei = .fahrleistung := by
  decide

/-! ## Vignette: Gültigkeit (§ 11 Abs 1 und 2) -/

/-- Die Arten der Vignette (§ 11 Abs 1). -/
inductive Typ where
  | jahres
  | zweimonats
  | zehntages
  | eintages
  deriving DecidableEq, Repr

/-- Eine Vignette: Art und erster Gültigkeitstag. Bei der Jahresvignette ist der erste Gültigkeitstag der
    1. Dezember des Vorjahres (§ 11 Abs 1 Satz 1); `jahresvignette` baut sie aus dem Kalenderjahr. -/
structure Vignette where
  /-- Art der Vignette. -/
  typ : Typ
  /-- Erster Gültigkeitstag. -/
  erster : Datum
  deriving DecidableEq, Repr

/-- Die Jahresvignette für ein Kalenderjahr: gültig ab 1. Dezember des Vorjahres. -/
def jahresvignette (kalenderjahr : Nat) : Vignette := ⟨.jahres, ⟨kalenderjahr - 1, 12, 1⟩⟩

/-- § 11 Abs 1 BStMG: Letzter Gültigkeitstag. Jahresvignette: bis 31. Jänner des Folgejahres; Zweimonats:
    bis Ablauf des Tages mit demselben Tagesdatum zwei Monate später, fehlt er, des Monatsletzten;
    Zehntages: zehn aufeinanderfolgende Kalendertage; Eintages: ein Kalendertag. -/
def Vignette.letzterTag (v : Vignette) : Tag :=
  match v.typ with
  | .jahres => tagNr (v.erster.jahr + 2) 1 31
  | .zweimonats => (plusMonate v.erster 2).toTag
  | .zehntages => v.erster.toTag + 9
  | .eintages => v.erster.toTag

/-- § 11 Abs 1 BStMG: Die Vignette berechtigt an diesem Tag zur Benützung der Mautstrecken. -/
def Vignette.gueltigAm (v : Vignette) (tag : Tag) : Bool :=
  decide (v.erster.toTag ≤ tag) && decide (tag ≤ v.letzterTag)

/-- Lesart der Formel „die ab dem 1. Dezember … zur Benützung der Mautstrecken berechtigen“. Sie steht in
    § 11 Abs 2 Satz 2 BStMG (Stichtag 1. Dezember 2026), in § 12 Abs 5 letzter Satz BStMG (für die Preise) und
    in den Vignettenpreisverordnungen (Stichtag je 1. Dezember), siehe Dateikopf, Befund „Nur noch digital“. -/
inductive LesartAb where
  /-- Wörtlich: Erfasst ist jede Vignette, die an irgendeinem Tag ab dem Stichtag zur Benützung berechtigt,
      auch eine, die früher begonnen hat und noch über den Stichtag hinaus gilt (die Jahresvignette 2026
      gilt vom 1. Dezember 2025 bis 31. Jänner 2027). -/
  | wortlaut
  /-- Die Formel meint den Beginn der Gültigkeit: Erfasst ist nur die Vignette, deren erster Gültigkeitstag
      der Stichtag oder später ist. **Wertung des Modells (Voreinstellung):** Sie folgt dem Punkt 1.5 der
      Mautordnung (Version 89), der Klebe-Jahres-, Zweimonats- und Zehntagesvignetten mit erstem
      Gültigkeitstag bis 30. November 2026 über den 1. Dezember hinaus gelten lässt. Ob das mit dem Gesetz
      vereinbar ist, ist nicht entschieden (Issue 78). -/
  | beginn
  deriving DecidableEq, Repr

/-- Die Vignette gehört zu denen, die „ab dem `stichtag` zur Benützung der Mautstrecken berechtigen“: nach
    dem Wortlaut, wenn sie an einem Tag ab dem Stichtag gilt (also ihr letzter Gültigkeitstag nicht
    davor liegt, `erfasst_wortlaut_iff`), nach der Beginn-Lesart, wenn ihr erster Gültigkeitstag nicht vor
    dem Stichtag liegt. -/
def LesartAb.erfasst (l : LesartAb) (stichtag : Tag) (v : Vignette) : Bool :=
  match l with
  | .wortlaut => decide (stichtag ≤ v.letzterTag)
  | .beginn => decide (stichtag ≤ v.erster.toTag)

/-- Äquivalenz zum Wortlaut: Die wörtliche Lesart erfasst genau die Vignetten, die an einem Tag ab dem
    Stichtag zur Benützung berechtigen (`gueltigAm`), für jede Vignette, deren erster Gültigkeitstag nicht nach
    dem letzten liegt. -/
theorem erfasst_wortlaut_iff (stichtag : Tag) (v : Vignette) (h : v.erster.toTag ≤ v.letzterTag) :
    LesartAb.wortlaut.erfasst stichtag v = true ↔
      ∃ t : Tag, stichtag ≤ t ∧ v.gueltigAm t = true := by
  simp only [LesartAb.erfasst, decide_eq_true_eq, Vignette.gueltigAm, Bool.and_eq_true]
  constructor
  · intro hs
    by_cases hc : v.erster.toTag ≤ stichtag
    · exact ⟨stichtag, Nat.le_refl _, hc, hs⟩
    · have hd : stichtag ≤ v.erster.toTag := Nat.le_of_lt (Nat.lt_of_not_le hc)
      exact ⟨v.erster.toTag, hd, Nat.le_refl _, h⟩
  · rintro ⟨t, hst, _, ht⟩
    exact Nat.le_trans hst ht

/-- Äquivalenz zur Beginn-Lesart: Sie erfasst genau die Vignetten, deren erster Gültigkeitstag der Stichtag
    oder später ist. -/
theorem erfasst_beginn_iff (stichtag : Tag) (v : Vignette) :
    LesartAb.beginn.erfasst stichtag v = true ↔ stichtag ≤ v.erster.toTag := by
  simp [LesartAb.erfasst]

/-- § 11 Abs 2 Satz 2 BStMG: Die Eintagesvignette gibt es nur digital (der erste Teil des Satzes nennt sie ohne
    Stichtag; so auch Punkt 1.5.4 der Mautordnung und die Erläuterungen zur Regierungsvorlage, siehe
    Dateikopf). Zehntages-, Zweimonats- und Jahresvignetten, die ab dem 1. Dezember 2026 zur Benützung
    berechtigen, gibt es nur noch digital; eine Klebevignette ist für sie nur zulässig, wenn die Formel sie in der
    Lesart `l` nicht erfasst. Das Ergebnis gilt je Vignette, nicht je Fahrtag: Es sagt, ob die Vignette als
    Klebevignette ausgegeben sein darf, nicht, wie lange eine ausgegebene gilt. Voreinstellung: `.beginn` (Wertung,
    siehe `LesartAb`). -/
def Vignette.klebevignetteZulaessig (v : Vignette) (l : LesartAb := .beginn) : Bool :=
  match v.typ with
  | .eintages => false
  | _ => !(l.erfasst (tagNr 2026 12 1) v)

/-- Befund: Die Zweimonatsvignette ab 1. Oktober gilt bis Ablauf des 1. Dezember; die ab 31. Dezember bis
    Ablauf des 28. Februar des Folgejahres (Fehlt der Tag im zweiten Monat: Monatsletzter). -/
theorem zweimonats_ende :
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).letzterTag = tagNr 2026 12 1 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 1) = true ∧
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 2) = false ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag = tagNr 2027 2 28 := by
  decide

/-- Beispiele für die anderen Arten: Die Jahresvignette 2027 gilt vom 1. Dezember 2026 bis 31. Jänner
    2028; die Zehntagesvignette ab 1. Dezember 2026 bis 10. Dezember; die Eintagesvignette nur am Tag. -/
example :
    (jahresvignette 2027).gueltigAm (tagNr 2026 12 1) = true ∧
    (jahresvignette 2027).gueltigAm (tagNr 2026 11 30) = false ∧
    (jahresvignette 2027).gueltigAm (tagNr 2028 1 31) = true ∧
    (jahresvignette 2027).gueltigAm (tagNr 2028 2 1) = false ∧
    ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 10) = true ∧
    ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 11) = false ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 5⟩ } : Vignette).gueltigAm (tagNr 2026 12 5) = true ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 5⟩ } : Vignette).gueltigAm (tagNr 2026 12 6) = false := by
  decide

/-- Befund: Die Jahresvignette für 2026 durfte noch als Klebevignette gekauft werden, die für 2027 (gilt ab
    1. Dezember 2026) nur noch digital; ebenso jede ab 1. Dezember 2026 beginnende kürzere Vignette. -/
theorem klebevignette_nur_vor_dezember_2026 :
    (jahresvignette 2026).klebevignetteZulaessig = true ∧
    (jahresvignette 2027).klebevignetteZulaessig = false ∧
    ({ typ := .zehntages, erster := ⟨2026, 11, 30⟩ } : Vignette).klebevignetteZulaessig = true ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 1⟩ } : Vignette).klebevignetteZulaessig = false := by
  decide

/-- Hilfssatz über natürliche Zahlen (Tage): Die beiden Vergleiche mit dem Stichtag fallen genau dann
    auseinander, wenn der Stichtag zwischen erstem und letztem Tag liegt (nach dem ersten, nicht nach dem
    letzten). -/
theorem vergleiche_auseinander (a b d : Nat) (h : a ≤ b) :
    (!decide (d ≤ a)) ≠ (!decide (d ≤ b)) ↔ (a < d ∧ d ≤ b) := by
  by_cases h1 : d ≤ a <;> by_cases h2 : d ≤ b <;> simp [h1, h2] <;> omega

/-- Hilfssatz über natürliche Zahlen (Tage): Liegt der letzte Tag vor dem Stichtag, dann auch der erste. -/
theorem erster_vor_stichtag (a b d : Nat) (h : a ≤ b) (hz : (!decide (d ≤ b)) = true) :
    (!decide (d ≤ a)) = true := by
  by_cases h1 : d ≤ a <;> by_cases h2 : d ≤ b <;> simp_all <;> omega

/-- Hilfssatz: Außer bei der Eintagesvignette ist die Klebevignette zulässig, wenn die Formel die Vignette in der
    Lesart `l` nicht erfasst. -/
theorem klebe_ausser_eintages (v : Vignette) (l : LesartAb) (hn : v.typ ≠ .eintages) :
    v.klebevignetteZulaessig l = !(l.erfasst (tagNr 2026 12 1) v) := by
  unfold Vignette.klebevignetteZulaessig
  cases ht : v.typ <;> simp_all

/-- Befund: Die Lesarten weichen genau bei den Vignetten ab, die vor dem 1. Dezember 2026 beginnen und an
    diesem Tag oder später noch gelten (Zehntages-, Zweimonats- und Jahresvignetten; die Eintagesvignette ist in
    beiden Lesarten immer digital). Nach dem Wortlaut gibt es für diese keine Klebevignette, nach der
    Beginn-Lesart schon. -/
theorem lesarten_weichen_ab_gdw (v : Vignette) (hn : v.typ ≠ .eintages)
    (h : v.erster.toTag ≤ v.letzterTag) :
    v.klebevignetteZulaessig .beginn ≠ v.klebevignetteZulaessig .wortlaut ↔
      (v.erster.toTag < tagNr 2026 12 1 ∧ tagNr 2026 12 1 ≤ v.letzterTag) := by
  rw [klebe_ausser_eintages v .beginn hn, klebe_ausser_eintages v .wortlaut hn]
  simp only [LesartAb.erfasst]
  exact vergleiche_auseinander v.erster.toTag v.letzterTag (tagNr 2026 12 1) h

/-- Befund: Sonst stimmen die Lesarten überein: Beginnt die Vignette erst am 1. Dezember 2026 oder später, oder
    gilt sie schon vor diesem Tag nicht mehr, oder ist sie eine Eintagesvignette, ist die Klebevignette in
    beiden Lesarten gleich zulässig oder unzulässig. -/
theorem lesarten_gleich_sonst (v : Vignette) (h : v.erster.toTag ≤ v.letzterTag)
    (hk : ¬ (v.erster.toTag < tagNr 2026 12 1 ∧ tagNr 2026 12 1 ≤ v.letzterTag)) :
    v.klebevignetteZulaessig .beginn = v.klebevignetteZulaessig .wortlaut := by
  by_cases hn : v.typ = .eintages
  · simp [Vignette.klebevignetteZulaessig, hn]
  · apply Classical.byContradiction
    intro hne
    exact hk ((lesarten_weichen_ab_gdw v hn h).1 hne)

/-- Befund: Der Wortlaut ist strenger. Wo er eine Klebevignette zulässt, lässt sie auch die Beginn-Lesart zu;
    umgekehrt nicht (`lesarten_beispiele`). -/
theorem wortlaut_strenger (v : Vignette) (h : v.erster.toTag ≤ v.letzterTag)
    (hz : v.klebevignetteZulaessig .wortlaut = true) : v.klebevignetteZulaessig .beginn = true := by
  by_cases hn : v.typ = .eintages
  · simp_all [Vignette.klebevignetteZulaessig]
  · rw [klebe_ausser_eintages v .wortlaut hn] at hz
    rw [klebe_ausser_eintages v .beginn hn]
    simp only [LesartAb.erfasst] at hz ⊢
    exact erster_vor_stichtag v.erster.toTag v.letzterTag (tagNr 2026 12 1) h hz

/-- Beispiele (Nicht-Leerheit): Die Lesarten weichen ab bei der Jahresvignette 2026, bei der Zweimonatsvignette
    ab 15. November 2026 (gilt bis 15. Jänner 2027) und ab 1. Oktober 2026 (gilt bis Ablauf des 1. Dezember), bei
    der Zehntagesvignette ab 25. November 2026 (gilt bis 4. Dezember) und ab 22. November (bis 1. Dezember).
    Sie stimmen überein bei der Zweimonatsvignette ab 30. September (gilt bis 30. November), der
    Zehntagesvignette ab 21. November (bis 30. November), der Jahresvignette 2025 (endete 31. Jänner 2026),
    der Jahresvignette 2027 und den Vignetten ab 1. Dezember 2026 und bei der Eintagesvignette. -/
theorem lesarten_beispiele :
    ((jahresvignette 2026).klebevignetteZulaessig .beginn = true ∧
      (jahresvignette 2026).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .zweimonats, erster := ⟨2026, 11, 15⟩ } : Vignette).klebevignetteZulaessig .beginn = true ∧
      ({ typ := .zweimonats, erster := ⟨2026, 11, 15⟩ } : Vignette).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).klebevignetteZulaessig .beginn = true ∧
      ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .zehntages, erster := ⟨2026, 11, 25⟩ } : Vignette).klebevignetteZulaessig .beginn = true ∧
      ({ typ := .zehntages, erster := ⟨2026, 11, 25⟩ } : Vignette).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .zehntages, erster := ⟨2026, 11, 22⟩ } : Vignette).klebevignetteZulaessig .beginn = true ∧
      ({ typ := .zehntages, erster := ⟨2026, 11, 22⟩ } : Vignette).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .zweimonats, erster := ⟨2026, 9, 30⟩ } : Vignette).klebevignetteZulaessig .beginn = true ∧
      ({ typ := .zweimonats, erster := ⟨2026, 9, 30⟩ } : Vignette).klebevignetteZulaessig .wortlaut = true) ∧
    (({ typ := .zehntages, erster := ⟨2026, 11, 21⟩ } : Vignette).klebevignetteZulaessig .beginn = true ∧
      ({ typ := .zehntages, erster := ⟨2026, 11, 21⟩ } : Vignette).klebevignetteZulaessig .wortlaut = true) ∧
    ((jahresvignette 2025).klebevignetteZulaessig .beginn = true ∧
      (jahresvignette 2025).klebevignetteZulaessig .wortlaut = true) ∧
    ((jahresvignette 2027).klebevignetteZulaessig .beginn = false ∧
      (jahresvignette 2027).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).klebevignetteZulaessig .beginn = false ∧
      ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).klebevignetteZulaessig .wortlaut = false) ∧
    (({ typ := .eintages, erster := ⟨2026, 11, 30⟩ } : Vignette).klebevignetteZulaessig .beginn = false ∧
      ({ typ := .eintages, erster := ⟨2026, 11, 30⟩ } : Vignette).klebevignetteZulaessig .wortlaut = false) := by
  decide

/-- Nicht-Leerheit der Annahmen der Sätze `lesarten_weichen_ab_gdw`, `lesarten_gleich_sonst`, `wortlaut_strenger`
    und `erfasst_wortlaut_iff`: Die Jahresvignette 2026 erfüllt die Annahmen von `lesarten_weichen_ab_gdw`
    (keine Eintagesvignette, erster Gültigkeitstag nicht nach dem letzten); `lesarten_gleich_sonst` (Annahme `hk`:
    Fall der Abweichung ausgeschlossen) wird von der Zweimonatsvignette ab 30. September 2026 und `wortlaut_strenger`
    (Annahme `hz`: im Wortlaut zulässig) von derselben Vignette erfüllt. -/
example : (jahresvignette 2026).klebevignetteZulaessig .beginn ≠
    (jahresvignette 2026).klebevignetteZulaessig .wortlaut :=
  (lesarten_weichen_ab_gdw (jahresvignette 2026) (by decide) (by decide)).2 (by decide)

example : LesartAb.wortlaut.erfasst (tagNr 2026 12 1) (jahresvignette 2026) = true :=
  (erfasst_wortlaut_iff (tagNr 2026 12 1) (jahresvignette 2026) (by decide)).2
    ⟨tagNr 2026 12 1, Nat.le_refl _, by decide⟩

example : ({ typ := .zweimonats, erster := ⟨2026, 9, 30⟩ } : Vignette).klebevignetteZulaessig .beginn =
    ({ typ := .zweimonats, erster := ⟨2026, 9, 30⟩ } : Vignette).klebevignetteZulaessig .wortlaut :=
  lesarten_gleich_sonst _ (by decide) (by decide)

example : ({ typ := .zweimonats, erster := ⟨2026, 9, 30⟩ } : Vignette).klebevignetteZulaessig .beginn = true :=
  wortlaut_strenger _ (by decide) (by decide)

/-- Die Voreinstellung ist die Beginn-Lesart (Wertung, siehe `LesartAb.beginn`). -/
theorem voreinstellung_ist_beginn (v : Vignette) :
    v.klebevignetteZulaessig = v.klebevignetteZulaessig .beginn := rfl

/-- Befund: Die Beginn-Lesart ergibt genau die Angaben der Mautordnung (Version 89, Punkt 1.5.1 bis 1.5.3): Die
    letzte Klebe-Jahresvignette (2026) berechtigt bis 31. Jänner 2027, die letzte Klebe-Zweimonatsvignette (erster
    Gültigkeitstag 30. November 2026) bis 30. Jänner 2027, die letzte Klebe-Zehntagesvignette bis 9. Dezember
    2026; mit erstem Gültigkeitstag 1. Dezember 2026 gibt es keine mehr. Die Zahlen der Mautordnung sind hier als
    Zahlen angeschrieben, die Mautordnung selbst steht nicht im RIS. -/
theorem mautordnung_punkt_1_5 :
    (jahresvignette 2026).letzterTag = tagNr 2027 1 31 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 11, 30⟩ } : Vignette).letzterTag = tagNr 2027 1 30 ∧
    ({ typ := .zehntages, erster := ⟨2026, 11, 30⟩ } : Vignette).letzterTag = tagNr 2026 12 9 ∧
    (jahresvignette 2026).klebevignetteZulaessig = true ∧
    ({ typ := .zweimonats, erster := ⟨2026, 11, 30⟩ } : Vignette).klebevignetteZulaessig = true ∧
    ({ typ := .zehntages, erster := ⟨2026, 11, 30⟩ } : Vignette).klebevignetteZulaessig = true ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 1⟩ } : Vignette).klebevignetteZulaessig = false ∧
    ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).klebevignetteZulaessig = false := by
  decide

/-- Beispiel (Issue 78): Die Klebe-Jahresvignette 2026 berechtigt am 31. Jänner 2027 noch, am 1. Februar 2027 nicht
    mehr; das gilt unabhängig von der Lesart, weil `gueltigAm` nur § 11 Abs 1 abbildet. Die Lesarten unterscheiden
    sich bei der Frage, ob sie als Klebevignette ausgegeben sein darf: Beginn-Lesart ja (Punkt 1.5.1 der
    Mautordnung), Wortlaut nein (sie berechtigt am 1. Dezember 2026 noch, `LesartAb.wortlaut`). -/
example :
    (jahresvignette 2026).gueltigAm (tagNr 2027 1 31) = true ∧
    (jahresvignette 2026).gueltigAm (tagNr 2027 2 1) = false ∧
    (jahresvignette 2026).klebevignetteZulaessig .beginn = true ∧
    (jahresvignette 2026).klebevignetteZulaessig .wortlaut = false := by
  decide

/-- Befund: Jede Vignette gilt an ihrem ersten Gültigkeitstag. -/
theorem gilt_am_ersten_tag (v : Vignette) (h : v.erster.toTag ≤ v.letzterTag) :
    v.gueltigAm v.erster.toTag = true := by
  simp [Vignette.gueltigAm, h]

/-! ## An wie vielen Tagen jede Vignette berechtigt (§ 11 Abs 1)

Die meisten Sätze dieses Abschnitts setzen einen gültigen ersten Gültigkeitstag ab dem Jahr 1600 voraus (Annahmen `hd`
und `h1600`; die Sätze verlangen diese Schranke), die Sätze zur Jahresvignette ein
Kalenderjahr ab 2001. Sie beweisen die Annahme `erster ≤ letzterTag` der Sätze zu `LesartAb` allgemein
(`erster_le_letzter`) und zählen die Kalendertage, an denen eine Vignette zur Benützung berechtigt (`Vignette.tage`).
Bei der Jahresvignette ist das nicht ihre „Gültigkeitsdauer“ im Sinn von § 11 Abs 5 Satz 2 (`NOR40272738`: „Gültigkeitsdauer (Abs. 1
erster Satz)“, das Kalenderjahr), sondern das Kalenderjahr samt Dezember des Vorjahres und Jänner des Folgejahres.
Gezählt wird ab dem ersten Gültigkeitstag als ganzem Tag; wann eine gekaufte digitale Vignette wirksam wird, ist nicht
modelliert (`## Nicht modelliert`). -/

/-- Zahl der Kalendertage, an denen die Vignette zur Benützung berechtigt, der erste und der letzte Gültigkeitstag
    mitgezählt (§ 11 Abs 1, `NOR40272738`; bei der Zweimonatsvignette endet die Gültigkeit nach Satz 3 und 4 „mit Ablauf“ des letzten
    Tages). -/
def Vignette.tage (v : Vignette) : Nat := v.letzterTag + 1 - v.erster.toTag

/-- **Der erste Gültigkeitstag liegt nie nach dem letzten**, für jede Vignette mit gültigem ersten Gültigkeitstag ab
    dem Jahr 2000. Das ist die Annahme `h` der Sätze `erfasst_wortlaut_iff`, `lesarten_weichen_ab_gdw`,
    `lesarten_gleich_sonst`, `wortlaut_strenger`, `bruecke_zwei_preise` und `gilt_am_ersten_tag`; sie folgt aus
    § 11 Abs 1, wie das Modell ihn umsetzt (`Vignette.letzterTag`). Bei der Zweimonatsvignette trägt es
    `Grundlagen.Datum.monate_laenge` (zwei Monate sind mindestens 59 Tage). -/
theorem erster_le_letzter (v : Vignette) (hd : v.erster.gueltig = true) (h1600 : 1600 ≤ v.erster.jahr) :
    v.erster.toTag ≤ v.letzterTag := by
  obtain ⟨typ, d⟩ := v
  simp only at hd h1600
  cases typ with
  | jahres =>
    have hl := Grundlagen.Datum.tageImJahr_le d hd
    have h1 := Grundlagen.Datum.tageVorJahr_succ d.jahr h1600
    have h2 := Grundlagen.Datum.tageVorJahr_succ (d.jahr + 1) (by omega)
    have hm : Grundlagen.Datum.tageVorMonat (d.jahr + 2) 1 = 0 := by simp [Grundlagen.Datum.tageVorMonat]
    have e1 : 365 ≤ (if Grundlagen.Datum.schaltjahr d.jahr then 366 else 365) := by split <;> omega
    have e2 : 365 ≤ (if Grundlagen.Datum.schaltjahr (d.jahr + 1) then 366 else 365) := by split <;> omega
    rw [show d.jahr + 1 + 1 = d.jahr + 2 by omega] at h2
    have hl' : Grundlagen.Datum.tageVorMonat d.jahr d.monat + d.tag ≤ 366 := by split at hl <;> omega
    simp only [Vignette.letzterTag, tagNr, Datum.toTag, Grundlagen.Datum.toTag, hm]
    show (_ : Nat) ≤ _
    omega
  | zweimonats =>
    have h := Grundlagen.Datum.monate_laenge d 2 hd h1600
    simp only [Vignette.letzterTag, Datum.toTag, plusMonate]
    have : Grundlagen.Datum.monateUntergrenze 2 = 59 := by decide
    dsimp only [Tag] at *
    omega
  | zehntages => simp only [Vignette.letzterTag]; dsimp only [Tag]; omega
  | eintages => simp only [Vignette.letzterTag]; dsimp only [Tag]; omega

/-- Die Annahme von `erster_le_letzter` ist nicht leer: die Zweimonatsvignette ab 31. Dezember 2026 (endet mit Ablauf des
    28. Februar 2027) und die Jahresvignette 2027. -/
example : ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).erster.toTag ≤
      ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag ∧
    (jahresvignette 2027).erster.toTag ≤ (jahresvignette 2027).letzterTag :=
  ⟨erster_le_letzter _ (by decide) (by decide), erster_le_letzter _ (by decide) (by decide)⟩

/-- Die Vignette berechtigt an genau `tage` aufeinanderfolgenden Kalendertagen, beginnend mit dem ersten
    Gültigkeitstag, für jede Vignette. **Ausgewiesen:** Das folgt unmittelbar aus den Definitionen `Vignette.gueltigAm`
    und `Vignette.tage`; der Satz verbindet nur die Zahl `tage` mit `gueltigAm`. -/
theorem gueltigAm_iff_tage (v : Vignette) (t : Tag) :
    v.gueltigAm t = true ↔ v.erster.toTag ≤ t ∧ t < v.erster.toTag + v.tage := by
  simp only [Vignette.gueltigAm, Vignette.tage, Bool.and_eq_true, decide_eq_true_eq]
  dsimp only [Tag] at *
  omega

/-- Beispiel zu `gueltigAm_iff_tage`: Die Zehntagesvignette ab 1. Dezember 2026 berechtigt am 10. Dezember (Tag 10 von
    10), am 11. Dezember nicht mehr. -/
example : ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 10) = true ∧
    ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 11) = false :=
  ⟨(gueltigAm_iff_tage _ _).2 (by decide),
    Bool.eq_false_iff.2 fun h => absurd ((gueltigAm_iff_tage _ _).1 h).2 (by decide)⟩

/-- Zehntages- und Eintagesvignette: 10 und 1 Kalendertag, für jeden ersten Gültigkeitstag. **Ausgewiesen:** Das
    folgt unmittelbar aus der Definition `Vignette.letzterTag` (erster Tag plus 9, erster Tag selbst), die § 11 Abs 1
    Satz 5 und 6 (`NOR40272738`: „während zehn aufeinanderfolgender Kalendertage“, „Gültigkeit von einem Kalendertag“) umsetzt. -/
theorem tage_zehntages_eintages (d : Datum) :
    ({ typ := .zehntages, erster := d } : Vignette).tage = 10 ∧
    ({ typ := .eintages, erster := d } : Vignette).tage = 1 := by
  simp only [Vignette.tage, Vignette.letzterTag]
  omega

/-- Beispiel zu `tage_zehntages_eintages`: die Zehntagesvignette ab 1. Dezember 2026 und die Eintagesvignette am
    5. Dezember 2026. -/
example : ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).tage = 10 ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 5⟩ } : Vignette).tage = 1 :=
  ⟨(tage_zehntages_eintages _).1, (tage_zehntages_eintages _).2⟩

/-- **Die Zweimonatsvignette berechtigt an 60 bis 63 Kalendertagen**, für jeden gültigen ersten Gültigkeitstag ab
    2000. Sie endet nach § 11 Abs 1 Satz 3 und 4 (`NOR40272738`) mit Ablauf des Tages mit demselben Tagesdatum im zweiten Monat (fehlt
    er, des Monatsletzten), das ist `plusMonate d 2`, 59 bis 62 Tage nach dem ersten Gültigkeitstag
    (`Grundlagen.Datum.monate_laenge`); mit dem ersten Tag mitgezählt sind es 60 bis 63 Tage. Beide Grenzen werden
    erreicht (`tage_zweimonats_grenzen`). Dass der Tag mit demselben Tagesdatum selbst noch gilt, steht im Wortlaut
    („mit Ablauf jenes Tages“); dass der erste Gültigkeitstag ganz mitzählt, ist die Annahme von `gueltigAm` (wann eine
    gekaufte digitale Vignette wirksam wird, ist nicht modelliert, siehe Dateikopf). -/
theorem tage_zweimonats (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    60 ≤ ({ typ := .zweimonats, erster := d } : Vignette).tage ∧
    ({ typ := .zweimonats, erster := d } : Vignette).tage ≤ 63 := by
  have h := Grundlagen.Datum.monate_laenge d 2 hd h1600
  have hu : Grundlagen.Datum.monateUntergrenze 2 = 59 := by decide
  have ho : Grundlagen.Datum.monateObergrenze 2 = 62 := by decide
  simp only [Vignette.tage, Vignette.letzterTag, Datum.toTag, plusMonate]
  omega

/-- Beide Grenzen von `tage_zweimonats` werden erreicht: ab 31. Dezember 2026 bis 28. Februar 2027 sind es 60 Tage (der
    31. fehlt im Februar, Satz 4), ab 1. Juli 2027 bis 1. September 2027 sind es 63 (Juli und August haben je 31
    Tage), ebenso ab 1. Dezember 2026 bis 1. Februar 2027. Im Schaltjahr gilt die ab 31. Dezember 2027 bis
    29. Februar 2028, 61 Tage. -/
theorem tage_zweimonats_grenzen :
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).tage = 60 ∧
    ({ typ := .zweimonats, erster := ⟨2027, 7, 1⟩ } : Vignette).letzterTag = tagNr 2027 9 1 ∧
    ({ typ := .zweimonats, erster := ⟨2027, 7, 1⟩ } : Vignette).tage = 63 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 1⟩ } : Vignette).letzterTag = tagNr 2027 2 1 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 1⟩ } : Vignette).tage = 63 ∧
    ({ typ := .zweimonats, erster := ⟨2027, 12, 31⟩ } : Vignette).letzterTag = tagNr 2028 2 29 ∧
    ({ typ := .zweimonats, erster := ⟨2027, 12, 31⟩ } : Vignette).tage = 61 := by
  decide

/-- Beispiel zu `tage_zweimonats`: Die Zweimonatsvignette ab 1. Oktober 2026 (bis 1. Dezember 2026) liegt zwischen den
    Grenzen. -/
example : 60 ≤ ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).tage ∧
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).tage ≤ 63 :=
  tage_zweimonats _ (by decide) (by decide)

/-- **Ein späterer Beginn ergibt nie ein früheres Ende der Zweimonatsvignette** (für gültige erste Gültigkeitstage ab
    2000, `Grundlagen.Datum.plusMonate_mono`), aber wegen Satz 4 (fehlt der Tag im zweiten Monat, endet sie mit dem
    Monatsletzten) nicht immer ein späteres: siehe `zweimonats_gleiches_ende`. -/
theorem zweimonats_ende_monoton (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (h1600 : 1600 ≤ a.jahr)
    (hle : Grundlagen.Datum.le a b = true) :
    ({ typ := .zweimonats, erster := a } : Vignette).letzterTag ≤
      ({ typ := .zweimonats, erster := b } : Vignette).letzterTag :=
  Grundlagen.Datum.plusMonate_mono a b 2 ha hb h1600 hle

/-- **Befund: Wer die Zweimonatsvignette am 29., 30. oder 31. Dezember 2026 beginnen lässt, hat dasselbe Ende**, den
    28. Februar 2027 (Satz 4: der 29., 30. und 31. fehlen im Februar 2027), und damit 62, 61 oder 60 Tage. Wer am
    28. Dezember beginnt, endet ebenfalls am 28. Februar (Satz 3), mit 63 Tagen. Allgemein: `zweimonats_klemmung`. -/
theorem zweimonats_gleiches_ende :
    ({ typ := .zweimonats, erster := ⟨2026, 12, 28⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 29⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 30⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 28⟩ } : Vignette).tage = 63 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 29⟩ } : Vignette).tage = 62 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 30⟩ } : Vignette).tage = 61 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).tage = 60 := by
  decide

/-- **Satz 4 für jeden Beginn:** Fehlt das Tagesdatum des ersten Gültigkeitstags `d` im zweiten Monat (es ist größer als
    dessen Länge `L`), endet die Zweimonatsvignette ab `d` am selben Tag wie die ab dem `L`-ten desselben Monats, also wie
    eine, die früher beginnt; wer in den letzten Tagen eines Monats beginnt, dessen übernächster Monat kürzer ist, verliert
    daher Tage gegenüber dem `L`-ten. Gilt für jedes `d` (Jahr und Monat des Endes hängen nicht vom Tag ab, der Tag des
    Endes ist nach der Klemmregel `L`). -/
theorem zweimonats_klemmung (d : Datum)
    (h : Grundlagen.Datum.tageImMonat (plusMonate d 2).jahr (plusMonate d 2).monat < d.tag) :
    ({ typ := .zweimonats, erster := d } : Vignette).letzterTag =
      ({ typ := .zweimonats,
         erster := { d with tag := Grundlagen.Datum.tageImMonat (plusMonate d 2).jahr (plusMonate d 2).monat } } :
        Vignette).letzterTag := by
  simp only [plusMonate, Grundlagen.Datum.plusMonate] at h
  simp only [Vignette.letzterTag, plusMonate, Grundlagen.Datum.plusMonate, Nat.min_self]
  rw [Nat.min_eq_right (Nat.le_of_lt h)]

/-- Beispiel zu `zweimonats_klemmung`: ab 31. Juli 2027 endet die Zweimonatsvignette wie die ab 30. Juli 2027, am
    30. September 2027 (der 31. fehlt im September). -/
example : ({ typ := .zweimonats, erster := ⟨2027, 7, 31⟩ } : Vignette).letzterTag =
    ({ typ := .zweimonats, erster := ⟨2027, 7, 30⟩ } : Vignette).letzterTag ∧
    ({ typ := .zweimonats, erster := ⟨2027, 7, 30⟩ } : Vignette).letzterTag = tagNr 2027 9 30 :=
  ⟨zweimonats_klemmung ⟨2027, 7, 31⟩ (by decide), by decide⟩

/-- Beispiel zu `zweimonats_ende_monoton`: Der Beginn am 30. Dezember 2026 endet nicht später als der am 31. Dezember
    (beide am 28. Februar 2027). -/
example : ({ typ := .zweimonats, erster := ⟨2026, 12, 30⟩ } : Vignette).letzterTag ≤
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag :=
  zweimonats_ende_monoton _ _ (by decide) (by decide) (by decide) (by decide)

/-- **Die Jahresvignette für das Kalenderjahr `k` berechtigt an 427 Kalendertagen, im Schaltjahr an 428**, für jedes
    Kalenderjahr ab 2001: vom 1. Dezember des Vorjahres bis 31. Jänner des Folgejahres (§ 11 Abs 1 Satz 1, `NOR40272738`: „auch im
    Dezember des Vorjahres und im Jänner des Folgejahres“), also 31 + 365 (oder 366) + 31 Tage. Das Vorjahr und das
    Folgejahr zählen nur mit Dezember und Jänner und damit ohne Februar; ein Schalttag zählt nur, wenn `k` selbst ein
    Schaltjahr ist. -/
theorem tage_jahresvignette (k : Nat) (hk : 2001 ≤ k) :
    (jahresvignette k).tage = 427 + (if Grundlagen.Datum.schaltjahr k then 1 else 0) := by
  have h1 := Grundlagen.Datum.tageVorJahr_succ (k - 1) (by omega)
  have h2 := Grundlagen.Datum.tageVorJahr_succ k (by omega)
  rw [show k - 1 + 1 = k by omega] at h1
  have hm : Grundlagen.Datum.tageVorMonat (k + 1) 1 = 0 := by simp [Grundlagen.Datum.tageVorMonat]
  have hd := Grundlagen.Datum.tageVorMonat_dezember (k - 1)
  simp only [Vignette.tage, Vignette.letzterTag, jahresvignette, tagNr, Datum.toTag, Grundlagen.Datum.toTag]
  rw [show k - 1 + 2 = k + 1 by omega, hm]
  cases hs : Grundlagen.Datum.schaltjahr k <;> cases hs' : Grundlagen.Datum.schaltjahr (k - 1) <;>
    simp only [hs, hs', Bool.false_eq_true, ↓reduceIte] at h1 h2 hd ⊢
  all_goals (show (_ : Nat) = _; omega)

/-- Beispiele zu `tage_jahresvignette`: Die Jahresvignette 2027 (1. Dezember 2026 bis 31. Jänner 2028) berechtigt an 427
    Tagen, die für 2028 (1. Dezember 2027 bis 31. Jänner 2029, mit dem 29. Februar 2028) an 428; die für 2100 (kein
    Schaltjahr) an 427. -/
example : (jahresvignette 2027).tage = 427 ∧ (jahresvignette 2028).tage = 428 := by decide

example : (jahresvignette 2028).tage = 428 := by
  rw [tage_jahresvignette 2028 (by decide)]; decide

example : (jahresvignette 2100).tage = 427 := by
  rw [tage_jahresvignette 2100 (by decide)]; decide

/-- **Befund: Die Lesarten der Formel „ab dem 1. Dezember 2026“ weichen genau bei den Vignetten ab, die vor dem 1.
    Dezember 2026 beginnen und an diesem Tag oder später noch gelten**, für jede Zehntages-, Zweimonats- oder
    Jahresvignette mit gültigem ersten Gültigkeitstag ab 1600, ohne die Annahme `h` von `lesarten_weichen_ab_gdw`
    (sie folgt aus `erster_le_letzter`). -/
theorem lesarten_weichen_ab_gdw_gueltig (v : Vignette) (hn : v.typ ≠ .eintages) (hd : v.erster.gueltig = true)
    (h1600 : 1600 ≤ v.erster.jahr) :
    v.klebevignetteZulaessig .beginn ≠ v.klebevignetteZulaessig .wortlaut ↔
      (v.erster.toTag < tagNr 2026 12 1 ∧ tagNr 2026 12 1 ≤ v.letzterTag) :=
  lesarten_weichen_ab_gdw v hn (erster_le_letzter v hd h1600)

/-- **Befund: Der Wortlaut ist für jede Vignette mit gültigem ersten Gültigkeitstag ab 1600 strenger** als die
    Beginn-Lesart (`wortlaut_strenger` ohne die Annahme `h`). -/
theorem wortlaut_strenger_gueltig (v : Vignette) (hd : v.erster.gueltig = true) (h1600 : 1600 ≤ v.erster.jahr)
    (hz : v.klebevignetteZulaessig .wortlaut = true) : v.klebevignetteZulaessig .beginn = true :=
  wortlaut_strenger v (erster_le_letzter v hd h1600) hz

/-- Beispiele zu `lesarten_weichen_ab_gdw_gueltig` und `wortlaut_strenger_gueltig`: Die Zweimonatsvignette ab
    15. November 2026 fällt unter den Unterschied (Beginn-Lesart Klebevignette zulässig, Wortlaut nicht), die ab
    30. September 2026 ist in beiden Lesarten als Klebevignette zulässig. -/
example : ({ typ := .zweimonats, erster := ⟨2026, 11, 15⟩ } : Vignette).klebevignetteZulaessig .beginn ≠
    ({ typ := .zweimonats, erster := ⟨2026, 11, 15⟩ } : Vignette).klebevignetteZulaessig .wortlaut :=
  (lesarten_weichen_ab_gdw_gueltig _ (by decide) (by decide) (by decide)).2 (by decide)

example : ({ typ := .zweimonats, erster := ⟨2026, 9, 30⟩ } : Vignette).klebevignetteZulaessig .beginn = true :=
  wortlaut_strenger_gueltig _ (by decide) (by decide) (by decide)

/-! ## Preise (§ 12) -/

/-- Auf volle zehn Cent abrunden. -/
def abrunden10 (cent : Nat) : Nat := cent / 10 * 10

/-- Die Preisgrundlage: Preis der Jahresvignette für mehrspurige Kraftfahrzeuge bis 3,5 Tonnen in Cent
    samt Umsatzsteuer. Er wird jährlich per Verordnung angepasst (§ 12 Abs 5) und ist deshalb ein
    Parameter. -/
structure Preise where
  /-- Jahrespreis für mehrspurige Kraftfahrzeuge bis 3,5 Tonnen in Cent. -/
  jahrMehrspurig : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Z 2, Abs 3: Preis für mehrspurige Kraftfahrzeuge bis 3,5 Tonnen in Cent. Zweimonats 30 vH,
    Zehntages 12 vH und Eintages 9 vH des Jahrespreises, jeweils auf zehn Cent abgerundet. -/
def preisMehrspurig (p : Preise) : Typ → Nat
  | .jahres => p.jahrMehrspurig
  | .zweimonats => abrunden10 (p.jahrMehrspurig * 30 / 100)
  | .zehntages => abrunden10 (p.jahrMehrspurig * 12 / 100)
  | .eintages => abrunden10 (p.jahrMehrspurig * 9 / 100)

/-- § 12 Abs 2 bis 4: Preis der Vignette in Cent. Einspurige 40 vH des Preises für mehrspurige, jeweils
    auf zehn Cent abgerundet. -/
def preis (p : Preise) (spur : Spurigkeit) (t : Typ) : Nat :=
  match spur with
  | .mehrspurig => preisMehrspurig p t
  | .einspurig => abrunden10 (preisMehrspurig p t * 40 / 100)

/-- Die Preisgrundlage aus § 12 Abs 2 Z 2 BStMG (96,40 Euro; gilt für 2024). -/
def preise2024 : Preise := ⟨9640⟩

/-- Befund: Aus den 96,40 Euro folgen mit Abs 3 und 4 die Preise 38,50 Euro (einspurig, wie in Abs 2 Z 1),
    28,90, 11,50 und 8,60 Euro für Zweimonats-, Zehntages- und Eintagesvignette (mehrspurig). -/
theorem preise_2024 :
    preis preise2024 .mehrspurig .jahres = 9640 ∧ preis preise2024 .einspurig .jahres = 3850 ∧
    preis preise2024 .mehrspurig .zweimonats = 2890 ∧ preis preise2024 .mehrspurig .zehntages = 1150 ∧
    preis preise2024 .mehrspurig .eintages = 860 ∧ preis preise2024 .einspurig .zweimonats = 1150 := by
  decide

/-- Die Preise der Vignettenpreisverordnung 2025 (BGBl. II Nr. 225/2025, § 1: 106,80 Euro mehrspurig, für
    Vignetten ab 1. Dezember 2025). Die Verordnung ist seit 29. Dezember 2026 außer Kraft (§ 33 Abs 20), ihre Preise
    gelten nach § 12 Abs 6 für bis zum 31. Dezember 2026 erworbene Vignetten weiter. -/
def preise2025 : Preise := ⟨10680⟩

/-- Befund: Aus den 106,80 Euro folgen mit Abs 3 und 4 genau die Preise der §§ 1 bis 4 der Verordnung:
    mehrspurig 106,80 / 32,00 / 12,80 / 9,60 Euro, einspurig 42,70 / 12,80 / 5,10 / 3,80 Euro. -/
theorem preise_vpv_2025 :
    preis preise2025 .mehrspurig .jahres = 10680 ∧ preis preise2025 .mehrspurig .zweimonats = 3200 ∧
    preis preise2025 .mehrspurig .zehntages = 1280 ∧ preis preise2025 .mehrspurig .eintages = 960 ∧
    preis preise2025 .einspurig .jahres = 4270 ∧ preis preise2025 .einspurig .zweimonats = 1280 ∧
    preis preise2025 .einspurig .zehntages = 510 ∧ preis preise2025 .einspurig .eintages = 380 := by
  decide

/-- § 12 Abs 6 in Verbindung mit Abs 5 dritter Satz: der um 2 vH erhöhte Jahrespreis, kaufmännisch auf volle zehn Cent
    gerundet; die übrigen Preise folgen daraus über `preis` (Abs 5 vierter und fünfter Satz). -/
def erhoehtUm2 (p : Preise) : Preise := ⟨(p.jahrMehrspurig * 102 + 500) / 1000 * 10⟩

/-- Die Preise für Vignetten, die ab 1. Jänner 2027 erworben werden. -/
def preise2027 : Preise := erhoehtUm2 preise2025

/-- Befund: ab 1. Jänner 2027 erworben: mehrspurig 108,90 / 32,60 / 13,00 / 9,80 Euro, einspurig 43,50 / 13,00 / 5,20 /
    3,90 Euro. -/
theorem preise_2027 :
    preis preise2027 .mehrspurig .jahres = 10890 ∧ preis preise2027 .mehrspurig .zweimonats = 3260 ∧
    preis preise2027 .mehrspurig .zehntages = 1300 ∧ preis preise2027 .mehrspurig .eintages = 980 ∧
    preis preise2027 .einspurig .jahres = 4350 ∧ preis preise2027 .einspurig .zweimonats = 1300 ∧
    preis preise2027 .einspurig .zehntages = 520 ∧ preis preise2027 .einspurig .eintages = 390 := by
  decide

/-- Die Preisgrundlage nach dem Tag des Erwerbs (§ 12 Abs 6). Keine (`none`) für Vignetten, die schon vor dem
    1. Dezember 2025 berechtigen (frühere Verordnungen, nicht modelliert), für Erwerbe ab 2028 und für Vignetten, deren
    erster Gültigkeitstag ab dem 1. Dezember 2027 liegt und die 2027 erworben werden (dafür ist nach Abs 5 eine
    Verordnung vorgesehen). -/
def preisgrundlage (erworben : Datum) (v : Vignette) : Option Preise :=
  if Grundlagen.Datum.lt v.erster ⟨2025, 12, 1⟩ then none
  else if Grundlagen.Datum.lt erworben ⟨2027, 1, 1⟩ then some preise2025
  else if Grundlagen.Datum.lt erworben ⟨2028, 1, 1⟩ && Grundlagen.Datum.lt v.erster ⟨2027, 12, 1⟩ then some preise2027
  else none

/-- Befund: Es zählt der Tag des Erwerbs: Die Jahresvignette 2027 kostet am 31. Dezember 2026 gekauft 106,80 Euro, am
    1. Jänner 2027 gekauft 108,90 Euro. Die Grenzen der übrigen Fälle. -/
theorem preisgrundlage_grenzen :
    preisgrundlage ⟨2026, 12, 31⟩ (jahresvignette 2027) = some preise2025 ∧
    preisgrundlage ⟨2027, 1, 1⟩ (jahresvignette 2027) = some preise2027 ∧
    preisgrundlage ⟨2027, 12, 31⟩ ⟨.zehntages, ⟨2027, 11, 30⟩⟩ = some preise2027 ∧
    preisgrundlage ⟨2027, 12, 31⟩ ⟨.zehntages, ⟨2027, 12, 1⟩⟩ = none ∧
    preisgrundlage ⟨2028, 1, 1⟩ ⟨.zehntages, ⟨2027, 11, 30⟩⟩ = none ∧
    preisgrundlage ⟨2025, 12, 1⟩ ⟨.eintages, ⟨2025, 11, 30⟩⟩ = none ∧
    preisgrundlage ⟨2025, 11, 20⟩ ⟨.eintages, ⟨2025, 12, 1⟩⟩ = some preise2025 ∧
    erhoehtUm2 ⟨250⟩ = ⟨260⟩ ∧ erhoehtUm2 ⟨299⟩ = ⟨300⟩ := by
  decide

/-- Befund: Ein höherer Jahrespreis macht keine Vignette billiger. -/
theorem preis_monoton (p q : Preise) (h : p.jahrMehrspurig ≤ q.jahrMehrspurig) (s : Spurigkeit)
    (t : Typ) : preis p s t ≤ preis q s t := by
  have hm : preisMehrspurig p t ≤ preisMehrspurig q t := by
    cases t <;> simp only [preisMehrspurig, abrunden10] <;> omega
  cases s
  · simp only [preis]
    generalize preisMehrspurig p t = x at hm ⊢
    generalize preisMehrspurig q t = y at hm ⊢
    simp only [abrunden10]
    omega
  · exact hm

/-- Befund: Je kürzer die Vignette, desto billiger (Eintages ≤ Zehntages ≤ Zweimonats ≤ Jahres), für
    jeden Jahrespreis und beide Spurigkeiten. -/
theorem kuerzere_vignette_nie_teurer (p : Preise) (s : Spurigkeit) :
    preis p s .eintages ≤ preis p s .zehntages ∧ preis p s .zehntages ≤ preis p s .zweimonats ∧
    preis p s .zweimonats ≤ preis p s .jahres := by
  have h1 : preisMehrspurig p .eintages ≤ preisMehrspurig p .zehntages ∧
      preisMehrspurig p .zehntages ≤ preisMehrspurig p .zweimonats ∧
      preisMehrspurig p .zweimonats ≤ preisMehrspurig p .jahres := by
    simp only [preisMehrspurig, abrunden10]
    omega
  obtain ⟨a, b, c⟩ := h1
  cases s
  · simp only [preis]
    simp only [abrunden10]
    omega
  · exact ⟨a, b, c⟩

/-! ## Dieselbe Formel in den Preisnormen (§ 12 Abs 5 BStMG, Vignettenpreisverordnungen)

In den Preisnormen steht dieselbe Formel („die ab dem 1. Dezember … zur Benützung berechtigen“) als Beginn
der neuen Preise. Die folgenden Sätze zeigen, was die beiden Lesarten dort bedeuten. Sie sagen nichts darüber,
wie § 11 Abs 2 Satz 2 BStMG auszulegen ist; dass dieselbe Formel dort dasselbe meint, ist ein Schluss aus dem
Wortlaut (Auslegung), keine Entscheidung. -/

/-- Stichtag der Formel in § 6 Abs 3 der Vignettenpreisverordnung 2024 (BGBl. II Nr. 307/2024, `NOR40266259`):
    „Die §§ 2 bis 4 gelten für Vignetten, die ab dem 1. Dezember 2024 zur Straßenbenützung berechtigen.“ -/
def stichtagVpv2024 : Tag := tagNr 2024 12 1

/-- Stichtag der Formel in § 6 Abs 2 der Vignettenpreisverordnung 2025 (BGBl. II Nr. 225/2025, `NOR40272309`):
    „Die §§ 1 bis 4 gelten für Vignetten, die ab dem 1. Dezember 2025 zur Benützung der Mautstrecken
    berechtigen.“ Diese Verordnung ist seit 23. Oktober 2025 in Kraft, die von 2024 bis Ablauf des 30. November
    2025 (§ 6 Abs 3 der Verordnung von 2025). -/
def stichtagVpv2025 : Tag := tagNr 2025 12 1

/-- Befund: Zwei Preisverordnungen mit aufeinanderfolgenden Stichtagen `d1 ≤ d2` und eine Vignette, die zwischen
    den Stichtagen beginnt (`d1 ≤ erster < d2`) und über den zweiten hinaus gilt (`d2 ≤ letzter`). Nach dem
    Wortlaut „berechtigen ab“ fällt sie unter beide Formeln, also unter zwei Preise zugleich. Nach der
    Beginn-Lesart fällt sie nur unter die erste. (Eine Vignette, die erst am zweiten Stichtag oder später beginnt,
    erfasst die ältere Formel dagegen in beiden Lesarten mit, solange sie nach oben nicht begrenzt ist; das
    löst die spätere Verordnung durch das Außerkrafttreten der älteren, § 6 Abs 3 der Verordnung von 2025.) -/
theorem bruecke_zwei_preise (d1 d2 : Tag) (v : Vignette) (h : v.erster.toTag ≤ v.letzterTag)
    (h1 : d1 ≤ v.erster.toTag) (h2 : v.erster.toTag < d2) (h3 : d2 ≤ v.letzterTag) :
    (LesartAb.wortlaut.erfasst d1 v = true ∧ LesartAb.wortlaut.erfasst d2 v = true) ∧
    (LesartAb.beginn.erfasst d1 v = true ∧ LesartAb.beginn.erfasst d2 v = false) := by
  simp only [LesartAb.erfasst, decide_eq_true_eq, decide_eq_false_iff_not]
  refine ⟨⟨Nat.le_trans h1 h, h3⟩, h1, ?_⟩
  exact Nat.not_le_of_lt h2

/-- Nicht-Leerheit der Annahmen von `bruecke_zwei_preise`: Die Zweimonatsvignette ab 15. November 2025 liegt
    zwischen den Stichtagen der Verordnungen von 2024 und 2025 und gilt über den zweiten hinaus. -/
example : (LesartAb.wortlaut.erfasst stichtagVpv2024 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = true ∧
      LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = true) ∧
    (LesartAb.beginn.erfasst stichtagVpv2024 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = false) :=
  bruecke_zwei_preise stichtagVpv2024 stichtagVpv2025 { typ := .zweimonats, erster := ⟨2025, 11, 15⟩ }
    (by decide) (by decide) (by decide) (by decide)

/-- Der erste Tag, an dem die Vignettenpreisverordnung 2025 in Kraft war: 23. Oktober 2025 (§ 6 Abs 1: „tritt mit
    Ablauf des Tages ihrer Kundmachung in Kraft“; RIS-Fassungsliste „ab 2025-10-23“). -/
def inKraftVpv2025 : Tag := tagNr 2025 10 23

/-- Befund: Wörtlich gelesen reicht die Verordnung von 2025 auf Vignetten zurück, die schon begonnen hatten, als
    sie noch nicht in Kraft war: Die Zweimonatsvignette ab 2. Oktober 2025 (gilt bis Ablauf des 2. Dezember) und die
    Jahresvignette 2025 (erster Gültigkeitstag 1. Dezember 2024) berechtigen an einem Tag ab dem 1. Dezember 2025.
    Als Beginn gelesen erfasst die Formel keine von ihnen. -/
theorem rueckwirkung_woertlich :
    (({ typ := .zweimonats, erster := ⟨2025, 10, 2⟩ } : Vignette).erster.toTag < inKraftVpv2025 ∧
      LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zweimonats, erster := ⟨2025, 10, 2⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .zweimonats, erster := ⟨2025, 10, 2⟩ } : Vignette) = false) ∧
    ((jahresvignette 2025).erster.toTag < inKraftVpv2025 ∧
      LesartAb.wortlaut.erfasst stichtagVpv2025 (jahresvignette 2025) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 (jahresvignette 2025) = false) := by
  decide

/-- Beispiele (Nicht-Leerheit) mit den Stichtagen der Verordnungen von 2024 und 2025: Die Zweimonatsvignette
    mit erstem Gültigkeitstag 15. November 2025 (gilt bis 15. Jänner 2026) und die Zehntagesvignette ab
    25. November 2025 (bis 4. Dezember) sind in der wörtlichen Lesart unter beiden Verordnungen erfasst, in der
    Beginn-Lesart nur unter der von 2024. Die Jahresvignette 2025 (erster Gültigkeitstag 1. Dezember 2024, gilt
    bis 31. Jänner 2026) wäre wörtlich auch von § 1 der Verordnung von 2025 erfasst, obwohl ihre Gültigkeit
    schon am 1. Dezember 2024 begann (zu § 6 Abs 2 der Verordnung von 2024 siehe Dateikopf). Eine Vignette ab
    1. Dezember 2025 fällt in beiden Lesarten unter die von 2025. -/
theorem bruecke_beispiele :
    (LesartAb.wortlaut.erfasst stichtagVpv2024 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = true ∧
      LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2024 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .zweimonats, erster := ⟨2025, 11, 15⟩ } : Vignette) = false) ∧
    (LesartAb.wortlaut.erfasst stichtagVpv2024 ({ typ := .zehntages, erster := ⟨2025, 11, 25⟩ } : Vignette) = true ∧
      LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zehntages, erster := ⟨2025, 11, 25⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .zehntages, erster := ⟨2025, 11, 25⟩ } : Vignette) = false) ∧
    (LesartAb.wortlaut.erfasst stichtagVpv2025 (jahresvignette 2025) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 (jahresvignette 2025) = false) ∧
    (LesartAb.wortlaut.erfasst stichtagVpv2025 (jahresvignette 2026) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 (jahresvignette 2026) = true) ∧
    (LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zehntages, erster := ⟨2025, 11, 20⟩ } : Vignette) = false ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .zehntages, erster := ⟨2025, 11, 20⟩ } : Vignette) = false) := by
  decide

/-- Grenzbeispiele zu den Stichtagen der Preisverordnungen (beide Seiten, Review PR #888, Mutationstest): Die Zehntagesvignette
    ab 22. November 2024 gilt bis Ablauf des 1. Dezember 2024 und ist in der wörtlichen Lesart von der Formel der Verordnung von
    2024 erfasst, die ab 21. November 2024 (bis 30. November) nicht; in der Beginn-Lesart ist die Eintagesvignette am
    1. Dezember 2024 erfasst, die am 30. November 2024 nicht. Ebenso für den 1. Dezember 2025. Die Verordnung von 2025 war ab dem
    23. Oktober 2025 in Kraft: Die Zweimonatsvignette ab 22. Oktober 2025 beginnt davor, die ab 23. Oktober 2025 nicht. -/
example :
    (LesartAb.wortlaut.erfasst stichtagVpv2024 ({ typ := .zehntages, erster := ⟨2024, 11, 22⟩ } : Vignette) = true ∧
      LesartAb.wortlaut.erfasst stichtagVpv2024 ({ typ := .zehntages, erster := ⟨2024, 11, 21⟩ } : Vignette) = false ∧
      LesartAb.beginn.erfasst stichtagVpv2024 ({ typ := .eintages, erster := ⟨2024, 12, 1⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2024 ({ typ := .eintages, erster := ⟨2024, 11, 30⟩ } : Vignette) = false) ∧
    (LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zehntages, erster := ⟨2025, 11, 22⟩ } : Vignette) = true ∧
      LesartAb.wortlaut.erfasst stichtagVpv2025 ({ typ := .zehntages, erster := ⟨2025, 11, 21⟩ } : Vignette) = false ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .eintages, erster := ⟨2025, 12, 1⟩ } : Vignette) = true ∧
      LesartAb.beginn.erfasst stichtagVpv2025 ({ typ := .eintages, erster := ⟨2025, 11, 30⟩ } : Vignette) = false) ∧
    (({ typ := .zweimonats, erster := ⟨2025, 10, 22⟩ } : Vignette).erster.toTag < inKraftVpv2025 ∧
      ¬ (({ typ := .zweimonats, erster := ⟨2025, 10, 23⟩ } : Vignette).erster.toTag < inKraftVpv2025)) := by
  decide

/-- Befund: Auch die Jahres-Formel der Preisnormen (Jahresvignetten, die im Jahr X zur Benützung berechtigen;
    § 12 Abs 5 letzter Satz BStMG sagt „in dem der Erlassung der Verordnung folgenden Jahr“, § 6 Abs 2 der
    Verordnung von 2024 „im Jahr 2025“) ist wörtlich nicht eindeutig: Die Jahresvignetten 2025 (gilt bis 31. Jänner
    2026), 2026 und 2027 (gilt ab 1. Dezember 2026) berechtigen alle im Jahr 2026 an mindestens einem Tag.
    Wer die Formel dort auf eine einzige Jahresvignette bezieht, liest sie nicht als „an irgendeinem Tag“ (eine
    Auslegung; die Normen sagen es nicht ausdrücklich). -/
theorem im_jahr_formel_nicht_woertlich :
    (jahresvignette 2025).gueltigAm (tagNr 2026 1 15) = true ∧
    (jahresvignette 2026).gueltigAm (tagNr 2026 6 1) = true ∧
    (jahresvignette 2027).gueltigAm (tagNr 2026 12 15) = true := by
  decide

/-! ## Ausnahmen (§ 5 Abs 1, § 13 Abs 2) -/

/-- Allgemeine Ausnahmen von der Mautpflicht nach § 5 Abs 1 BStMG. -/
inductive Befreiung where
  /-- Blaulichtfahrzeuge (§ 5 Abs 1 Z 1 mit § 20 Abs 1 Z 4 und Abs 5 KFG, bei Abs 5 nur mit Einhaltung
      der Auflagen). -/
  | blaulicht
  /-- Heeresfahrzeuge (Z 2). -/
  | heer
  /-- PfP-SOFA-Fahrzeuge (Z 3). -/
  | pfpSofa
  /-- Fahrzeuge der Friedenssicherung (Z 4). -/
  | friedenssicherung
  deriving DecidableEq, Repr

/-- § 5 Abs 1 BStMG: Alle diese Fahrzeuge sind von der Mautpflicht ausgenommen. -/
def mautpflichtig (b : Option Befreiung) : Bool := b.isNone

/-- Voraussetzungen der kostenlosen digitalen Jahresvignette nach § 13 Abs 2 Satz 1 BStMG. -/
structure BehindertenpassAnspruch where
  /-- Wohnsitz oder gewöhnlicher Aufenthalt im Inland. -/
  inland : Bool
  /-- Behindertenpass mit Eintragung der Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel oder
      der Blindheit. -/
  eintragung : Bool
  /-- Das Fahrzeug ist auf die Person zugelassen. -/
  aufSieZugelassen : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 1 BStMG: Anspruch auf eine kostenlose digitale Jahresvignette, nur für ein
    mehrspuriges Kraftfahrzeug bis 3,5 Tonnen. Die Zurverfügungstellung selbst regelt Abs 3 (über die
    Zulassungsstelle). -/
def kostenloseVignette (a : BehindertenpassAnspruch) (f : Kfz) : Bool :=
  a.inland && a.eintragung && a.aufSieZugelassen &&
    decide (f.spurWirksam = .mehrspurig) && decide (f.gesamtmasseKg ≤ 3500)

/-- Befund: Die kostenlose Vignette gibt es nie für ein Fahrzeug, das der fahrleistungsabhängigen Maut
    unterliegt. -/
theorem kostenlos_nur_zeitabhaengig (a : BehindertenpassAnspruch) (f : Kfz)
    (h : kostenloseVignette a f = true) : mautart f = .zeitabhaengig := by
  simp only [kostenloseVignette, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨_, hs⟩, hm⟩ := h
  simp [mautart, hs]
  omega

/-- Beispiele: Anspruch und kein Anspruch (zu schwer; Fahrzeug nicht auf die Person zugelassen). -/
example :
    kostenloseVignette ⟨true, true, true⟩ { spur := .mehrspurig, gesamtmasseKg := 1800 } = true ∧
    kostenloseVignette ⟨true, true, true⟩ { spur := .mehrspurig, gesamtmasseKg := 3600 } = false ∧
    kostenloseVignette ⟨true, true, false⟩ { spur := .mehrspurig, gesamtmasseKg := 1800 } = false ∧
    mautpflichtig (some .heer) = false ∧ mautpflichtig none = true := by
  decide

/-- Grenzbeispiel zu `kostenloseVignette` (Review PR #888, Mutationstest): Ein mehrspuriges Fahrzeug mit genau 3 500 kg
    („bis 3,5 Tonnen“) hat Anspruch, eines mit 3 501 kg nicht. -/
example :
    kostenloseVignette ⟨true, true, true⟩ { spur := .mehrspurig, gesamtmasseKg := 3500 } = true ∧
    kostenloseVignette ⟨true, true, true⟩ { spur := .mehrspurig, gesamtmasseKg := 3501 } = false := by
  decide

/-! ## Fahrleistungsabhängige Maut: Staffel nach Achsen (§ 9 Abs 5) -/

/-- § 9 Abs 5 Z 1 bis 3 BStMG: Faktor in vH des Grundtarifs nach der Zahl der Achsen. Weniger als zwei
    Achsen sind in der Staffel nicht genannt (`none`, nicht „kostenlos“). -/
def achsenfaktor (achsen : Nat) : Option Nat :=
  if achsen < 2 then none else if achsen = 2 then some 100 else if achsen = 3 then some 140 else some 210

/-- § 9 Abs 5 letzter Satz: Tarif des Fahrzeugs je Kilometer in hundertstel Cent, nach kaufmännischer
    Rundung. Der Grundtarif für zwei Achsen kommt aus der Verordnung (Parameter). -/
def tarifJeKm (grundtarif : Nat) (achsen : Nat) : Option Nat :=
  (achsenfaktor achsen).map fun f => (grundtarif * f + 50) / 100

/-- Befund: Mehr Achsen sind nie billiger (2 Achsen 100 vH, 3 Achsen 140 vH, ab 4 Achsen 210 vH). -/
theorem achsenfaktor_monoton (a b x y : Nat) (h : a ≤ b) (ha : achsenfaktor a = some x)
    (hb : achsenfaktor b = some y) : x ≤ y := by
  unfold achsenfaktor at ha hb
  repeat' (first | split at ha | split at hb)
  all_goals (simp only [reduceCtorEq, Option.some.injEq] at ha hb; try omega)

/-- Beispiele: Grundtarif 10 000 hundertstel Cent je Kilometer (angenommen, nicht aus dem RIS). -/
example : tarifJeKm 10000 2 = some 10000 ∧ tarifJeKm 10000 3 = some 14000 ∧
    tarifJeKm 10000 4 = some 21000 ∧ tarifJeKm 10000 1 = none := by
  decide

/-- Rundungsbeispiel zu `tarifJeKm` (Review PR #888, Mutationstest): Grundtarif 5 mal 210 vH sind 10,5, kaufmännisch gerundet 11
    (nicht 10); 11 mal 140 vH sind 15,4, gerundet 15. -/
example : tarifJeKm 5 4 = some 11 ∧ tarifJeKm 11 3 = some 15 := by
  decide

end AustrianLawLean.BStMG.Vignette
