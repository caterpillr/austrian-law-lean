# Review: Paket StEG 2005 (Haftentschädigung), Anspruch, Höhe, Verfahren, Fall 6.24, Fragen

Reviewer: Claude-Subagent (Gemini nicht verfügbar)
Datum: 2026-12-17
Gegenstand: `AustrianLawLean/StEG/Anspruch.lean`, `AustrianLawLean/StEG/Hoehe.lean`, `AustrianLawLean/StEG/Verfahren.lean`,
`AustrianLawLean/Faelle/Haftentschaedigung.lean`, `AustrianLawLean/Fragen/Haftentschaedigung.lean`.
Quellen: Normtexte aus `.ris-cache/` (NOR40057724, NOR40124551 bis 40124553, NOR40057727, 40057729 bis 40057735), Rechtssatz- und
Entscheidungstexte aus dem Abruf zum Paket (RS0122965, RS0131057, RS0131058, RS0123972, RS0123973, RS0087692, RS0124097, RS0134100,
RS0126070, RS0126596, 1 Ob 116/17s, 1 Ob 152/16h, 1 Ob 197/19f, 1 Ob 87/23k). Kein Netz. Es wurde nichts gebaut und nichts geändert.

## Was geprüft wurde und stimmt

* Alle „…“-Zitate der drei Module stimmen wörtlich mit den Normtexten überein (§§ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 Satz 1, 11, 12 Abs 2).
  Die »…«-Zitate der Rechtssätze RS0122965, RS0131057, RS0131058, RS0123973, RS0123972, RS0087692, RS0124097, RS0134100, RS0126070 und
  RS0126596 stehen im Rechtssatztext; das Beisatz-Zitat T3 (1 Ob 116/17s) stimmt mit der RIS-Fassung überein.
* § 3 Abs 1: Die Zuordnung der Ausschlüsse zu den Haftarten ist richtig (Z 1 alle drei, Z 2 und 3 nur ungerechtfertigte Haft, Z 4 nur
  Wiederaufnahme, Z 5 ungerechtfertigte Haft und Wiederaufnahme); `ausschluss`, `anspruch_ohne_ausschluss`,
  `wiederaufnahme_anspruch_ohne_ausschluss` und `gesetzwidrig_nie_ausgeschlossen` bilden das ab.
* § 5 Abs 2: Die Grenzen 20 und 50 Euro sind inklusive (`mindestens`, `höchstens`), beidseitig durch `grenze_ein_tag` abgesichert.
* § 4 Abs 2, § 3 Abs 2 Satz 2, § 10 (Bindung stärker als Wertung) und „feststehend schlägt offen“ in `pruefeArt` sind richtig umgesetzt;
  `pruefeArt_offen_gdw`, `_monoton` und `_exakt` tragen ihre Namen.
* Zahlen gegengerechnet: 2. März bis 29. Juni 2026 sind 120 Tage (30 + 30 + 31 + 29), 120 minus 20 gleich 100 Tage, 1. bis 10. Oktober/November
  gleich 40 Tage, 15. September 2029 plus 40 Tage gleich 25. Oktober 2029; 90 Tage von 1. Dezember 2028 bis 1. März 2029, 89 Tage von
  1. Februar bis 1. Mai 2029; 20. April 2029 plus 89 Tage gleich 18. Juli 2029.
* Übergangsrecht: § 14 Abs 3 (idF BGBl. I Nr. 111/2010) wird in 1 Ob 116/17s und in der Berufungsbegründung dort wiedergegeben: § 2 Abs 1 Z 2,
  § 3 Abs 1 Z 3 bis 5, Abs 2 und 3 sowie § 5 Abs 2 idF BBG 2011 gelten, wenn der Entzug der persönlichen Freiheit nach dem 31. Dezember 2010
  begonnen hat; vorher gilt die Stammfassung (1 Ob 116/17s: Untersuchungshaft 2010 nach Stammfassung, Haft 2012 nach BBG 2011). Die Annahme
  „Freiheitsentzug ab 1. 1. 2011“ ist damit für die Beträge, die Loslösung und § 3 Abs 1 Z 3 bis 5 getragen. Der Wortlaut des § 14 selbst
  steht nicht im Zwischenspeicher (siehe Fund 4.7).
