# Review: § 6 Abs 2, 3 und 5 FLAG (volljährige Vollwaisen, Kinder ohne Unterhalt), 28. 12. 2026

Stand: Module und Fragen bauen mit `--wfail`. lit a–d und f–k Buchstabe für Buchstabe gegen § 2 Abs 1 verglichen: Die
wiederverwendeten Funktionen passen (Altersgrenzen, Dienstliste, Studiendauer). Die sechs Antworten in `Fragen/` stimmen mit
der eigenen Lösung aus dem Text überein (Einschränkung: Fund 5). Kein Fehler in Richtung oder Grenzwert gefunden.

## Funde nach Schwere

1. **Materialien falsch zugeordnet** (`FLAG/WaisenVolljaehrig.lean`, `## Materialien`).
   Das Modul sagt, ‚die dort beschriebenen Regelungen‘ (Sonderregelung zum eigenen Haushalt) gälten auch für Vollwaisen. AB 292:
   „Diese Regelungen sollen in Bezug auf alle Kinder gelten, … sowie in Bezug auf Vollwaisen.“ steht **vor** dem Haushaltsabsatz
   und meint Beitrag und gänzliche öffentliche Tragung. *Vorschlag:* Satz berichtigen; die Geltung des Haushaltszusatzes für
   Vollwaisen auf den Wortlaut der lit d stützen („sofern die Vollwaise nicht …“).
2. **Erhebliche Behinderung hängt am Buchstaben statt an der Person** (`behindert`, `grundversorgungErgebnis`).
   Nachgerechnet, mit Grundversorgung: Studium (lit a) `nein`, lit k `nein`, lit g mit `true` `offen`. Eine erheblich behinderte
   Person erhält über lit a, c, f, h–k ein festes `nein`, obwohl § 2 Abs 10 Satz 3 („deren Kind … erheblich behindert ist“) nach
   der eigenen Lesart `offen` ist. *Vorschlag:* Feld `erheblichBehindert : Wertung` in die Lage (oder Parameter von `anspruch`).
3. **§ 5 Abs 3 fehlt** (`abs1`). „Kein Anspruch auf Familienbeihilfe besteht für Kinder, die sich ständig im Ausland aufhalten.“
   § 6 Abs 1 lit a genügt ein Wohnsitz **oder** gewöhnlicher Aufenthalt; mit Inlandswohnsitz und ständigem Auslandsaufenthalt
   fängt das nur die Wertung zum Lebensmittelpunkt ab. Das Prüfblatt (‚deckt sich mit lit a‘) trifft nicht zu.
   *Vorschlag:* Eingabe `staendigImAusland`, sonst unter `## Nicht modelliert` nennen; Prüfblatt berichtigen. § 5 Abs 2 deckt
   lit b, § 5 Abs 4 die Auslandsbeihilfe.
4. **Strafvollzug: Materialien nur halb angewandt** (Lesarten, `strafvollzug_vollwaise`). Mit AB 292 („soll ein Eigenanspruch
   der betroffenen Personen ausgeschlossen werden“) wird lit d ausgeschlossen; für die Vollwaise in lit a–c, f–k steht trotzdem
   `ja`, wenn `unterhaltGanzOeffentlich = false`. Dass derselbe Satz dort dagegen spricht, sagt das Modul nicht. „Dies gilt
   nicht“ kann nach dem Satzbau auch nur den Haushaltszusatz meinen; die Lesart ist genannt. *Vorschlag:* im Befund ergänzen
   oder für Vollwaisen im Vollzug `offen`.
5. **Frage 3 nennt die entscheidende Voraussetzung nicht** (`Fragen/FamilienbeihilfeWaisen.lean`). Weder ‚Vollwaise‘ noch
   ‚Eltern zahlen nicht überwiegend‘; der Beweis nimmt `musterWaise`. Zahlen die Eltern überwiegend, ist die Antwort `nein`.
   *Vorschlag:* ‚Ihre Eltern sind gestorben …‘ voranstellen.
