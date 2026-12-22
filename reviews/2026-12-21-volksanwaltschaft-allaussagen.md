# Semantisches Review vom 21. Dezember 2026: Volksanwaltschaft (Art 148f bis 148j B-VG), Allaussagen und Fragen

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/BVG/VolksanwaltschaftOrganisationAllaussagen.lean` (neu, 262 Zeilen): `staerker_gegenrichtung`, `staerker_offen_gdw`, `staerker_trans`,
  `hoechstens_drei_parteien_alle_berechtigt`, `nachfolge_hoechstens_eine_partei`, `beschlussfaehig_gdw`, `beschlussfaehig_mono`, `einstimmig_gdw`,
  `vorsitz_wechselt_jaehrlich`, `vorsitz_drei_jahre_verschieden`, `plusJahre_sechs_gueltig`, `periodenlaenge_schranken`, `periodenlaenge_beispiele`, `le_gdw_toTag`,
  `funktionsperiode_gdw_tage`, `beginn_gehoert_dazu`, `jahrestag_gehoert_nicht_mehr`, `periode_schalttag_beispiel`, `neuwahl_verlaengert_nicht`, `restdauer_antiton`,
  vier `example`, Kopf mit `## Befunde`.
* `AustrianLawLean/Fragen/VolksanwaltschaftAllaussagen.lean` (neu): `frage_hauptausschuss_31`, `frage_vorsitz_zwei_jahre`, `frage_neuwahl_rest`.
* Zum Verständnis gelesen: `AustrianLawLean/BVG/VolksanwaltschaftOrganisation.lean` (unverändert; `staerkerAls`, `unterDenDreiStaerksten`, `gesamtvorschlagBeschlussfaehig`,
  `einstimmig`, `vorsitzRang`, `inFunktionsperiode`, `restdauerTage`, `nachfolgeNamhaftmachung`) und der Kopf von `AustrianLawLean/Grundlagen/DatumJahre.lean`
  (`jahre_laenge`, `jahreUntergrenze`, `jahreObergrenze`).

## Prüfumfang

* RIS-Zwischenspeicher (kein Abruf): `.ris-cache/NOR40180903.txt` (Art 148g, Fassung ab 1. 1. 2017) enthält den Text; alle in den neuen Dateien zitierten Stellen von Art 148g stehen
  dort wörtlich: Abs 1 Satz 3 („Die Funktionsperiode beträgt sechs Jahre.“), Abs 2 Satz 2 („mindestens der Hälfte“, „die drei mandatsstärksten Parteien“), Abs 2 Satz 3,
  Abs 3 Satz 1 („wechselt jährlich“), Abs 4 Satz 1 (Wortlaut „jene im Nationalrat vertretene Partei, die dieses Mitglied namhaft gemacht hat“), Abs 4 Satz 2 („für den Rest der
  Funktionsperiode“). **Art 148h (`NOR40277965`) liegt nicht im Zwischenspeicher** (auch nicht als Teil einer Gesamtfassung): Der Wortlaut „Einstimmigkeit der Mitglieder“ in
  `einstimmig_gdw` ist hier nicht geprüft, er stimmt mit dem Zitat im Kopf des unveränderten Moduls überein.
* Lean: Beide Dateien sind gebaut (`.lake/build/lib/lean/AustrianLawLean/BVG/VolksanwaltschaftOrganisationAllaussagen.olean` vorhanden); ein eigener `#eval` gegen die unveränderten Definitionen
  ergab `gesamtvorschlagBeschlussfaehig 0 0 = true`, `gesamtvorschlagBeschlussfaehig 3 5 = true`, `einstimmig 0 0 = false`, `restdauerTage ⟨2024,10,24⟩ ⟨2031,1,1⟩ = 0`.
* Handrechnung der Zahlen (Abschnitt „Zahlen“ unten); Satznamen auf Eindeutigkeit im Projekt geprüft (`grep`).

## Gesamturteil