* Spannung RS0122965 gegen 1 Ob 116/17s: richtig dargestellt. 1 Ob 116/17s nennt die frühere Rechtsprechung ausdrücklich „zum StEG 2005 aF“ und
  begründet die Wendung „in Ansehung dieser Handlung“ als Reaktion des Gesetzgebers (ErläutRV 981 BlgNR 24. GP). Das Modell folgt dem Wortlaut und
  der jüngeren Entscheidung (`losgeloest_nicht_ungerechtfertigt`); der Spannungseintrag hat die vier Felder in der geforderten Form.
  1 Ob 197/19f stützt die Lesart („in Ansehung dieser Handlung“ als Tatbestandsvoraussetzung).

## Klasse 1: Fehler im Modell

### 1.1 Fristende von Hand gerechnet, `§ 903 ABGB` wird weder angewandt noch als offene Lesart geführt, obwohl RS0017550 im Repo vorliegt

* **Datei und Stelle:** `StEG/Verfahren.lean` Z. 93 bis 109 (`fristEndeOhneHemmung`, `klagefristEnde`), Z. 54 („Nicht modelliert“), Z. 203 bis 246
  (Beispiele), `Faelle/Haftentschaedigung.lean` Z. 100 bis 107 (`verjaehrung_fall`).
* **Behauptung:** Z. 54: „Ob sie für diese Verjährungsfrist gilt, sagen weder § 8 StEG noch die zitierten Rechtssätze; das Modell rechnet das Datum ohne
  Verschiebung … und nimmt keine Lesart vorweg.“
* **Befund:** Das Modell rechnet `plusJahre … .toTag + Hemmungstage` und vergleicht mit `<`. AGENTS 3.2 verlangt: Fristende nie von Hand rechnen,
  Bausteine mit Kalender aus `Grundlagen/Fristende.lean`; bei Verjährungsfristen ohne ausdrückliche Anordnung ist die Verschiebung eine offene Lesart
  (beide Enden rechnen, dazwischen `offen`). Das Modell entscheidet stattdessen fest „keine Verschiebung“. Das Repo kennt die Rechtsprechung dazu:
  `ABGB/VerjaehrungHemmung.lean` führt RS0017550 („§ 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden“) und
  `endeMitFeiertag`/`endeZivil`; `AHG/Haftung.lean` (Annahme 1) nennt dieselbe Stelle. Die Aussage „sagen weder … noch die zitierten Rechtssätze“
  ist daher nur wörtlich wahr und führt in die Irre. Dazu kommt: Die bewiesenen Beispiele treffen genau die Fälle, in denen die Verschiebung wirkt:
  * `verjaehrung_fall` (Fall) und der Docstring Z. 100 bis 101: Ende ohne Aufforderung 15. September 2029 ist ein **Samstag**; der Satz beweist
    „am 16. September 2029 (Sonntag) verjährt“.
  * `grenze_zehn_jahre` und `beispiel_zehn_jahre_lesart`: Ende am **1. November 2035 (Allerheiligen, Donnerstag)**, bewiesen als „1. November 2035 nicht
    verjährt, 2. November verjährt“; in der Prosa „endet … am 1. November 2035“ ohne Hinweis auf den Feiertag.
* **Gegenbeispiel:** Klage am Montag, 17. September 2029 ohne Aufforderung: nach RS0017550 (Verschiebung vom Samstag mindestens bei Art 5 FrÜbk, vom
  Sonntag nach dem Wortlaut) rechtzeitig, das Modell sagt `verjaehrt = true`.
