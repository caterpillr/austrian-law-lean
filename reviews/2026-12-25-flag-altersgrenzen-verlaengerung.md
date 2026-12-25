# Semantisches Review vom 25. Dezember 2026: FLAG Altersgrenzen, Verlängerungen, Studienzeit, Ausschlüsse (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/FLAG/Verlaengerung.lean`, `Ueberbrueckung.lean`, `Studienzeit.lean`, `Ausschluss.lean`,
`AustrianLawLean/Fragen/FamilienbeihilfeVerlaengerung.lean`.

## Prüfumfang

* Zuerst Gesetzestext (§§ 2, 5, 8, 55 FLAG, frühere Fassungen von § 2), Fragentexte und Signaturen gelesen und Antworten und Grenztage
  notiert, dann mit dem Modell verglichen. § 10 wurde erst beim Vergleich nachgelesen.
* Rechtsprechung: die am 25. 12. 2026 gespeicherten Abfragen; die Abfrage zu lit i (4 Treffer) wiederholt, gleiches Ergebnis.
* Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet.
* Grenztage ohne Abweichung: Matura 15. 6. und 30. 6. 2026 (lit d bis Oktober), Zivildienstende 30. 6. und 29. 6. (lit e), geboren 15. 3. 2002
  (bis März 2027), geboren 1. 3. 2002 (je nach Lesart März oder Februar 2027). Abweichung beim Ausschluss der Grundversorgung (1.3).
* Prüfblatt: § 2a („keine Wirkung“ auf diese Funktionen: bestätigt), § 26 (bestätigt), § 10 (Abs 2 wirkt auch auf § 2 Abs 10, siehe 1.3).
  Außerdem fehlt bei „§ 55 gelesen“ der Abs 43 (siehe 1.1).

**Funde: Klasse 1: 3, Klasse 2: 6, Klasse 3: 4, Klasse 4: 7.**

## Klasse 1: Falsches Ergebnis

**1.1 § 5 Abs 1 lit e gilt nur für 2020 und wird ab 2026 abgezogen**
`Ausschluss.lean`, `massgeblich`, `ausgenommene_einkuenfte_kuerzen_nie`, Befund „Ausgenommenes Einkommen kürzt nie“.
`NOR40269644` trägt den Hinweis „Abs. 1 lit. e ist nur in Bezug auf das Kalenderjahr 2020 anzuwenden (vgl. § 55 Abs. 43)“. Die Funktion rechnet
nur ab 2026 und zieht `pauschalentschaedigung` ab. Das Beispiel `massgeblich 2026 ⟨20000, 1000, 1000, 500, 200, 88⟩` ergibt 17 212, richtig
sind 17 300 (über der Grenze).
Vorschlag: Feld und Abzug streichen; Zitat, Befund, Beispiel, Satz und Prüfblatt anpassen und unter „Geltungsbeginn“ den § 55 Abs 43 nennen.

**1.2 § 2 Abs 9 erfasst lit k nicht**
`Verlaengerung.lean`, `litK`, `mitGrenze25`.
Abs 9 verlängert nur „Abs. 1 lit. b und lit. d bis j“. `litK` läuft über `mitGrenze25` und gibt mit `covidMoeglich := true` nach der
Vollendung des 25. Lebensjahres `offen`, richtig ist `nein`.
Vorschlag: `litK` ohne COVID-Zweig deckeln; ein Beispiel dazu.

**1.3 § 2 Abs 10 wirkt nach § 10 Abs 2 erst nach Ablauf des Oktober 2026**
`Ausschluss.lean`, `grundversorgungSchliesstAus`; `Fragen`, `frage_grundversorgung`.
§ 10 Abs 2: Der Anspruch „erlischt mit Ablauf des Monats, in dem […] ein Ausschließungsgrund hinzukommt“. Der Ausschluss kommt am
17. 10. 2026 hinzu, § 55 Abs 73 ordnet nichts anderes an. Wer die Beihilfe bezieht, hat sie noch für Oktober. Das Modell antwortet für den
17. bis 31. 10. `true`, und die Frage („seit Herbst 2026“) sagt „ab dem 17. Oktober 2026 nicht mehr“. Die anderen Module dieses Pakets rechnen
nach Monaten.
Vorschlag: nach Monaten rechnen (für laufende Ansprüche Ausschluss ab November 2026; ebenso endet der Anspruch bei späterem Beginn der
Grundversorgung erst mit Monatsende); für einen erst im Oktober entstehenden Anspruch die Lesart nennen oder `offen`; Antwort, Befund und
Grenzbeispiele (31. 10. und 1. 11.) anpassen.

## Klasse 2: Fehlende Voraussetzung oder irreführend

