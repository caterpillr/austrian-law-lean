# Semantisches Review vom 20. Dezember 2026: AlVG Notstandshilfe, Allaussagen und Fragen

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

* `AustrianLawLean/AlVG/NotstandshilfeEinkommenAllaussagen.lean` (neu): Hilfssätze `lt_gdw_toTag`, `le_gdw_toTag`; § 35 (`zeitraum_gdw`, `zeitraum_letztes_ende`,
  `zeitraum_kuerzer_zulaessig`); § 36a (`unfall_haelfte_grenzen`, `einkommen_*`, `hinzurechnung_mono`, `lf_grenzen`, `lf_mono`, `pauschalierung_*`); Monatswerte
  (`monatswert_*`, `vorlaeufiger_monatswert_*`); § 37 (`frist_laenge`, `frist_laenge_beispiele`, `fortbezug_*`); Kopf mit `## Befunde`.
* `AustrianLawLean/Fragen/NotstandshilfeAllaussagen.lean` (neu): `frage_zeitraum_52_wochen`, `frage_fortbezug_nach_der_frist`, `frage_unfallrente_haelfte`.
* Zum Verständnis gelesen (unverändert): `AustrianLawLean/AlVG/NotstandshilfeEinkommen.lean` mit Zitaten, `## Spannungen`, Annahmen und den Definitionen
  `gewaehrungszeitraumZulaessig`, `einkommen`, `unfallHaelfte`, `monatswert`, `vorlaeufigerMonatswert`, `fristEndeFortbezug`, `fortbezug`.

## Prüfumfang

* Lean: `lake build AustrianLawLean.AlVG.NotstandshilfeEinkommenAllaussagen AustrianLawLean.Fragen.NotstandshilfeAllaussagen --wfail` grün (14 Jobs).
* Normtexte nur aus dem Kopf des Grundmoduls (Zitate von § 36a Abs 2 Satz 2 bis 4 stimmen mit den „…“ im neuen Modul überein); kein RIS-Abruf.
* Gegenproben (eigene Testdatei außerhalb des Repos, nichts geändert): `Datum.toTag (fristEndeFortbezug b 0) - Datum.toTag b` ergibt 1826 für 29. 2. 2024, 2028 und
  1. 3. 2025, 1827 für 28. 2. 2024; `gewaehrungszeitraumZulaessig ⟨2026,3,1⟩ ⟨2027,2,27⟩ = true`. Handrechnung: 1. 3. 2026 plus 364 Tage ist der 28. 2. 2027; 1 000 € Unfallrente:
  1 100 000 − (100 000 − 50 000) = 1 050 000 = 1 000 000 + 50 000. Ungleichungen in beide Richtungen gerechnet: `unfall_haelfte_grenzen` (u = 7: h = 3, 6 ≤ 7 ≤ 7);
  `lf_grenzen` (ew = 34: lf = 1, 100 ≤ 102 < 200; ew = 33: lf = 0, 0 ≤ 99 < 100); `monatswert_durchgehend_grenzen` (j = −1: Wert −1, −12 ≤ −1 < 11: abgerundet, auch bei Verlust).
* Nicht ausgeführt: das übrige Gate (nur auftragsgemäß die beiden Module gebaut).

## Gesamturteil

Die Beweise sind richtig herum und tragen ihre Aussagen: Alle Ungleichungen sind scharf und in die richtige Richtung, `…_gdw` steht nur bei echten Äquivalenzen
(`fortbezug_ausserhalb_gdw`, `_ermessen_gdw`, `_offen_gdw`, `_bedingungen_fehlen_gdw`, `zeitraum_gdw`), `fortbezug_verlaengerung_hilft` und `fortbezug_spaeter_bleibt_ausserhalb` sind
logisch richtig (Hypothesen siehe unten). Die Mängel liegen bei einem Satznamen, der mehr verspricht als sein Beweis (`vorlaeufiger_monatswert_grenzen`), bei der Antwort einer Frage ohne ihre
tragende Annahme (Verlängerung null), und bei Lesarten, die in den Fragen als feste Antwort stehen.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 5.**