* **Vorschlag:** `Grundlagen.Fristende.Ende` verwenden (`Regel.zivilrecht`), Rahmen der Verschiebung als Parameter, `verjaehrt` dreiwertig
  (`Wertung`) mit `Ende.rechtzeitig`; die Grenzfälle Samstag, Sonntag und Feiertag als Beispiele aufnehmen; die Aussage in „Nicht modelliert“
  korrigieren (RS0017550 nennen).

## Klasse 2: falsche Behauptung in der Prosa

### 2.1 „Der Unterschied tritt nur auf, wenn die Rechtskraft mehr als neun Jahre nach der Festnahme eintritt“

* **Datei:** `StEG/Verfahren.lean` Z. 29 (Lesart zur Zehnjahresfrist).
* **Befund:** Das Modell nimmt das **spätere** von Satz-1-Ende und Festnahme plus zehn Jahre. Wer Satz 2 als eigene Frist anstelle von Satz 1 liest, kommt
  auf Festnahme plus zehn Jahre. Beide Lesarten gehen auch dann auseinander, wenn die Kenntnis (bei `zehnJahre` wegen einer nur vorsätzlich begehbaren
  Handlung, Satz 2 Alternative 2) mehr als sieben Jahre nach der Festnahme eintritt: Kenntnis plus drei Jahre liegt dann nach Festnahme plus zehn Jahre.
* **Gegenbeispiel:** Festnahme 1. 11. 2025, Kenntnis 1. 12. 2033, keine Rechtskraft, `zehnJahre := true`: Modell Ende 1. 12. 2036; Lesart „Satz 2 ersetzt
  Satz 1“ Ende 1. 11. 2035. Die Aussage mit „nur“ ist falsch (richtig wäre „unter anderem“). Es fehlt ein Beispielsatz für diese zweite Konstellation.

### 2.2 `unpraejudizielle_antwort_beendet_nicht` und der Befund „eine nicht eindeutige [Antwort verkürzt die Hemmung] nicht“ beweisen den Rechtssatz nicht

* **Datei:** `StEG/Verfahren.lean` Z. 175 bis 191 (Satz), Z. 23 und Z. 45 (Rechtsprechung, Befund).
* **Behauptung:** Satzname und Befund („Eine eindeutige Antwort verkürzt die Hemmung, eine nicht eindeutige nicht (…, RS0126070)“) geben sich als
  Rechtsprechungssatz zu RS0126070 aus.
* **Befund:** Bewiesen ist nur `klagefristEnde {antwort := some z} ≤ klagefristEnde {antwort := none}`: Eine eingegebene Antwort lässt die Frist nie
  länger werden. Ob eine Antwort „eindeutig“ ist, entscheidet der Aufrufer, indem er `none` oder `some` einsetzt; das Modell enthält weder die Wertung
  noch das ›Vergleichsanbot‹-Beispiel des Rechtssatzes. Der Satz sagt außerdem nur „nie länger“ (weakes `≤`), nicht „verkürzt“ (bei `z` nach dem Fristende
  gleich lang). Der Name behauptet mehr als der Beweis (AGENTS 3.2 „Namen halten, was bewiesen ist“).
* **Vorschlag:** Eingabe `antwort` als Art der Antwort (`eindeutig anerkannt/abgelehnt`, `nicht eindeutig`, `keine`) mit `Wertung` oder eigenem
  Konstruktor führen, Satz: nicht eindeutige Antwort gleich keine Antwort, eindeutige beendet früher; Befund und Name entsprechend.

### 2.3 „Die Höhe ist deshalb keine Funktion der Vorhaft“ (RS0124097)

* **Datei:** `StEG/Hoehe.lean` Z. 18.
* **Befund:** Der Rechtssatz sagt: „grundsätzlich nicht“ und „ohne Hinzukommen weiterer Umstände“. Die Prosa macht daraus „deshalb keine Funktion“. Das Modell
  hat ohnehin keinen Parameter für Höhe innerhalb des Rahmens; die Schlussfolgerung geht über den Wortlaut hinaus (Lesart oder Analogie kennzeichnen,
  oder den Rechtssatz nur als Quelle nennen).