**2.1 Anstaltspflege: „gilt nicht als aufgehoben“ setzt eine bestehende Zugehörigkeit voraus**
`Ausschluss.lean`, `haushaltszugehoerig` (`.anstaltspflege`), `anstaltspflege_grenze`.
§ 2 Abs 5 Satz 2 erhält eine Haushaltszugehörigkeit, er begründet keine. Das Modell gibt `.ja` auch bei `gemeinsameWirtschaft = .nein` und
beweist das als Befund („unabhängig davon, ob sonst gemeinsam gewirtschaftet wird“): Ein Kind, das nie zum Haushalt gehörte, gehört durch
Zahlen von 171,80 € dazu. lit a und b verknüpfen dagegen mit `und`. Außerdem fehlen „wegen eines Leidens oder Gebrechens“ und „nicht nur
vorübergehend“ als Eingaben.
Vorschlag: Eingabe „gehörte vorher zum Haushalt“ (Wertung) mit `und`, die zwei Merkmale als Wertung oder ausgewiesene Annahme (auch in der
Frage „lebt dauerhaft in einer Anstalt“); Docstring des Satzes anpassen.

**2.2 lit j fragt nicht, ob noch studiert wird**
`Verlaengerung.lean`, `Langstudium`, `litJ`; `frage_medizin_mit_24`.
Keine Eingabe für die laufende Berufsausbildung: Wer das Studium mit 22 abgebrochen hat, bekommt bis 25 `ja`, solange die Studiendauer
rechnerisch nicht überschritten und der erstmögliche Abschluss nicht erreicht ist. lit g und k verlangen die Ausbildung.
Vorschlag: Feld `studiertImMonat : Wertung`; in der Antwort „solange Sie studieren“.

**2.3 lit i: stille Lesart, dass die Ausbildung nach dem 24er-Monat enden darf**
`Verlaengerung.lean`, `Elternfall`, `litI`.
Geprüft wird nur die Ausbildung im Monat der Vollendung des 24. Lebensjahres. Endet sie danach, bleibt `ja` bis 25. Der Text nennt die
Ausbildung nur für diesen Monat, sagt aber „bis längstens“; dass der Anspruch ohne Ausbildung weiterläuft, steht nirgends.
Vorschlag: Eingabe „in Berufsausbildung im abgefragten Monat“; fehlt sie, `offen`, mit Eintrag unter „Lesarten“.

**2.4 Offene Studienzeit wird auf `Bool` gepresst**
`Dienstfall`, `Elternfall`, `Hilfsfall` (`inStudiendauer : Bool`), `toleranzsemester_hilft_nicht_bei_litJ` (`== some .ja`).
`studienzeit` gibt beim Auslandsstudium oder bei getrennten Behinderungen `offen`. lit g, i und k können das nicht aufnehmen; wer wie im Satz
`== some .ja` rechnet, macht daraus `nein`.
Vorschlag: `inStudiendauer : Wertung`, mit `und` in das Ergebnis.

**2.5 § 2 Abs 10 Satz 3 nimmt die Person aus, das Modell nur das behinderte Kind**
`Ausschluss.lean`, `grundversorgungSchliesstAus`, „Lesarten“.
„Ausgenommen […] sind Personen, deren Kind […] erheblich behindert ist.“ Bezieht die Person Grundversorgung und hat ein behindertes und ein
nicht behindertes Kind, sagt das Modell für das zweite `true`. Der Wortlaut lässt auch zu, dass die Person insgesamt ausgenommen ist. Die
Lesart ist nicht genannt.
Vorschlag: Eingabe „Person hat ein anderes erheblich behindertes Kind“, dann `offen`.

**2.6 COVID-Verlängerung bleibt unbegrenzt offen**
`mitGrenze25`, `mitAltersgrenze`.
Abs 9 verlängert um längstens sechs Monate bzw. ein Semester oder Ausbildungsjahr. Mit `covidMoeglich := true` ist das Ergebnis auch Jahre
nach der Altersgrenze `offen`, obwohl `nein` feststeht.
Vorschlag: `offen` nur bis höchstens zwölf Monate nach dem Vollendungsmonat (bei lit d bis g ohne Studium sechs), danach `nein`.

## Klasse 3: Kleiner

* **3.1** `Verlaengerung.lean`, Beispiel zu lit i: „Kind am Vollendungstag geboren zählt nicht“ (`⟨.ja, some ⟨2026, 3, 15⟩, false, …⟩`). Wer an
  diesem Tag gebiert, war an diesem Tag schwanger; die Eingabe `schwangerAm24Geburtstag = false` widerspricht dem. Vorschlag: Geburt am
  Vollendungstag als Schwangerschaft werten.
* **3.2** `verlaengerung_nie_ueber_25` spricht von lit g, i, j und k, beweist aber nur etwas über die Hilfsfunktion `mitGrenze25`. Vorschlag:
  je ein Satz für `litG`, `litI`, `litJ`, `litK` oder den Docstring einschränken.