## Klasse 1: Falsche Aussagen, verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Name, Docstring oder Antwort sagt mehr als der Beweis

**2.1 `vorlaeufiger_monatswert_grenzen` heißt „Grenzen“ und beschreibt die Grenzen, beweist sie aber nicht**
Fundstelle: `NotstandshilfeEinkommenAllaussagen.lean`, `vorlaeufiger_monatswert_grenzen` und `vorlaeufiger_monatswert_durchschnitt`; Kopf, Aufzählung „Monatswerte“.
Der Docstring lautet: „… er ist dann der abgerundete Durchschnitt (`m` Werte ergeben höchstens die Summe und weniger als die Summe plus `m`)“, und der Kopf führt den Satz bei den
Schranken auf. Der Satz beweist nur `(vorlaeufigerMonatswert s m).isSome = true ↔ 1 ≤ m`. Die Schranken stehen im Nachbarsatz `vorlaeufiger_monatswert_durchschnitt`, der keinen Docstring hat
und im Kopf nicht genannt wird.
Gegenprobe: Mutant `s / m` zu `s / m + 1` in `vorlaeufigerMonatswert` bricht `vorlaeufiger_monatswert_grenzen` nicht (nur `isSome` wird gelesen).
Vorschlag: den ersten Satz `vorlaeufiger_monatswert_isSome_gdw` nennen und den Docstring auf die Äquivalenz kürzen, den zweiten mit Docstring und Namen im Kopf versehen.

**2.2 `frage_fortbezug_nach_der_frist`: „Nein … die Frist … ist abgelaufen“ ohne die Annahme „keine Verlängerung“**
Fundstelle: `Fragen/NotstandshilfeAllaussagen.lean`, Docstring und die ersten zwei Konjunkte (`… 0 .offen`).
Die Antwort nennt „bis 10. 3. 2029“ und „ist abgelaufen“ unbedingt. Das gilt nur für die Eingabe `verlaengerungTage = 0`. § 37 Satz 2 AlVG verlängert die Frist „um Zeiträume gemäß § 15 und
gemäß § 81 Abs. 10“ (Kopf des Grundmoduls); ein Zeitraum nach § 15 kann sehr lang sein, dann wäre der Stichtag 1. 1. 2030 noch innerhalb der Frist und das Ergebnis `offen`
(`fortbezug_beispiele` im Grundmodul: Verlängerung um 100 Tage verschiebt das Ende auf 18. 6. 2029). Das dritte Konjunkt (∀ b s v w) hängt an der Hypothese „Fristende vor Stichtag“, nicht an einer festen
Verlängerung; die Prosa der Antwort sagt das nicht. Außerdem setzt die Antwort „Bezug beendet am 10. 3. 2024“ gleich „Tag des letzten Bezuges“ (§ 37 Satz 1).
Gegenprobe: `fortbezug ⟨2024,3,10⟩ ⟨2030,1,1⟩ 2000 .offen = .offen` (Fristende liegt dann 2034).
Vorschlag: am Anfang der Antwort „Nein, wenn keine Zeiträume nach § 15 oder § 81 Abs 10 zu berücksichtigen sind und der 10. 3. 2024 der Tag des letzten Bezuges war; sonst kann die Frist länger laufen“.

## Klasse 3: Lesarten und Annahmen nicht dort genannt, wo der Leser das Ergebnis liest; versteckte Hypothesen

**3.1 `frage_zeitraum_52_wochen`: feste Antwort „Nein“ auf eine Lesart**
Die Zählung „364 Tage einschließlich Beginntag, Ende am 363. Tag danach“ ist im Grundmodul eine Wortlautfrage (`## Spannungen`, letzter Punkt). Wird der Zeitraum so gezählt, dass das Ende
52 Wochen nach dem Beginn liegt (Beginn plus 364 Tage), wäre der 28. 2. 2027 für den Beginn 1. 3. 2026 gerade noch möglich (1. 3. 2026 plus 364 Tage ist der 28. 2. 2027). Der Docstring sagt zwar „im Modell“, nennt aber
die Gegenzählung nicht, und der Kopf der Fragen sagt nur allgemein „Die Antworten gelten im Modell“. Die Frage ist gerade der Grenzfall zwischen beiden Lesarten.
Vorschlag: „Nein nach der Zählung des Modells (Beginntag mitgezählt); zählt man den Beginntag nicht mit, wäre der 28. 2. 2027 der letzte Tag. Der Text sagt es nicht.“ Entsprechend im Befund 1 des Moduls.