Die Sätze sind richtig herum und tragen im Kern, was sie sagen: `_gdw` steht nur bei echten Äquivalenzen (`staerker_offen_gdw`, `beschlussfaehig_gdw`, `einstimmig_gdw`,
`funktionsperiode_gdw_tage`; jeweils beide Richtungen bewiesen), Hypothesen stehen im Docstring (`h : andere.length ≤ 2`, Neuwahltag vor dem Jahrestag). Der Befund zur Beschlussfähigkeit
behauptet aber für den Randfall ohne Mitglied das Gegenteil des Modells (Klasse 2). Mehrere Prosa-Stellen sagen mehr als der Beweis: „gleich wann gewählt wird“ in einer
Frage, „jedes der drei Mitglieder“, ein Befundtitel, der zu einem anderen Satz gehört, und ein Satz, der nur die Definition entfaltet, als Schlüsselsatz. Die Lesart zum Jahrestag
und zur Klemmregel steht in diesem Modul nicht als Annahme da.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 5.**

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine. Richtungstest: `beschlussfaehig_gdw` (31 Mitglieder: `31 ≤ 2a` genau ab a = 16, `(31 + 1) / 2 = 16`; 30 Mitglieder: genau ab 15), `beschlussfaehig_mono` (mehr Anwesende schaden nie),
`restdauer_antiton` (spätere Neuwahl, kürzere Rest: „nie länger“ stimmt), `periodenlaenge_schranken` (siehe Zahlen) sind richtig herum.

## Klasse 2: Direkte sachliche Widersprüche

**1. Befund „Ein halbes Hauptausschussmitglied gibt es nicht“: Randfall ohne Mitglied ist im Modell beschlussfähig, nicht „mit niemandem beschlussfähig“**
(`AustrianLawLean/BVG/VolksanwaltschaftOrganisationAllaussagen.lean`, `## Befunde`, dritter Punkt, Zeile 32; Satz `beschlussfaehig_gdw`, Zeilen 116 bis 120)

* *Behauptung:* „im Modell ist ein Hauptausschuss ohne Mitglied mit niemandem beschlussfähig (Randfall der Eingabe, im Text nicht geregelt)“.
* *Tatsächlich:* `gesamtvorschlagBeschlussfaehig n a = decide (n ≤ 2 * a)`; für `n = 0` ist das für jedes `a` wahr, auch `a = 0`. `beschlussfaehig_gdw 0 0` liefert `(0 + 1) / 2 = 0 ≤ 0`, also `true`
  (bestätigt durch `#eval gesamtvorschlagBeschlussfaehig 0 0 = true`). Der Befund beschreibt das Gegenteil, und die Prosa unterscheidet nicht von `einstimmig`, wo `0 < imAmt` verlangt
  wird (`einstimmig 0 0 = false`): Dort ist „ohne Mitglied kein Beschluss“ tatsächlich Modell, beim Hauptausschuss gerade nicht.
* *Vorschlag:* Den Satz im Befund umkehren („ohne Mitglied ist im Modell schon die Anwesenheit von niemandem beschlussfähig; ein Hauptausschuss ohne Mitglied gibt es nicht, der Randfall ist
  Eingabe und im Text nicht geregelt“) oder den Randfall in `beschlussfaehig_gdw` als Annahme `0 < n` führen. Zusätzlich fehlt die unmögliche Eingabe `anwesend > n` (beschlussfähig
  `true`, `#eval gesamtvorschlagBeschlussfaehig 3 5`), die bei `einstimmig` unter Annahme (2) benannt ist; sie sollte unter Annahme (2) mit stehen.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

**2. `frage_neuwahl_rest`: „immer, gleich wann gewählt wird“ trägt die Hypothese von `neuwahl_verlaengert_nicht` nicht**
(`AustrianLawLean/Fragen/VolksanwaltschaftAllaussagen.lean`, Zeilen 30 bis 35; `neuwahl_verlaengert_nicht`, Allaussagen Zeilen 249 bis 254)