## Klasse 3: Lücken und still entschiedene Lesarten

### 3.1 § 3 Abs 1 Z 1: Das Merkmal „mit einer nachfolgenden milderen Strafe oder weniger belastenden Maßnahme“ fehlt

* **Dateien:** `StEG/Hoehe.lean` Z. 12, 23, 55 bis 64; `Fragen/Haftentschaedigung.lean` Z. 22 bis 24 (`frage_anrechnung`);
  `Faelle/Haftentschaedigung.lean` Z. 13, 35.
* **Wortlaut:** „… in den Fällen der gesetzwidrigen Haft, der ungerechtfertigten Haft und der Wiederaufnahme **mit einer nachfolgenden milderen Strafe oder
  weniger belastenden Maßnahme** die Zeit der Anhaltung auf eine Strafe angerechnet wurde“.
* **Befund:** Die Lesarten nennen die tageweise Rechnung („soweit“), aber nicht, dass die Voraussetzung der nachfolgenden milderen Strafe oder Maßnahme
  weggelassen ist. `rahmen tage angerechnet` kennt nur die Zahl angerechneter Tage. Im Fall und in der Frage wird die Anrechnung auf eine Strafe in einem
  **anderen** Verfahren unterstellt (Fall: „Annahme des Falls“), dort ohne nachfolgende mildere Strafe im Sinn der Z 1. Ob das unter Z 1 fällt, ist nicht
  geklärt (auch RS0134100 betrifft nur den Anspruch analog Z 3 nach nachträglicher Strafmilderung).
* **Vorschlag:** Eingabe „Anrechnung bei nachfolgender milderer Strafe oder Maßnahme“ als eigenes Merkmal (Wertung mit `offen`), die Lesart im Kopf nennen;
  Frage 2 mit „Offen“ beginnen oder die Annahme in die Frage schreiben.

### 3.2 Der Rahmen 20 bis 50 Euro wird als absolute Untergrenze behandelt, obwohl § 3 Abs 2 und § 4 Abs 1 die Haftung „mindern oder ganz ausschließen“ bzw. „einschränken“ lassen

* **Dateien:** `StEG/Hoehe.lean` Z. 29 bis 31 und 62 bis 64 (`imRahmen`), Z. 99 bis 101 (`grenze_ein_tag`); `Faelle/Haftentschaedigung.lean` Z. 21 (`betrag_grenzen`:
  „1 999,99 Euro sind zu wenig“); `Fragen/Haftentschaedigung.lean` Z. 18 bis 20 („mindestens und höchstens“).
* **Befund:** Der Fall nennt selbst, dass ein Mitverschulden prüfbar ist (§ 4 Abs 1: „eingeschränkt oder ausgeschlossen“). Das Verhältnis des Mindestbetrags zu
  einer Minderung oder einem Ausschluss ist im Text nicht geregelt; das Modell entscheidet still, dass der Mindestbetrag stets gilt (`imRahmen`: unter 20 Euro
  je Tag „außerhalb“). Die Befunde sagen nur, die Minderung sei „nicht berechnet“, nicht dass der Mindestbetrag dann möglicherweise unterschritten wird.
  Die Frage 1 antwortet auf „mindestens“ mit dem Rahmen ohne diesen Vorbehalt.
* **Vorschlag:** Die Lesart (Mindestbetrag gilt vor oder nach Minderung) als offene Lesart führen (`Wertung` oder Eingabe), Sätze und Fragen mit
  „Rahmen, soweit keine Minderung nach § 3 Abs 2 oder § 4 Abs 1“ einschränken.

### 3.3 Hemmung wirkt außerhalb der Frist: Wiederaufnahme nach Fristende, Aufforderung vor Beginn der Frist