**3.2 `frage_unfallrente_haelfte`: Annahme „im EStG-Einkommen enthalten“ nicht als Annahme benannt**
Die Frage setzt „sie steckt im Einkommen laut Steuerbescheid“; die Antwort „Nein“ und der Satz über feste Sätze („ändern es dagegen gar nicht“) gelten nur unter der Modellannahme 2 des Grundmoduls
(die ausgenommenen Teile und die Unfallversorgungsbezüge sind in der Summe aus EStG-Einkommen und Hinzurechnungen enthalten), zu der der Gesetzestext schweigt (`## Spannungen`, erster Punkt). Ob eine
Unfallrente tatsächlich im Einkommen nach § 2 Abs 2 EStG steckt (Tatfrage; steuerfreie Bezüge werden nach Abs 3 Z 1 nur teilweise hinzugerechnet), wird nicht geprüft. Dazu gilt die Rundung der Hälfte (abgerundet) als Lesart: bei 1 000 € egal, im Docstring
aber als „für jeden Betrag um `betrag / 2`“ ohne den Hinweis auf die Lesart.
Vorschlag: Antwort mit „Nein, wenn der Bezug im Einkommen nach § 2 Abs 2 EStG enthalten ist (Annahme des Modells); bei ungeradem Centbetrag rundet das Modell die zählende Hälfte ab (Lesart)“.

**3.3 Kopf, Aufzählung „Fortbezug“: versteckte Hypothesen und unscharfe Fassung**
(a) „Ein späterer Stichtag macht nie wieder rechtzeitig (`fortbezug_spaeter_bleibt_ausserhalb`)“: Der Satz gilt für denselben letzten Bezug `b` und dieselbe Verlängerung `v`. Wächst die Verlängerung (neu entdeckter
Zeitraum nach § 15), kann ein späterer Stichtag rechtzeitig werden. „nie wieder“ ist ohne den Zusatz „bei gleichem letztem Bezug und gleicher Verlängerung“ zu stark.
(b) „eine größere Verlängerung nie verspätet (`fortbezug_verlaengerung_hilft`)“: Bewiesen ist die Umkehrung „außerhalb mit `v'` ⇒ außerhalb mit jedem `v ≤ v'`“ und nur für gültige Stichtage ab 2000 (`hs`, `hs2`);
die Kopfformulierung ist mehrdeutig und verschweigt beide Bedingungen. Der Docstring des Satzes ist dagegen genau.
(c) `fortbezug_spaeter_bleibt_ausserhalb`: Begründung im Docstring „Höchstfrist, kein Zeitraum, der wieder beginnt“ ist die Lesart des Grundmoduls (keine Verschiebung, Gewährungstag als Stichtag), nicht Gesetzestext; im Satz steht sie als
Sachaussage.