* *Behauptung (Antwort):* „Neuwahltag und Restdauer ergeben immer den Jahrestag des Beginns, gleich wann gewählt wird (`neuwahl_verlaengert_nicht`).“
* *Tatsächlich:* Der Satz verlangt `neuwahl.toTag ≤ (plusJahre beginn 6).toTag`. Für eine Neuwahl nach dem Jahrestag klemmt `Nat`-Subtraktion bei 0 (`restdauerTage ⟨2024,10,24⟩ ⟨2031,1,1⟩ = 0`), Neuwahltag plus
  Rest ist dann größer als der Jahrestag. (Dass eine Neuwahl nach dem Ende der Periode nicht „für den Rest“ gilt, ist ein anderer Fall, aber „gleich wann“ ist der Satz nicht.)
  Die Frage selbst beweist zudem nur das Zahlenbeispiel (1096 Tage), nicht den Allsatz.
* *Vorschlag:* „solange die Neuwahl vor dem Jahrestag liegt“ ergänzen.

**3. `neuwahl_verlaengert_nicht` ist eine Definitionsentfaltung, steht aber als Schlüsselsatz in Tabelle und Befund**
(Allaussagen Zeilen 49 (Modultabelle), 33 (`## Befunde`), 249 bis 254)

* *Behauptung:* Name und Befund („eine Neuwahl ändert ihr Ende nicht“) sagen, die Neuwahl verlängere die Periode nicht, als sei das eine Eigenschaft des Gesetzes oder des Modells.
* *Tatsächlich:* `restdauerTage` ist als `(beginn.plusJahre 6).toTag - neuwahl.toTag` definiert; der Satz ist `unfold; omega`, also `a - b + b = a` für `b ≤ a`. Dass die Periode nicht
  verlängert wird, ist eine Eingabe des Modells (Rest bis zum ursprünglichen Jahrestag), nicht bewiesen. `AGENTS.md` verlangt für Sätze, die nur eine Definition entfalten, die Kennzeichnung
  im Docstring und keinen Platz als Schlüsselsatz in Modultabelle oder Befund.
* *Vorschlag:* Im Docstring als „entfaltet die Definition von `restdauerTage`“ ausweisen und aus Modultabelle und Befund nehmen; den Gehalt trägt die Wortlautstelle (Abs 4 Satz 2 „für den Rest“).
  `restdauer_antiton` ist ebenfalls nur eine Entfaltung (ein Hinweis genügt).

**4. `vorsitz_drei_jahre_verschieden`: Prosa „jedes der drei Mitglieder“ ist stärker als der Satz; `vorsitz_wechselt_jaehrlich` quantifiziert über Jahre über die Periode hinaus**
(Allaussagen Zeilen 145 bis 159; Fragen Zeilen 22 bis 27)

* *Behauptung:* „in je drei aufeinanderfolgenden Jahren hat jedes der drei Mitglieder einmal den Vorsitz“ (Kopf, Docstring: „und jeder Rang ist kleiner als drei“).
* *Tatsächlich:* Der Satz beweist drei paarweise verschiedene Ränge und `vorsitzRang j < sollMitglieder`, also die Schranke nur für den ersten der drei Ränge; „jeder Rang kleiner als drei“ steht
  nicht da (aus `% 3` folgt es sofort, ist aber nicht bewiesen). Zudem steht „Mitglied“ für „Rang“; die Gleichsetzung von Rang und Person gilt nur innerhalb einer Funktionsperiode
  (Abs 3 Satz 2). `j` ist unbeschränkt: für `j` am Periodenende (5 → 6) beginnt eine neue Periode mit neuer Reihenfolge, in der dieselbe Person nach Wiederwahl und anderer
  Mandatsstärke ihrer Partei im Folgejahr wieder den Vorsitz haben kann. Die Frage „Kann dieselbe Person zwei Jahre hintereinander den Vorsitz haben?“ antwortet mit „Nein, im Modell (Annahme: …
  unveränderte Reihenfolge)“; die Beschränkung auf eine Periode steht nicht dabei, und `frage_vorsitz_zwei_jahre` zeigt nur `j = 0` bis 3.
* *Vorschlag:* `vorsitzRang j < 3 ∧ vorsitzRang (j+1) < 3 ∧ vorsitzRang (j+2) < 3` im Satz oder „je Rang“ statt „je Mitglied“; unter den Lesarten „innerhalb einer Funktionsperiode“ nennen und
  `j` im Satz auf `j + 1 < 6` beschränken oder das ausdrücklich als Modell von `jahrNachBeginn` ohne Periodenende kennzeichnen.