* **3.3** `toleranzsemester_hilft_nicht_bei_litJ`: dass die Studentin für lit j über der Dauer ist, wird als `dauerUeberschritten := true`
  eingegeben, nicht aus demselben Studienlauf hergeleitet. Der „Rechtsprechungssatz“ zeigt nur, dass `litJ` das Feld liest. Vorschlag: eine
  Funktion, die aus `Studienlauf.ueberschreitung > 0` die Überschreitung der gesetzlichen Studiendauer ableitet, oder Docstring abschwächen.
* **3.4** `massgeblich`: Teilbeträge, die zusammen mehr als `zuVersteuern` sind, klemmen still auf 0. Vorschlag: dann `none`.

## Klasse 4: Prosa

* **4.1** `litC`: Docstring „ab dem Monat nach der Vollendung des 18.“, der Code (`l.ab 18`) zählt den Vollendungsmonat mit.
* **4.2** `litG_ohne_ausbildung_bei_24`: Der Docstring ist verdreht („Vor dem 24. Lebensjahr hat eine Dienstleistende …“), und die Eingabe
  enthält nichts über die Ausbildung beim 24. Geburtstag.
* **4.3** `nach_der_dauer_zaehlt_nicht` ist `rfl`, steht aber als Befund und in der Modultabelle (AGENTS.md: als ausgewiesen kennzeichnen).
* **4.4** `Ueberbrueckung.lean`, „Rechtsprechung“: L01 sagt, dass die weitere Berufsausbildung keinen positiven Schulabschluss voraussetzen muss;
  „der Abschluss muss nicht positiv sein“ verkürzt das.
* **4.5** `litD` und `litE` prüfen die Volljährigkeit nicht und geben nach vier Monaten auch für Minderjährige `nein` (Anspruch dann nach lit a).
  Als Annahme nennen.
* **4.6** `frage_drei_monate_krank`: Annahme „unter 24“ fehlt. `erhoehungBleibt`: nennen, dass offen ist, welches „Einkommen“ § 8 Abs 6a meint
  (mit oder ohne die Ausnahmen des § 5 Abs 1).
* **4.7** `Studienzeit.lean`, „Geltungsbeginn“: `nachweisErbracht` „setzt ein Studienjahr seither voraus“, hat aber keinen Zeitparameter; als
  Annahme formulieren.

## Ohne Befund

Zitate von lit c, g, i, j, k, d, e gegen `NOR40280887` (Sichtprüfung); Rechtssätze Ra 2022/16/0044 (L01), Ra 2018/16/0105 (L01), Ra
2023/16/0125 (L03), Ra 2023/16/0077 (L01, L02), Ra 2023/16/0018 (L04), Ra 2020/16/0124 (L01); die Schwellen der §§ 2 Abs 5, 6 und 8 Abs 5;
der Studiennachweis; `behinderungEinzeln`/`behinderungSumme` mit der offenen Antwort.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | Lit e aus `Ausschluss.Jahreseinkommen` und `massgeblich` entfernt (§ 55 Abs 43, nur 2020); Satz, Beispiele, Kopf angepasst. |
| 1.2 | `Verlaengerung.litK` rechnet ohne COVID-19-Ausgang; Beispiel. |
| 1.3 | `grundversorgungSchliesstAus` rechnet nach Kalendermonaten mit § 10 Abs 2 (bestehender Anspruch bis Monatsende, neuer im Monat `offen`); Frage neu. |
| 2.1 | Anstaltspflege verlangt vorherige Haushaltszugehörigkeit und nicht nur vorübergehendes Leiden als Eingaben. |
| 2.2 | `Langstudium.studiertImMonat` ergänzt. |
| 2.3 | `Elternfall.inAusbildungImMonat`: beendet ergibt `offen`; als Lesart geführt. |
| 2.4 | `inStudiendauer` ist in lit g, i, k eine `Wertung`. |
| 2.5 | Weiteres erheblich behindertes Kind als Eingabe, Ergebnis `offen`. |
| 2.6 | COVID-19-`offen` nur bis zwölf Monate nach der Altersgrenze (deckt auch die Fälle mit höchstens sechs Monaten; dort also teils `offen` statt `nein`). |
| 3.1 | Geburt am Vollendungstag zählt (Lesart, Beispiel). |
| 3.2 | Satz heißt `mitAltersgrenze_nie_ja` und sagt, dass er den gemeinsamen Deckel betrifft. |
| 3.3 | `dauerUeberschritten` wird aus dem Studienlauf abgeleitet. |
| 3.4 | Unmögliche Teilbeträge ergeben `none`. |
| 4.1, 4.2 | Docstrings berichtigt. |
| 4.3 | Als ausgewiesen gekennzeichnet, nicht mehr in Befunden und Modultabelle. |
| 4.4 | Rechtssatz L01 näher am Wortlaut wiedergegeben. |
| 4.5 | Volljährigkeit als Voraussetzung in `FLAG/Ueberbrueckung.lean` genannt. |
| 4.6 | Frage nennt „unter 24“; offene Einkommensart zu § 8 Abs 6a als Lesart genannt. |
| 4.7 | Kopf sagt, dass `nachweisErbracht` keinen Zeitparameter hat. |