**3.4 Definition entfaltende Sätze nicht als „ausgewiesen“ gekennzeichnet; einer steht als Schlüsselsatz in der Modultabelle**
`einkommen_fester_satz_unerheblich`, `einkommen_winterfeiertag_unerheblich`, `einkommen_hinzurechnung_additiv`, `einkommen_pauschalierung_additiv`, `hinzurechnung_mono`, `pauschalierung_nur_durchschnittssaetze`,
`monatswert_ohne_taetigkeit_null` sind lineare Arithmetik oder `simp` über der Definition (`simp only [einkommen]; omega`). Die „Unerheblichkeit“ des festen Satzes ist in `einkommen` per Konstruktion eingebaut
(`− p.festerSatzBezuege`); der Satz zeigt die Verdrahtung des Modells, nicht eine Eigenschaft des Gesetzes, und gilt nur unter Annahme 2 des Grundmoduls. AGENTS.md 3.2 verlangt für solche Sätze die Kennzeichnung „Ausgewiesen (Entfaltung der Definition)“ im
Docstring (so wie `zeitraum_gdw`), und sie sollen nicht als Schlüsselsatz in der Modultabelle stehen: Dort steht `einkommen_fester_satz_unerheblich` (Zeile `-- Modultabelle:`).
Gegenprobe: Mutant `− p.festerSatzBezuege` zu `+ p.festerSatzBezuege` in `einkommen` bricht ihn (also kein totes Wort), aber er prüft das Wiring, nicht das Recht.

**3.5 Befund 1 („kürzere sind immer zulässig“) und `zeitraum_letztes_ende`: Hypothesen und „letzter“**
`zeitraum_kuerzer_zulaessig` verlangt `Datum.le beginn ende' = true` (Ende nicht vor Beginn) und einen zulässigen Ausgangszeitraum; der Befund sagt „immer“ ohne diese Bedingung. `zeitraum_letztes_ende`
sagt „letzter zulässiger Endtag“, beweist aber nur: Tag 363 zulässig, Tag 364 nicht. „Letzter“ (alle späteren nicht) folgt aus `zeitraum_gdw`, wird aber nicht eigens bewiesen; der Name verspricht es.
Vorschlag: Docstring „… und jeder spätere Endtag nicht“ ergänzen und mit einem eigenen Satz (`toTag ende ≥ toTag beginn + 364 → … = false`) belegen, oder den Namen auf `zeitraum_grenze` ändern; im Befund „immer, solange das Ende nicht vor dem Beginn liegt“.

**3.6 Kopf: `frist_laenge` als „die Frist ist fünf Jahre plus Verlängerung lang“**
Der Satz beweist nur die Schranke `1825 + v ≤ Ende − b ≤ 1830 + v`; „fünf Jahre lang“ ist das nicht (4 Jahre + 365 Tage, 60 Monate oder `plusJahre b 5` plus bis zu 3 Tage erfüllen sie ebenso). Der Kopf räumt es im Absatz danach ein,
die Aufzählung und die Modultabelle nennen `frist_laenge` aber als Schlüsselsatz ohne Einschränkung. Der Docstring von `frist_laenge` nennt „fünf Jahre sind 1825 bis 1830 Tage“, das ist die Schranke aus `Datum.monate_laenge`, nicht die tatsächliche Spanne
(1826 bis 1827, durch die Gegenprobe oben bestätigt). Kein falscher Satz, aber schwach.

## Klasse 4: Prosa

**4.1** `lf_grenzen` und `pauschalierung_grenzen` behaupten im Docstring „… und es wächst mit dem Einheitswert“ bzw. „und wächst mit den Einkünften“. Die Monotonie steht in `lf_mono` und `pauschalierung_mono`, beide ohne Docstring; der Docstring des falschen
Satzes verspricht sie. Dasselbe fehlt bei `vorlaeufiger_monatswert_durchschnitt` (siehe 2.1).

**4.2** `unfall_haelfte_grenzen`: „der Unterschied zu einer aufgerundeten Hälfte beträgt höchstens einen Cent“ ist nicht Teil der Aussage (`2 * h ≤ u ∧ u ≤ 2 * h + 1`); er folgt, wird aber nicht formal ausgesprochen. „mehr als die Hälfte minus ein Cent“ ist wahr, aber
schwächer als bewiesen (`h ≥ (u − 1) / 2`).

**4.3** Befund 3 („kleiner als der genaue Wert um weniger als einen Cent je Teiler“) und Kopf („höchstens einen Cent-Bruchteil unter dem genauen Wert“): richtig ist „nicht größer als der genaue Wert und um weniger als einen Cent kleiner (je Monatswert)“; „kleiner“ ist bei durchgehender
Tätigkeit und glatter Teilung falsch (Gleichheit), „je Teiler“ ist unklar. Die Bedingung `n ≥ 1` bei vorübergehender Tätigkeit fehlt im Kopf.