* **Datei:** `StEG/Verfahren.lean` Z. 101 bis 109, Z. 31 bis 33.
* **Befund:** Der Kopf nennt als Grundsatz („Fortlaufhemmung“, 1 Ob 87/23k Rn 18: hindert „Beginn oder Weiterlauf“, danach läuft der „verbliebene Anteil“),
  dass eine abgelaufene Frist nicht wiederbelebt wird, und wendet das für die Aufforderung an. Die Wiederaufnahmetage (`wiederaufnahmeTage`) werden aber
  immer addiert, auch wenn das Verfahren erst nach dem Fristende wiederaufgenommen wurde (Z. 33: „wann sie beginnt, sagt § 8 Abs 2 Satz 2 nicht“, das Modell
  nimmt es als Zahl). Umgekehrt addiert das Modell die Hemmung einer Aufforderung, die **vor** `kenntnis` ergeht (die Frist hat noch nicht begonnen; die
  Hemmung kann dann nach Fortlaufhemmung nur den Beginn hinausschieben, und nur soweit sie in die Zeit nach der Kenntnis reicht), in voller Länge.
* **Gegenbeispiel:** Aufforderung am 1. Jänner 2026, Kenntnis am 10. Jänner 2026, keine Antwort: Die Hemmung endet am 1. April 2026; das Modell verlängert
  die Frist um 90 Tage auf den 10. April 2029, nach Fortlaufhemmung bliebe es beim 10. Jänner 2029.
* **Vorschlag:** Hemmung als Zeitraum rechnen (nur der Teil nach `kenntnis` und vor dem Fristende zählt) oder beide Lücken ausdrücklich unter
  „Lesarten“ führen und je ein Beispiel dazu stellen.

### 3.4 Teilfreispruch bei mehreren Taten (1 Ob 116/17s) ist weder modelliert noch als nicht modelliert genannt

* **Dateien:** `StEG/Anspruch.lean` Z. 91 bis 103, 191 bis 196, „Nicht modelliert“ Z. 64 bis 69.
* **Befund:** 1 Ob 116/17s (II.2.2) sagt: Bei mehreren realen Taten kann ein Teilfreispruch den Anspruch auslösen (ErläutRV 981 BlgNR 24. GP), er entfällt aber,
  wenn die Haft allein wegen der Taten verhängt worden wäre, wegen derer verurteilt wurde. `Ausgang` hat nur eine Handlung; ein Teilfreispruch lässt sich nur als
  `freispruch` (Anspruch) oder `sonstiger` (kein Anspruch) eingeben, beides ungeprüft. Die Spannung stützt sich auf dieselbe Entscheidung, behandelt aber nur die
  Idealkonkurrenz. RS0087692 (Rechtswidrigkeitszusammenhang) steht zwar unter „Nicht modelliert“, nennt aber nicht diesen Fall.
* **Vorschlag:** Unter „Nicht modelliert“ nennen (Teilfreispruch, hypothetische Kausalität, 1 Ob 116/17s II.2.2) oder einen Ausgang `teilfreispruch`
  mit `Wertung` zur hypothetischen Haft einführen.

### 3.5 Rückersatz: Umkehrschluss ohne Beleg (`rueckersatzMoeglich`, `rueckersatz_nur_bei_vorsatz_oder_grob`)

* **Datei:** `StEG/Verfahren.lean` Z. 360 bis 370, Befund Z. 46.
* **Wortlaut:** § 7 Satz 1 sagt, der Bund „kann von Personen, die … vorsätzlich oder grob fahrlässig verschuldet haben, Rückersatz begehren“. Er sagt
  nicht „nur“. Das Modell gibt für leichte Fahrlässigkeit und ohne Verschulden `false` zurück und beweist „genau dann“. Das Ergebnis dürfte über § 7 Satz 2
  (§§ 3 bis 5, 6 Abs 2 AHG) stimmen, aber dieser Verweis ist ausdrücklich nicht modelliert (Z. 53) und § 3 AHG nicht gelesen. Schweigen des Textes ist nicht „nein“;
  hier braucht es `none` oder einen Ausgang „nicht geregelt“ oder die Verweisnorm.