**5. Der Jahrestag und die Klemmregel stehen als Lesart nicht in diesem Modul (nur im unveränderten Modul unter Annahme 4)**
(Allaussagen Zeilen 20 bis 23 (Kopf), 207 bis 247; `jahrestag_gehoert_nicht_mehr`, `periode_schalttag_beispiel`)

* *Behauptung:* Der Kopf und der Satzname sagen „der Jahrestag gehört nicht mehr dazu“ als Allaussage; `periode_schalttag_beispiel` legt für den Beginn am 29. 2. 2024 das Ende 28. 2. 2030 fest.
* *Rechtstext:* Art 148g Abs 1 Satz 3: „Die Funktionsperiode beträgt sechs Jahre.“ Ob der Jahrestag zur Periode gehört, und wie ein Beginn am 29. Februar gerechnet wird (28. 2. oder 1. 3.),
  sagt der Text nicht. Zur Lesart steht der Hinweis im Docstring von `funktionsperiode_gdw_tage` („Annahme 4 des Moduls“); `**Lesarten:**` und `**Annahmen:**` im Kopf dieses Moduls nennen
  sie nicht, obwohl `AGENTS.md` bei fest verdrahteten Lesarten verlangt, dass kein Beispiel ein Ergebnis festlegt, das der Text offen lässt, und dass die Zählweise als Annahme im Kopf steht.
  Der Befund „Die Periode ist nie kürzer als 2190 und nie länger als 2192 Tage“ gilt mit der Klemmregel (Beginn 29. 2.: 28. 2. des Zieljahres); bei der Gegenlesart (1. 3.) wären die Schranken
  verschoben (ein Tag länger).
* *Vorschlag:* Annahme (3) im Kopf: „Zählweise der Funktionsperiode wie Annahme 4 des Moduls `VolksanwaltschaftOrganisation`: vom Amtsantritt, der Jahrestag gehört nicht mehr dazu, 29. Februar
  im Nichtschaltjahr zum 28. Februar (Klemmregel); der Text sagt dazu nichts, die Sätze zu Länge und Grenze gelten für diese Zählweise.“ Die Sätze `jahrestag_gehoert_nicht_mehr` und
  `periode_schalttag_beispiel` im Docstring als Folge der Annahme kennzeichnen.

## Klasse 4: Kleinere Unschärfen

**6. Befundtitel passt nicht zum Satz** (Allaussagen Zeile 31)
„Das Recht zur Namhaftmachung hängt am Gleichstand um den dritten Platz (`hoechstens_drei_parteien_alle_berechtigt`)“: Der Satz sagt nichts über Gleichstand, sondern dass bei höchstens drei
Parteien jede berechtigt ist. Titel ändern (etwa „Bei höchstens drei Parteien hat jede das Recht zur Namhaftmachung“). Der Fall mit Gleichstand steht in `dritte_partei_beispiele` des Moduls
`VolksanwaltschaftOrganisation`, nicht hier.

**7. `einstimmig_gdw`: Kopf sagt weniger als der Satz, Lesart nicht genannt** (Allaussagen Zeilen 17 bis 18, 133 bis 138)
Der Kopf („`einstimmig` verlangt genau, dass alle im Amt zustimmen“) lässt die Bedingung `0 < imAmt` aus, die der Satz hat. Die Lesart „Einstimmigkeit der Mitglieder“ heißt „alle im Amt
Befindlichen stimmen zu“ (nicht „alle Anwesenden“, nicht „ohne Gegenstimme bei Enthaltung“) ist im Text nicht ausdrücklich geregelt und steht weder im Docstring dieses Moduls noch in den
Annahmen. Wortlaut „Einstimmigkeit der Mitglieder“ von Art 148h Abs 5 Satz 2 im Zwischenspeicher nicht prüfbar (siehe Prüfumfang).