6. **§ 6 Abs 5 Satz 2 verweist nur auf „(Abs. 1 und 3)“**, nicht auf Abs 2, betrifft aber Volljährige. Das Modul zitiert die
   Stelle, führt die Frage aber nicht. *Vorschlag:* zu den Wortlautfragen. „Erheblich behinderte Kinder im Sinne des § 2 Abs. 1
   lit. c“ ohne eigenes Merkmal ist vertretbar (§ 8 Abs 5: dauernd außerstande braucht keine 50 vH).
7. **Eingaben ohne Bedeutung für § 6.** `Dienstfall.litLBezogenVor24` muss hier „nach lit. k“ heißen (§ 6 Abs 2 lit f letzter
   Satz), allenfalls auch lit l über die Eltern; kein Docstring sagt das. Ebenso fehlt der Hinweis, dass die Merkmale den
   Anspruchsmonat nach § 10 Abs 2 meinen (Ausschluss wirkt erst ab dem Folgemonat); im Prüfblatt steht ‚ohne Wirkung‘.
8. **COVID:** Bei überschrittener Studiendauer innerhalb der Altersgrenze gibt lit a trotz `covidMoeglich` `nein`
   (§ 6 Abs 7 lit b verlängert auch die Studiendauer). Praktisch überholt. *Vorschlag:* `offen` oder die Grenze im Kopf nennen.
9. **Sätze:** Alle drei halten, was Name und Docstring zum modellierten Ausschnitt sagen, sind aber nahe am Entfalten der
   Definition (`litD_haushalt_statt_unterhalt` ist ein `simp [litD]`). `ab25_nur_litD`: ‚für jedes gültige Geburtsdatum, siehe das
   Beispiel‘ belegt ein einzelnes Datum nicht; `h24` beweisen oder den Zusatz streichen. Ein Rechtsprechungssatz mit ECLI fehlt
   (AGENTS 2 B 2). Etwa: Satz zu Ro 2019/16/0015 oder 2009/16/0087, sofern er über den Text hinausgeht.

## Ohne Befund

lit d mit eigenem Haushalt und voller öffentlicher Tragung; Vollwaise voll öffentlich erhalten außerhalb lit d `offen`;
§ 6 Abs 6 nur gegen Abs 5; Grundversorgung vor 17. 10. 2026 `none`; § 6 Abs 7 nennt lit j und k nicht (lit d auch nicht).

## Prüfblatt-Stichproben

§ 26: ohne Wirkung, bestätigt. § 10: Abs 1, 3–5 ohne Wirkung auf den Grund; Abs 2 Satz 2 siehe Fund 7. § 5 Abs 3: siehe Fund 3.
Abfrage „FamLAG 1967 §6 Abs2 litd“ (VwGH) wiederholt: 44 Treffer wie angegeben; die vier neuesten gelesen (Eintritt der
Behinderung, Bindung an Gutachten), keine abweichende Lesart.

## Erledigung

1. Behoben: Materialien neu geordnet; der Haushaltszusatz für Vollwaisen stützt sich auf den Wortlaut der lit d.
2. Behoben: `Person.erheblichBehindert` gilt für alle Buchstaben (lit b, lit g, § 2 Abs 10 Satz 3).
3. Behoben: § 5 Abs 3 als `Person.staendigImAusland`; in `FLAG.Waisen` für Minderjährige als nicht abgefragt genannt.
4. Behoben: Vollwaise im Strafvollzug außerhalb lit d `offen`; neuer Satz `strafvollzug_vollwaise_nie_ja`.
5. Behoben: Frage 3 nennt den Tod der Eltern.
6. Behoben: Verweis „(Abs. 1 und 3)“ in den Lesarten genannt.
7. Behoben: Docstring zu `litLBezogenVor24`, § 10 Abs 2 im Kopf.
8. Im Kopf genannt (Verlängerung der Studiendauer nicht modelliert), nicht gerechnet.
9. Zusatz zu `h24` berichtigt; `litD_haushalt_statt_unterhalt` trägt VwGH Ro 2019/16/0015 als Rechtsprechungssatz.
