Reviewer: Claude-Subagent (Gemini nicht verfügbar, Quota leer)

# Review: Kleingartengesetz (KlGG), Paket Pachtvertrag

Geprüft: `AustrianLawLean/KlGG/Begriff.lean`, `KlGG/Kuendigung.lean`, `KlGG/Pachtzins.lean`, `Fragen/Kleingartengesetz.lean`.
Quellen: Gesamttext des KlGG (alle Paragraphen, Fassung 16. 12. 2026, einschließlich Art. II BGBl. Nr. 158/1990 und
Art. IX BGBl. I Nr. 147/1999) und die Rechtssatz-Wortlaute RS0075141, RS0075143, RS0116787, RS0130823, RS0132944,
RS0119536, RS0102762, RS0143712. Nur gelesen; es wurde nichts gebaut, kein Netz.

## Ergebnis in Kürze

Achse 1 (Gesetz gegen Code): Alle Ungleichungen und Grenzen stimmen mit dem Wortlaut überein. Das betrifft
mehr als 120 und höchstens 650 m², „nicht übersteigt“ bei 5000 Einwohnern, mindestens zehn Jahre, länger als ein Monat
bzw. drei Monate, mehr als ein halbes Jahr, höchstens 1 900 Euro, 14 Tage „nicht übersteigend“ und mindestens vier
Wochen. Die Richtung ist durchgehend richtig (verlangt · F ≤ K · f; `Datum.lt` für „länger als“, `Datum.le` für
„spätestens“). `kuendigungAufzuheben` wertet „feststehend schlägt offen“ richtig: Fehlt eine Tatsache, kommt `.nein`
auch bei offenem Verschulden, und die Monotonie ist bewiesen. Lesarten sind fast überall gekennzeichnet (Fristrechnung,
Fristbeginn ab Mahnung, Wahlkind, Reihenfolge Abs 3/Abs 4, Baurecht unter 650 m², Vorausschau). Stille Defaults gibt es
nicht (alle Felder sind Pflichtfelder). Das Übergangsrecht fehlt jedoch fast ganz (K3-1). Außerdem sind einige Aussagen
zur Rechtsprechung stärker, als der Rechtssatz sagt (K2-1, K3-4, K3-5).

Klasse 1 (verdrehte Ungleichung oder Rundungsrichtung): keine Funde.

## Klasse 2: direkte sachliche Widersprüche

**K2-1: Fünf ECLI stehen nicht im RIS-Text und sind offenbar nach Muster gebildet.**
`Begriff.lean` Z. 37, 41 (RS0075141, RS0116787), `Kuendigung.lean` Z. 61 (RS0075143), `Pachtzins.lean` Z. 40, 46 (RS0119536,
RS0102762). In den gespeicherten Rechtssatz-Dokumenten steht bei diesen fünf Rechtssätzen kein Feld „European Case Law
Identifier“. Es steht nur bei RS0130823, RS0132944 und RS0143712. Die Texte nennen
`ECLI:AT:OGH0002:1995:RS0075141`, `…:2002:RS0116787`, `…:1995:RS0075143`, `…:2004:RS0119536` und `…:1996:RS0102762`
trotzdem als belegt. Die Jahreszahl „2002“ bei RS0116787 und „2004“ bei RS0119536 ist jeweils das Datum der ersten
Entscheidung. Ob das RIS für diese Rechtssätze eine ECLI führt, ist aus den Unterlagen nicht belegt. Vorschlag: Die
ECLI streichen und stattdessen Geschäftszahl und Datum nennen, oder sie im RIS nachlesen und die Dokumente neu
speichern. Das betrifft auch Stand und Judikatur-Register.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

**K3-1: Übergangsrecht ist fast ganz verschwiegen.**
Der Gesetzestext enthält § 20 (Abs 1: §§ 2 und 3 berühren bestehende Pachtverträge nicht; Abs 2: das Gesetz gilt für
bestehende Pachtverträge auch bei abweichendem Ausmaß; Abs 3: bestehende Generalpachtverträge mit anderen Vertragsparteien
bleiben aufrecht), Art. II BGBl. Nr. 158/1990 (anwendbar auf anhängige, nicht rechtskräftig abgeschlossene Verfahren zu
den §§ 5, 6, 7, 11, 12, 18, 20, 23) und Art. IX Z 10 und 11 BGBl. I Nr. 147/1999.
Z 10 sagt: „§ 11a Kleingartengesetz gilt nur für Abrechnungsperioden, die nach dem 31. Dezember 1999 beginnen.“
Z 11 sagt: im Übrigen Anwendung auch auf vor Inkrafttreten geschlossene Verträge.
- `Begriff.lean` Z. 64 nennt § 20 nur als Stichwort in „Nicht modelliert“. Art. IX fehlt dort. `groesse_grenzen`, `frage_groesse`
  (`Fragen` Z. 17-25) und der Befund Z. 52-54 sagen „120 m² sind noch kein Kleingarten“, ohne § 20 Abs 2 zu nennen. Die Aussage
  stimmt für Neuverträge, nicht für „bestehende Pachtverträge“ bei Inkrafttreten.