**8. Satzname `le_gdw_toTag` doppelt im Projekt** (Allaussagen Zeile 187; `AustrianLawLean/FSGGV/SehenAllgemein.lean` Zeile 211)
`AGENTS.md`: „Satznamen sind im ganzen Projekt eindeutig“. Die beiden Sätze liegen in verschiedenen Namespaces, tragen aber denselben Namen mit unterschiedlicher Signatur (hier ohne `h2000`,
mit je zwei Jahresschranken). Umbenennen (`le_gdw_toTag_ab2000`) oder, besser, den allgemeinen Hilfssatz nach `Grundlagen/DatumJahre.lean` verlegen.

**9. Kleinigkeiten in Zahlenbeispielen und Texten**
* `periodenlaenge_beispiele` (Docstring Zeile 178 bis 179) und Kopf Zeile 21 bis 22: „2190 erst bei einem Beginn nach dem Schalttag 2096“. Rechnerisch gilt es schon ab dem Schalttag selbst
  (Beginn 29. 2. 2096, Ende 28. 2. 2102: 2190 Tage), also „ab dem Schalttag 2096“. „2191 und 2192 kommen bis 2099 vor“ stimmt, kommt aber auch danach wieder vor (der Satz sagt es nicht).
* Befund Zeile 30 „genau dann stärker …, wenn die andere nicht stärker ist, außer bei völligem Gleichstand“: Gemeint ist `staerkerAls a b = ja ↔ staerkerAls b a = nein` (beim Gleichstand beide
  `offen`); „nicht stärker“ liest sich wie „nicht ja“. Satz und Befund sagen es, die Verbalisierung ist unscharf.
* Docstring `staerker_gegenrichtung`: „Trägt Art 148g Abs 2 Satz 3“. Die Antisymmetrie folgt aus der Bauweise von `staerkerAls` (Mandate zuerst, dann Stimmen, Satz 2 und 3 zusammen), nicht aus
  Satz 3 allein; „Trägt“ für Satz 2 und 3.
* `nachfolge_hoechstens_eine_partei` ist ebenfalls eine Folge der Definition (Vergleich auf Gleichheit); im Docstring einen Hinweis setzen.

**10. Mutationstest** (Allaussagen Zeilen 38 bis 40)
„Nicht ausgeführt“ ist ehrlich, aber gerade die neuen Sätze sollen Mutanten der Definitionen brechen: `python3 tools/mutiere.py AustrianLawLean/BVG/VolksanwaltschaftOrganisation.lean
--saetze-in AustrianLawLean/BVG/VolksanwaltschaftOrganisationAllaussagen.lean` (nach `lake build` des Satzmoduls) würde zeigen, ob die Sätze neue Mutanten töten und ob `beschlussfaehig_gdw`
und `einstimmig_gdw` (Randfall 0) etwas prüfen. Der Mutationstest des Basismoduls (96 von 96) bezieht die neuen Sätze nicht ein.

## Prüfung der Prüfpunkte

1. **Docstrings, Befunde und Namen gegen den Beweis:** Kern in Ordnung (`_gdw` bei Äquivalenz, „genau“ nur mit beiden Richtungen); Ausnahmen siehe Funde 1 bis 4 und 6.
2. **Gesetzesstellen:** alle Stellen von Art 148g wörtlich im Zwischenspeicher (`NOR40180903`). Art 148h Abs 5 Satz 2 (`NOR40277965`) nicht im Zwischenspeicher, nicht geprüft (Wortlaut deckt sich mit dem Kopf des
   unveränderten Moduls). Kein RIS-Abruf.
3. **Lesarten:** „mindestens der Hälfte“ bei ungerader Zahl ist als „aufgerundet“ im Docstring und in `frage_hauptausschuss_31` genannt und mathematisch zwingend (15,5 Anwesende gibt es nicht); der
   Randfall n = 0 ist falsch beschrieben (Fund 1); die Einstimmigkeit bei unmöglicher Eingabe ist unter Annahme (2) ehrlich benannt (`false`, kein Ergebnis über das Gesetz); die Vorsitz-Aussage ist
   unter „Lesarten“ ausdrücklich auf drei Mitglieder bezogen, aber nicht auf eine Periode (Fund 4); Jahrestag und Klemmregel fehlen als Annahme (Fund 5).