**4.4** Hilfssatz-Namen `lt_gdw_toTag`/`le_gdw_toTag` gibt es auch in `FSGGV/SehenAllgemein.lean` (`le_gdw_toTag`, anderer Namensraum, daher kein Fehler im Build); AGENTS.md 3.2 verlangt Eindeutigkeit „im ganzen Projekt“. Besser `…Notstandshilfe`-spezifisch umbenennen oder aus `Grundlagen.Datum` teilen.

**4.5** Der Kopf sagt „Dieses Modul zitiert keinen Gesetzestext neu“, trägt aber zwei „…“-Fragmente („bleiben außer Betracht“, „bleibt außer Betracht“); beide stimmen wörtlich mit Abs 2 Satz 2 und 3 überein, die Aussage im Kopf ist nur ungenau.

## Geprüft und in Ordnung

* Richtung aller Ungleichungen (siehe Prüfumfang), `∀` steht wo „für alle“ steht; kein `Bool := true/false`-Default, keine Wertung in `Bool` gepresst (Ausnahme: Hypothesen `Datum.lt … = true/false` sind Tatfragen),
  kein Umkehrschluss (`fortbezug` gibt für „außerhalb“ einen eigenen Ausgang), keine Personennamen, „…“ nur für Normtext.
* „Feststehend schlägt offen“ in `fortbezug_ausserhalb_hat_vorrang` stimmt mit der Definition (Stichtag nach Fristende, auch bei `.offen`), Frage 2 belegt es mit beiden Seiten (2030: außerhalb, 2027: offen).
* `zeitraum_letztes_ende` und das Beispiel (1. 3. 2026 bis 27. 2. 2027 zulässig, 28. 2. 2027 nicht) stimmen mit dem Grundmodul und dem Zahlenbeispiel überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `vorlaeufiger_monatswert_grenzen` umbenannt in `vorlaeufiger_monatswert_isSome_gdw` (Docstring auf die Äquivalenz gekürzt); `vorlaeufiger_monatswert_durchschnitt` mit Docstring und im Kopf genannt. |
| 2.2 | Antwort der Frage nennt die Annahmen (letzter Bezug am 10. 3. 2024, Verlängerung 0, Beispiel 100 Tage). |
| 3.1 | Frage 1 nennt die Gegenzählung als Lesart; Docstring von `zeitraum_letztes_ende` ebenso; neuer Satz `zeitraum_spaeter_unzulaessig` belegt „jeder spätere Tag“; Befund mit Bedingung „Ende nicht vor Beginn“. |
| 3.2 | Frage 3 nennt Annahme „im EStG-Einkommen enthalten“ und die Rundung als Lesart. |
| 3.3 | Kopf: „bei gleichem letztem Bezug und gleicher Verlängerung“, Lesart genannt, Bedingungen von `fortbezug_verlaengerung_hilft` genannt. |
| 3.4 | Entfaltende Sätze als „Ausgewiesen“ gekennzeichnet; `einkommen_fester_satz_unerheblich` aus der Modultabelle genommen (dort `einkommen_unfall_haelfte_einzeln`, `fortbezug_grenze`). |
| 3.5 | siehe 3.1. |
| 3.6 | Kopf: Schranke 1825 bis 1830 Tage, nicht „fünf Jahre lang“; `frist_laenge` nicht mehr in der Modultabelle. |
| 4.1 bis 4.3 | Docstrings von `lf_grenzen`, `pauschalierung_grenzen`, `unfall_haelfte_grenzen` berichtigt, `lf_mono` und `pauschalierung_mono` mit Docstring, Befund zu den Monatswerten berichtigt. |
| 4.4 | Hilfssätze umbenannt in `lt_gdw_toTag_alvg`, `le_gdw_toTag_alvg`. |
| 4.5 | Kopf: „außer zwei kurzen Wortlaut-Fragmenten“. |