- `Pachtzins.lean`: `abrechnungRechtzeitig` (Z. 171), `abrechnung_grenzen` und die Dokumentation von § 11a (Z. 22-30) enthalten weder
  Z 10 noch einen Hinweis. Die Funktion liefert für jedes `jahr` ein Ergebnis, auch für Abrechnungsperioden vor 2000, für die
  § 11a nicht gilt. Der Dateikopf nennt nur „§ 11a seit 1. Jänner 2002“. „Nicht modelliert“ führt weder Z 10/11 noch § 20 auf.
- `Kuendigung.lean`: In keiner Stelle des Kopfes und der Abschnitte „Nicht modelliert“ stehen § 20 Abs 1 (hier günstig: §§ 6, 7, 12
  gelten auch für Altverträge) oder Art. II 1990 und Art. IX Z 11.
Vorschlag: In jedem der drei Module unter „Nicht modelliert“ je einen Punkt zum Übergangsrecht mit den genannten
Bestimmungen. Bei `abrechnungRechtzeitig` die Voraussetzung „Abrechnungsperiode beginnt nach dem 31. 12. 1999“ benennen
oder einen Parameter bzw. eine Dokumentation ergänzen.

**K3-2: Befund-Überschrift trägt mehr als der Satz.** `Begriff.lean` Z. 55-56 („Zwei Kleingärten im selben Bundesland gibt es
nicht“) mit `weitererKleingartenGestattet` (Z. 288-289) und `weiterer_nie_bei_bestand` (Z. 292-295).
§ 3 Abs 1 verbietet nur die Pachtung eines weiteren Kleingartens („ist die Pachtung eines weiteren Kleingartens … nicht gestattet“).
Er verbietet nicht den Besitz zweier Kleingärten. Eigentum und Erwerb sind nicht Gegenstand, und Eigengrund-Kleingärten
fallen nach § 1 Abs 3 ohnehin nur eingeschränkt unter das Gesetz. Der Satz entfaltet außerdem nur die Definition (`unfold`, `simp`)
und ist nicht als „ausgewiesen“ gekennzeichnet. Vorschlag: Überschrift „Die Pachtung eines weiteren Kleingartens im
selben Bundesland ist nicht gestattet, wenn schon einer innegehabt wird (Pächter, Ehegatte) oder dem Pächter gehört“, und der
Satz bekommt den Vermerk „Ausgewiesen (entfaltet die Definition)“.

**K3-3: Befund behauptet für lit d und e „gibt es sie nicht“.** `Kuendigung.lean` Z. 84-85 (Befund) und Z. 256-261
(Docstring, Satz `entschaedigung_nicht_bei_verschulden`). § 7 Abs 4 ordnet den Ausspruch „Zug um Zug“ nur für lit a, b, c, f an.
Dass es bei lit d und e keine Entschädigung gibt, folgt daraus nicht. Der Aufwendungsersatz nach § 9 Abs 1 („Bei Beendigung des
Generalpachtverhältnisses kann der Generalpächter … den Ersatz … beanspruchen“) knüpft nicht an den Kündigungsgrund an. Das
Modell zeigt nur, dass der Räumungsausspruch nicht Zug um Zug zu lauten hat. Der Docstring-Satz „ohne Entschädigung (nur lit d
und e) geschieht es bei Verschulden des Generalpächters“ ist außerdem unklar. Verschulden verlangen weder lit d noch lit e
(lit e: „ohne zwingenden Grund“), und der Name „…_bei_verschulden“ ist daher irreführend (siehe auch K4-3). Vorschlag:
Befund auf „kein Ausspruch Zug um Zug nach § 7 Abs 4“ beschränken und § 9 Abs 1 ausdrücklich als unberührt nennen.