* **Vorschlag:** Ergebnistyp mit „geregelt/nicht geregelt“ oder § 3 AHG als gelesene Zielnorm modellieren; Satzname mit „nur“ erst dann.

### 3.6 § 9 Abs 2: Tat- und Rechtsfrage in einer Wertung, „soweit“ als `Bool`

* **Datei:** `StEG/Verfahren.lean` Z. 251 bis 279.
* **Befund:** `Aufforderung.hinreichend` („hat aufgefordert, und zwar hinreichend deutlich“) vermischt zwei Merkmale des Textes („nicht oder nicht hinreichend
  deutlich aufgefordert“): ob überhaupt aufgefordert wurde (Tatfrage) und ob hinreichend deutlich (Wertung). „Nicht aufgefordert“ muss der Aufrufer als `.nein`
  eingeben. Außerdem steht „soweit er den Ersatzanspruch anerkennt oder erfüllt“ als `anerkanntOderErfuellt : Bool`; ein teilweises Anerkenntnis, das der Text
  ausdrücklich meint, ist weder modelliert noch unter „Nicht modelliert“ oder „Lesarten“ genannt.
* **Vorschlag:** Feld `aufgefordert : Bool` und `hinreichendDeutlich : Wertung` trennen; „soweit“ als Lesart nennen.

### 3.7 `§ 259 Z 3 StPO` ist im Paket nirgends belegt, ein Beispieldocstring beschreibt ihn vermutlich falsch

* **Dateien:** `StEG/Anspruch.lean` Z. 386 bis 390 (`beispiel_freispruch_anspruch`: „Freispruch aus Mangel an Beweisen … (kein Freispruch nach § 259 Z 3 StPO)“);
  `Faelle/Haftentschaedigung.lean` Z. 13 („weil sie die Tat nicht begangen hat (Freispruch nach § 259 Z 3 StPO)“); `Fragen/Haftentschaedigung.lean` Z. 26.
* **Befund:** Der Text von § 259 StPO steht weder im Zwischenspeicher noch unter den abgerufenen Quellen. Nach meiner Kenntnis (hier nicht prüfbar) erfasst
  § 259 Z 3 StPO gerade den Freispruch, weil die Tat nicht erwiesen werden kann oder nicht begangen wurde; dann wäre „Mangel an Beweisen“ ein Freispruch nach Z 3 und
  das Beispiel (Verdachtslage beachtlich) widerspräche dem Satz 2 des § 3 Abs 2. Das ist vor dem Merge gegen den RIS-Text von § 259 StPO zu klären (`ris.py "StPO" § 259`).
  Eine falsche Beschreibung der Z 3 wäre ein Fund der Klasse 2.

## Klasse 4: kleinere Unschärfen

* **4.1** `StEG/Verfahren.lean` Z. 43: „Verjährung ist ein Fristende, nicht mehr (`verjaehrt_gdw`)“ steht als Befund, der Satz ist nur eine entfaltete Definition
  (der Docstring weist das aus). Nicht als Befund führen.
* **4.2** `StEG/Hoehe.lean` Z. 77 bis 81 und 30: „Je mehr Tage angerechnet sind, desto niedriger sind beide Grenzen“ und „Jeder angerechnete Tag nimmt Mindest- und Höchstbetrag“:
  `anrechnung_senkt_rahmen` beweist schwach `≤` (nicht streng; bei `angerechnet ≥ tage` bleibt es gleich); die strenge Aussage steht erst in `rahmen_je_angerechnetem_tag`
  (nur mit `a + 1 ≤ tage`). Docstring „desto niedriger“ in „nie höher“ ändern.