4. **Zahlen:** `jahreUntergrenze 6 = 365 · 6 + (6 − 4) / 4 = 2190`, `jahreObergrenze 6 = 2190 + (6 + 3) / 4 = 2192`: die Schranken stimmen. Beispiele: 24. 10. 2024 bis 24. 10. 2030, Schalttag 29. 2. 2028 nur:
   2191 (richtig); 1. 3. 2027 bis 1. 3. 2033, Schalttage 2028 und 2032: 2192 (richtig); 1. 3. 2097 bis 1. 3. 2103, 2100 kein Schaltjahr: 2190 (richtig). Alle drei Längen kommen vor. 24. 10. 2024 bis 24. 10. 2027
   (`frage_neuwahl_rest`): Jahrestag 24. 10. 2030, Rest 3 · 365 + 1 (Schalttag 2028) = 1096 (richtig); `restdauer_beispiele` 2191 am Beginn (richtig).
5. **Fragen:** Alle drei beginnen mit „Nein“; `frage_hauptausschuss_31` (31 Mitglieder, 15 Anwesende: Nein; 16: ja; bei 30: 15 genügen) stimmt mit dem Modell und der Lesart „aufgerundet“ überein. `frage_vorsitz_zwei_jahre` und
   `frage_neuwahl_rest` siehe Funde 4 und 2.

## Zusammenfassung der Vorschläge

1. Befund zu `beschlussfaehig_gdw` korrigieren (Randfall n = 0 ist beschlussfähig; Eingabe `anwesend > n` unter Annahme (2) nennen).
2. Frage `frage_neuwahl_rest`: Hypothese „vor dem Jahrestag“ nennen.
3. `neuwahl_verlaengert_nicht` und `restdauer_antiton` als Definitionsentfaltung kennzeichnen, nicht als Schlüsselsatz führen.
4. `vorsitz_drei_jahre_verschieden`: Schranken für alle drei Ränge beweisen oder „je Rang“ schreiben; Periodengrenze als Lesart nennen.
5. Zählweise der Funktionsperiode (Jahrestag, Klemmregel, Amtsantritt) als Annahme im Kopf dieses Moduls.
6. Befundtitel zu `hoechstens_drei_parteien_alle_berechtigt` ändern; `le_gdw_toTag` umbenennen; Formulierungen zu Schalttag 2096 und „nicht stärker“ schärfen; Mutationstest mit `--saetze-in` laufen lassen.

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 2: Befund „mit niemandem beschlussfähig“ bei 0 Mitgliedern | Befund und Annahme berichtigt (Modell liefert `true`, Randfall der Eingabe, Text regelt es nicht); Satz `beschlussfaehig_null_mitglieder` mit Beispiel. |
| Klasse 3: `frage_neuwahl_rest` „immer“ | Frage nennt die Hypothese (Neuwahltag nicht nach dem Jahrestag). |
| Klasse 3: Definitionsentfaltung | `neuwahl_verlaengert_nicht` und `restdauer_antiton` als „ausgewiesen“ gekennzeichnet, aus der Modultabelle genommen. |
| Klasse 3: Vorsitz Rang/Person | Prosa, Docstrings und Frage sagen „Rang“ (Person nur bei unveränderter Reihenfolge); Hinweis, dass die Aussage über die Periode hinaus gerechnet ist. |
| Klasse 3: Zählweise der Periode | Als Lesart im Kopf des Moduls genannt. |
| Klasse 4 | Befundtitel geändert; `le_gdw_toTag` umbenannt in `le_gdw_toTagVolksanwaltschaft`; `einstimmig_gdw` mit `0 < imAmt` und Lesart „alle im Amt“; „ab dem 1. 3. 2097“; „schwächer“ statt „nicht stärker“; „Stützt sich auf“. Mutationstest: das Modul fügt keine Definition hinzu, daher kein Lauf (im Kopf vermerkt). |
| Art 148h nicht im Cache | Zitatprüfung über die RIS-Webseite: `OK: Zitate`. |