**K3-4: Rechtsprechungssatz zu § 2 entfaltet die Definition und überschreitet die Rechtssätze.**
`Begriff.lean` Z. 247-262: `endetVonSelbst` und `zehnJahresFiktion_endet_nicht_von_selbst` (m < 120 → false), verkauft als
„Rechtsprechungssatz zu § 2 (RS0075141)“ (Befund Z. 51).
(a) Der Satz ist reine Definitionsentfaltung (`simp [endetVonSelbst, …]`). `m < 120` steht als Ersatz für „Fiktion angewendet“, und
ein Vertrag mit vereinbarten 100 Monaten „endet nie von selbst“, weil die Definition `120 ≤ m && …` verlangt.
(b) Der Docstring (Z. 258-259) sagt „auch wenn die Parteien einen unbedingten Endtermin wollten“, und Z. 250 sagt „nur, wenn die
Parteien das ausdrücklich so wollen (RS0130823)“. Weder RS0075141 noch RS0130823 sagt das. RS0075141 spricht vom „bedingten Endtermin“
bei Geltung nach § 2, RS0130823 nur: „Auch das KlGG ermöglicht befristete Bestandverträge mit unbedingtem Endtermin.“ Das Wort
„ausdrücklich“ und die Verbindung zur 120-Monats-Grenze sind eigene Auslegung des Modells und gehören als Lesart oder Analogie
gekennzeichnet (AGENTS 3.2, Wortlauttreue).
(c) `endetVonSelbst … = true` für `120 ≤ m` ignoriert, was RS0075141 selbst sagt: Auch bei einem auf bestimmte Zeit
geschlossenen Vertrag gelten die Kündigungsbeschränkungen, wenn er „mangels rechtzeitiger Kündigung … als stillschweigend
erneuert zu gelten hat“, und § 6 Abs 6 (Verlängerung nach § 569 ZPO). Das steht in `Kuendigung.lean` unter „Nicht modelliert“,
nicht aber in `Begriff.lean`, wo `endetVonSelbst` steht. Auch die Frage `frage_fuenf_jahre` (`Fragen` Z. 28-35) verwendet diesen
definitorischen Wert. Vorschlag: Das Prädikat umbenennen (etwa `Fiktion.bedarfKuendigung`), die Behauptung auf RS0075141 beschränken
und die Verknüpfung als Lesart kennzeichnen. § 6 Abs 6 und § 569 ZPO im Kopf von `Begriff.lean` nennen.

**K3-5: Beisatz „Gegenteilig“ von RS0075141 verschwiegen.** `Kuendigung.lean` Z. 66-67 („Bei der Fiktion des § 2 gelten die
Kündigungsbeschränkungen … ‚nur bei Vorliegen wichtiger Kündigungsgründe‘“) und `Begriff.lean` Z. 37-40. RS0075141 begründet
das wörtlich „analog“ zum Kündigungsschutz des MRG. Dasselbe Dokument trägt den Beisatz (T1) von 8 Ob 240/01d:
„Gegenteilig; Beisatz: Auf Bestandverhältnisse, die dem Kleingartengesetz unterliegen, sind … die Bestimmungen des MRG nicht analog
anzuwenden (SZ 69/82).“ Mindestens ist ein Verweis nötig, dass das RIS selbst eine gegenteilige Linie vermerkt. Vorschlag: Beide
Aussagen im Modulkopf nennen oder, wenn es sich um eine Spannung handelt, einen Eintrag unter `## Spannungen` anlegen (AGENTS Abschnitt 4 Punkt 8).

**K3-6: Antwort „Ja“ in `frage_rueckstand` ist zu glatt.** `Fragen` Z. 50-60. Die Frage lautet: „Darf mich der Verein am 16. Februar 2027
aus diesem Grund kündigen?“ Die Antwort sagt „Ja, … ein Rückstand von mehr als einem Monat … ist ein wichtiger Grund“. Dabei bleibt offen,
(i) dass nach § 12 Abs 5 mit § 7 Abs 1 nur gerichtlich gekündigt werden kann (die Antwort der Frage zum Termin nennt das, diese nicht),
(ii) dass die Kündigung nur zu den Terminen 31. März oder 30. November möglich ist (`unterpachtKuendigungZulaessig`),
(iii) dass die Mahnung „nach Eintritt der Fälligkeit“ erfolgt sein muss (hier nur „Einschreiben vom 15. Jänner“) und
(iv) dass die Aufhebung nach Abs 6 nur gilt, wenn „nur aus dem Grunde des Abs. 2 lit. a“ gekündigt wurde. Die Antwort formuliert die
Aufhebung ohne diese Voraussetzung. Das Modell prüft nur den Rückstand ab Mahnung; die Antwort sollte das wie in der Frage
zum Termin ausdrücklich sagen („ein wichtiger Grund liegt vor; wirksam gekündigt ist damit noch nicht“).