* **4.3** `StEG/Hoehe.lean` Z. 19: „dass die Strafhaft selbst als »angerechnete Zeit« gilt“: Die Wörter stehen nicht im Rechtssatz RS0134100; » « ist Rechtssatzwortlaut
  vorbehalten (Hausstil), hier ‚…‘ verwenden. Die Gleichsetzung von verbüßter Strafhaft und angerechneter Zeit ist Anwendung (Lehre), nicht Rechtssatz.
* **4.4** `StEG/Verfahren.lean` Z. 338 bis 343: `klageErhebbar false false = true` liest sich als „Klage erhebbar“; geprüft ist nur, dass § 11 Abs 1 Satz 3 nicht entgegensteht.
  Name oder Docstring („nicht durch § 11 ausgeschlossen“) schärfen.
* **4.5** `Fragen/Haftentschaedigung.lean`: Frage 1, Frage 2 und die Fristfragen beginnen nicht mit „Ja“, „Nein“ oder „Offen“ (Wie-viel- und Bis-wann-Fragen). Frage 4 antwortet
  „Nein“ ohne Hinweis, dass der Totalausschluss auf der Lesart zu „soweit“ (Anspruch Z. 33) beruht; Frage 2 ist in dieser Hinsicht vorbildlich.
* **4.6** `StEG/Anspruch.lean` Z. 27 bis 28: RS0123973 und RS0123972 ergingen 2008 zur Fassung vor dem BBG 2011 (§ 336 StPO 1975, § 259 Z 3 StPO 1975); die Fassung steht nicht dabei
  (RS0123972 wird 2016 weiter geführt). Außerdem setzt das Modell RS0123972 (Haftgründe allein tragen nach einem Freispruch nach Z 3 keine Minderung) in `Minderung` nicht um (kein Feld
  für Haftgründe); der Text sagt, das Modell nenne „welche Gründe das Gericht berücksichtigen kann“, es nennt nur die Verdachtslage und das Mitverschulden.
* **4.7** Übergangsrecht: Der Wortlaut von § 14 (und die Fundstelle „§ 13 Abs 3“ in den Köpfen von Anspruch und Hoehe) steht nicht im Zwischenspeicher und ist im Paket nur über
  1 Ob 116/17s belegt; `NOR` für §§ 13 und 14 fehlen in den Köpfen. Die Annahme „Freiheitsentzug ab 1. 1. 2011“ hat keine Eingabe (`Lage` und `Verjaehrung` tragen kein
  Datum); ein Satz, der zeigt, was für eine Haft vor 2011 anders wäre (Betrag, Loslösung, § 3 Abs 1 Z 3 bis 5), fehlt. Die beiden Ausgänge `endgueltigLosgeloest` und `sonstiger` werden gleich
  ausgewertet; `endgueltigLosgeloest` unterscheidet sich nur im Docstring, das Beispiel zeigt nur die neue Lesart (AGENTS: eine fest verdrahtete Lesart braucht ein Beispiel, das
  den Unterschied zeigt).
* **4.8** `StEG/Anspruch.lean` Z. 19 und Hoehe: § 10 Satz 2 (endgültiges Urteil des EGMR) steht im Feld `bindend`, aber nicht im Zitat des Kopfes; RS0122965 T1 (1 Ob 171/15a: Verjährung beginnt erst mit
  Rechtskraft des Freispruchs) wäre eine nützliche Quelle für die Eingabe `kenntnis` im Fall und fehlt.

## Fazit

Die Kernlogik (§§ 2 bis 4, 10) und der Rahmen nach § 5 Abs 2 sind im Wesentlichen richtig und gut abgesichert. Vor dem Merge zu beheben sind 1.1 (Frist von Hand, Beispiele auf Samstag,
Sonntag und Feiertag, Aussage zu RS0017550), 2.1 und 2.2 (falsche oder überzogene Prosa) und möglichst 3.1, 3.2 und 3.7. Alles andere kann in „Nicht modelliert“ oder „Lesarten“ ergänzt
oder als Issue geführt werden.

Funde: Klasse 1: 1, Klasse 2: 3, Klasse 3: 7, Klasse 4: 8