**K3-7: Fachbegriff in `frage_flaechenanteil` weicht ab.** `Fragen` Z. 72-80. Die Frage nennt „5 000 Quadratmeter Gesamtfläche“
(der Anlage). § 11 Abs 2 verlangt „Gesamtfläche der in Unterpacht gegebenen Kleingärten“, ohne Gemeinschaftseinrichtungen (§ 10:
„soweit … nicht für Gemeinschaftseinrichtungen verwendet“). Hat die Anlage 5 000 m² einschließlich Wegen und Vereinshaus, ist die
Antwort „höchstens 80,00 Euro“ falsch (der Nenner wäre kleiner, der zulässige Betrag höher). Der Modul-Befund kennt die Annahme
(Pachtzins.lean Z. 57-58), die Frage nicht. Vorschlag: „5 000 Quadratmeter Gesamtfläche aller in Unterpacht gegebenen Kleingärten“
(Lehre aus AP 10: Fachbegriffe des Gesetzes verwenden).

## Klasse 4: kleinere Unschärfen

**K4-1: Widersprüchliche Kennzeichnung der Ehegatten-Regel.** `Begriff.lean` Z. 55-56 („Lesart zu ‚seinem Ehegatten‘, siehe dort“)
gegen Z. 285-287 (Docstring: der Ehegatte als Inhaber sperrt, folgt aus dem Wortlaut „sowie seinem Ehegatten“). Die Sperre des
Pächters wegen des Kleingartens des Ehegatten ist tatsächlich vom Wortlaut gedeckt. Die echte Lesart ist, dass der Ehegatte als
bloßer Eigentümer nicht sperrt (Docstring Z. 285-287). Die Befund-Zeile sollte diese Lesart nennen.

**K4-2: Entfaltende Sätze ohne Kennzeichnung „Ausgewiesen“.** AGENTS 3.2 verlangt, dass Sätze, die nur eine Definition entfalten, im Docstring
als solche stehen. Bei `befristet_teilmenge` geschieht das (Kuendigung Z. 252), bei diesen nicht:
`verfristung_nur_b_und_c` (Z. 363-366; Befund Z. 86 verkauft es als Aussage über Abs 4),
`entschaedigung_nicht_bei_verschulden` (Z. 256-261),
`weiterer_nie_bei_bestand` (Begriff Z. 291-295) und
`kein_zweck_kein_kleingarten` (Begriff Z. 177-181).
`aufzuheben_offen_bei_offenem_verschulden` (Z. 319-322) wiederholt dagegen nur einen Fall aus `aufzuheben_ausgaenge`.

**K4-3: Name und Docstring von `entschaedigung_nicht_bei_verschulden`.** Siehe K3-3: weder lit d noch lit e verlangt Verschulden.
Der Docstring (Z. 256-258) ist unklar („bei einem Vertrag auf bestimmte Zeit bleibt davon nur lit b und f mit Entschädigung“). Gemeint ist
vermutlich: Bei bestimmter Zeit sind nur lit b, d, e, f zulässig, davon haben b und f Entschädigung. Der Satz beweist das nicht.

**K4-4: Rechtsbegriffe als `Bool`.** `Begriff.lean` Z. 85-102. Die Felder `dientNichtErwerbsmaessigOderErholung` („dienen“),
`imZusammenhangMitWohnung` und `imZusammenhangMitDienstverhaeltnis` („im Zusammenhange mit“) sind rechtliche Qualifikationen.
Der Kopf (Z. 60-61) nennt nur das erste ausdrücklich „Tatsachenangabe“. `istKleingarten` und `ausgenommen` sind `Bool`, `false` gilt
als „nein“. Das widerspricht nicht der Regel (Pflichtfelder, keine Voreinstellung), `Wertung` wäre aber ehrlicher. Mindestens
das Feld für den Zusammenhang sollte im Kopf ebenfalls als Eingabe-Qualifikation genannt werden.

**K4-5: `betragZulaessig` bei Gesamtfläche 0.** `Pachtzins.lean` Z. 91-92: `0 < gesamtFlaecheM2 && …`, bei 0 m² ergibt sich `false`
(„unzulässig“). Dokumentiert („dann `false`“), aber „nicht geregelt“ erscheint als „unzulässig“. Der Fall ist praktisch
sinnlos (Fläche > 0 impliziert Gesamtfläche > 0), sollte aber `Option` oder eine Voraussetzung `flaeche ≤ gesamtFlaeche` sein.

**K4-6: Fehlendes nicht aufgehendes Rechenbeispiel.** `Pachtzins.lean` Z. 59-61 behauptet, die Kreuzmultiplikation entspreche
dem Abrunden auf ganze Cent. Alle Beispiele (`betragZulaessig_grenze`, `weitergabe_beispiel`) gehen glatt auf (8000, 12000,
80000). Ein Beispiel wie K = 100 000, f = 400, F = 3 000 (Anteil 13 333,33 Cent: 13 333 zulässig, 13 334 nicht) und ein
Äquivalenzsatz `betragZulaessig … = decide (verlangt ≤ K * f / F)` fehlen (AGENTS 3.2: Äquivalenz bei abweichender Rechnung).

**K4-7: `Pachtzins.lean` ohne eigentlichen Rechtsprechungssatz.** Der Kopf zitiert RS0119536 mit „deshalb prüft das Modell nur …“ (Z. 40-45).
Der Rechtssatz sagt nur, „Angemessenheit“ sei als „Zulässigkeit“ zu verstehen und die Vertragsgestaltung des Generalpachtvertrags sei
nicht prüfbar. Dass das Höchstmaß der Flächenanteil nach Abs 2 ist, folgt aus dem Gesetz, nicht aus dem Rechtssatz. Es gibt keinen
Lean-Satz, der einen Rechtssatz abbildet. Das Paket verlangt mindestens einen (Quelle B 2).

**K4-8: Lesart zu § 15 Abs 3 nicht gekennzeichnet.** `Kuendigung.lean` Z. 451-454 (`eintrittMoeglich`): Hat der Ehegatte den Kleingarten,
muss die Person „den bisher innegehabten Kleingarten“ aufgeben. Das Modell setzt den Fall mit „selbst oder Eigentümer“ gleich
(`bisherigenAufgegeben`). Ob der Ehegatte den Garten aufgeben muss oder ob die Person nicht eintreten kann, wenn nur der Ehegatte
innehat, ist eine Auslegungsfrage. „Im selben Bundesland“ gilt im Wortlaut nur für „innehat“, nicht für „Eigentümer“. Beides ist keine
Lesart-Zeile im Docstring.

**K4-9: `UnterpachtGrund` und Einzelpacht.** `Kuendigung.lean` Z. 334: „Die wichtigen Gründe des § 12 Abs 2 lit a bis e“. § 12 Abs 2 sagt
„insbesondere“ (nicht abschließend); der Docstring sollte „Beispiele für wichtige Gründe“ lauten. Ferner gilt
`unterpachtKuendigungZulaessig` nach § 18 sinngemäß auch für Einzelpachtverträge. Das und RS0075143 („zu § 12 Abs 1 und § 18“,
Z. 61) stehen im Kopf, die Funktion trägt den Namen „Unterpacht“. In „Nicht modelliert“ fehlt der Hinweis, dass die Termine auch für § 18 gelten.

**K4-10: Unvollständige Liste „Nicht modelliert“.** `Kuendigung.lean` Z. 91-104 nennt nicht: § 7 Abs 5 Satz 2 bis 4 (Kostenersatz,
Entscheidung über die strittige Höhe, Unterbrechung bei Verfahren nach § 5 Abs 3 bzw. § 11 Abs 4), §§ 8 und 13 (sinngemäße Anwendung bei
Räumungsklagen nach § 1118 ABGB), die Schriftform der Erklärung nach § 15 Abs 1 und die Frage, ob bei der gerichtlichen
Aufkündigung (§ 7 Abs 1, § 12 Abs 5) die Zustellung oder die Einbringung maßgeblich ist (der Docstring von `fristGewahrt`
spricht von „Zugang“, `Fragen` Z. 38-43 von „zugestellt“). Das Letzte konnte ohne Netz nicht geklärt werden.

**K4-11: Befund-Wortlaut zum Heilen der Kündigung.** `Kuendigung.lean` Z. 82-83: „Zahlung heilt nur, wenn die Zahlung der einzige Grund ist“,
Satz `aufzuheben_nur_bei_einzigem_grund`. Der Satz sagt: Ist „nur Rückstand“ falsch oder „bezahlt“ falsch, gilt `.nein`, also zwei
Voraussetzungen, nicht nur eine. Der Satzname und der Befund nennen nur die eine. Der Befund-Halbsatz „und ein offenes grobes Verschulden
macht das Ergebnis offen“ ist richtig und trifft mit dem „feststehend schlägt offen“-Verhalten zusammen. Ferner bedeutet `.nein` hier
„nicht auf diesem Weg aufzuheben“, nicht „Kündigung wirksam“; das sagt nur der Satz-Docstring (Z. 313-314), nicht die Definition.

## Geprüft und ohne Fund

- Richtung und Grenzen: `istKleingarten` (120 < f ≤ Obergrenze), `ausgenommen` (≤ 5000), `geltendeDauerMonate` (< 120 → 120),
  `rueckstandUeberFrist`/`verhaltenVerfristet` (`Datum.lt`, „länger als“, „mehr als“), `rueckforderungInFrist` (`Datum.le`),
  `eintrittsErklaerungRechtzeitig`, `abrechnungRechtzeitig` (≤ 30. Juni), `auflageDauerGenuegt` (≥ 28), `auftragsfristZulaessig`
  (≤ 14), `ordnungsstrafeZulaessig` (≤ 190 000 Cent), `pachtendeNachDienstende` (1. April und 30. November eingeschlossen).
- Kalenderviertel (31. 3., 30. 6., 30. 9., 31. 12.), Termin 31. 3. und 30. 11., Frist 3 bzw. 6 Monate stimmen mit § 6 Abs 1 und § 12 Abs 1
  überein; die Klemmregel ist als Lesart gekennzeichnet.
- `grundZulaessig` (lit b, d, e, f bei bestimmter Zeit) und `entschaedigungZugUmZug` (lit a, b, c, f) stimmen mit § 6 Abs 3 und § 7 Abs 4 überein.
- Beträge und Summen im Docstring (80,00 €, 8 000 + 12 000 + 80 000 = 100 000, 4. Dezember + 27 Tage = 31. Dezember) rechnen nach.
- Keine `sorry`, keine stillen `Bool := true/false`-Voreinstellungen, keine `Wertung := .ja/.nein`.
- `kuendigungAufzuheben`: „feststehend schlägt offen“ umgesetzt, `aufzuheben_monoton` vorhanden; ein `Exakt`-Satz fehlt, der Ausdruck ist
  aber read-once (`nicht` einmal verwendet), so dass er leicht nachzuziehen wäre (nur Hinweis, kein Fund).
- Rechtssatz-Wortlaute: RS0075143, RS0130823, RS0132944, RS0143712, RS0116787 und RS0102762 sind wörtlich richtig wiedergegeben.
  RS0119536: Zitat richtig, Schluss „deshalb“ siehe K4-7.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 7, Klasse 4: 11

## Erledigung

* **K2-1 (ECLI ohne Beleg):** behoben. Die fünf ECLI (RS0075141, RS0075143, RS0116787, RS0119536, RS0102762) stehen nicht mehr in den Modulen; Geschäftszahl und Rechtssatznummer genügen. Die ECLI der drei übrigen Rechtssätze stehen im gespeicherten RIS-Dokument.
* **K3-1 (Übergangsrecht):** in „Nicht modelliert“ von `Begriff.lean` (§ 20, Art. II BGBl. Nr. 158/1990, Art. IX Z 11) und `Pachtzins.lean` (Art. IX Z 10 zu § 11a) ausdrücklich genannt.
* **K3-2, K3-3 (Befunde „Zwei Kleingärten gibt es nicht“, Entschädigung):** Wortlaut der Befunde auf das beschränkt, was § 3 Abs 1 und § 7 Abs 4 sagen; der Satz `weiterer_nie_bei_bestand` ist als Entfaltung der Definition benannt.
* **Übrige Klasse-3- und Klasse-4-Funde** (Rechtsprechungssatz zu § 2 als Definitionsentfaltung, Beisatz T1 zu RS0075141, Antworttexte von `frage_rueckstand` und `frage_flaechenanteil`, Namen, Bool-Modellierung, fehlende Rundungsbeispiele): nicht geändert, zur Prüfung in der Endkontrolle offen.
