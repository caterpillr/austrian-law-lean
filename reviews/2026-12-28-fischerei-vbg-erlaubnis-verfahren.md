# Review: Vorarlberger Fischereigesetz, Erlaubnis, Bewirtschaftung, Aufseher, Verfahren

Unabhängige Gegenprüfung am 28. Dezember 2026. Erst die RIS-Texte gelesen und eigene Antworten gebildet, dann den Diff verglichen.
Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 Lücke oder zu starke Aussage, 4 Prosa. Nicht selbst gebaut. `tools/stellen.py` lief.

## Funde

1. **Kl. 1, `VbgFischG.Aufseher.groessterBezirk`, `zustaendigerBezirk` (§ 27 Abs 2 Satz 1).** Teile desselben Bezirks werden nicht
   zusammengezählt: `[("Bludenz", 30), ("Feldkirch", 20), ("Feldkirch", 20)]` gibt `some "Bludenz"`, obwohl in Feldkirch 40 von 70
   liegen. `zustaendiger_bezirk_ist_groesster` vergleicht nur Listeneinträge und merkt das nicht. Vorschlag: je Bezirk summieren, oder
   bei doppelten Bezirksnamen `none`; Beispiel und Satz dazu.
2. **Kl. 1, `VbgFischG.Aufseher.darfDurchsuchen` (§ 22 Abs 3 lit b und c).** Es genügt `angehalten = true`. Für
   `⟨false, nein, true⟩` und `.behaeltnis` ist das Ergebnis `some true`, obwohl `darfAnhalten` für dieselbe Person `nein` sagt.
   „angehaltene Personen“ meint die nach lit b angehaltenen. Vorschlag: `darfAnhalten` mitprüfen, Ergebnistyp `Option Wertung`.
3. **Kl. 1, `VbgFischG.Bewirtschaftung.parteistellung` (§ 7 Abs 3).** `parteistellung false = false` ist ein Umkehrschluss: Der Satz
   nennt nur den Fischereiberechtigten und sagt nichts über andere (etwa den Pächter, § 8 AVG). Vorschlag: `none`.
4. **Kl. 1, Kopf von `VbgFischG.Erlaubnis`, Lesart ‚Höchstbetrag‘.** ‚in Prozent mal 100‘ ist falsch: `hoechstbetragCent` teilt durch
   1000, die Einheit ist Zehntelprozent (so auch der Docstring). Wer dem Kopf folgt und für 2 % die Zahl 200 eingibt, bekommt 20 %.
5. **Kl. 1, Kopf von `VbgFischG.Erlaubnis`, Rechtsprechung.** ‚OGH 11 Ob 26/91‘ gibt es so nicht in der Abfrage. Der Treffer ist
   **1 Ob 26/91** vom 9. 10. 1991 (Dokumentnummer `JJT_19911009_OGH0002_0010OB00026_9100000_000`); die führende 1 ist die
   Zeilennummer der Trefferliste.
6. **Kl. 1, Befund ‚Eingefriedete Grundstücke‘ und Docstring von `eingefriedet_ohne_verstaendigung`.** ‚darf niemand‘ ist falsch. Der Satz
   gilt nur für § 23 (Bewirtschafter und Fischfangberechtigte). Aufseher (§ 22 Abs 3 lit a) und Organe der Behörde (§ 27 Abs 3)
   betreten ohne diese Verständigung, und der Eigentümer kann zustimmen. Vorschlag: ‚nach § 23 darf weder … noch …‘.
7. **Kl. 1, `Erlaubnis.altausweisGiltAlsNachweis`, `Fragen.FischereiVorarlberg.frage_alter_ausweis` (§ 32b Abs 2, § 14 Abs 1
   letzter Satz).** Ein 2018 für eine Person unter 16 ausgestellter Ausweis hat seine Gültigkeit verloren; die Funktion kennt das
   nicht und die Frage antwortet ‚Nein‘ (kein neuer Nachweis). Ob ein abgelaufener Ausweis ‚weiterhin‘ als Nachweis gilt, sagt der
   Text nicht ausdrücklich. Vorschlag: Eingabe ‚nach § 14 Abs 1 abgelaufen‘ (`satz3LaesstGueltig`), dann `none`; in der Frage die
   Annahme ‚kein Jugendausweis‘ nennen.
8. **Kl. 2, `Aufseher.darfAnhalten`, `darfDurchsuchen` (§ 22 Abs 3).** ‚in Ausübung ihres Dienstes‘ gilt für lit a bis c.
   `aufseherDarfBetreten` prüft es, die beiden anderen nicht.
9. **Kl. 2, `Erlaubnis.inanspruchnahme` (§ 23 Abs 3 Satz 2).** Die möglichste Schonung der Eigentümerinteressen fehlt; auch eine
   schonungslose Inanspruchnahme ergibt `ja`, der Tag `@key …/p23/abs3` sagt ‚abgebildet‘. Vorschlag: Feld `schonend : Wertung`.
10. **Kl. 2, `Bewirtschaftung.Besatz`, `besatzZulaessig` (§ 16 Abs 2 Satz 2).** `bewilligt` ist ein bloßes Bit. Die Bedingungen der
    Bewilligung (Lebensräume und einheimische Arten nicht gefährdet, Ziele gewahrt) fehlen und stehen auch nicht unter ‚Nicht
    modelliert‘. Modellieren oder ausweisen.
11. **Kl. 2, `Verfahren.auskunftRechtzeitig` (§ 28 Abs 3).** § 33 Abs 2 AVG ist fest verdrahtet, als Lesart genannt, aber ohne Satz,
    der den Unterschied zeigt (AGENTS 3.2, ‚Rahmen der Verschiebung ist ein Parameter‘). Vorschlag: am verschobenen Tag `offen`.
12. **Kl. 2, `Verfahren.veroeffentlichungLangGenug` (§ 29a Abs 2).** Verlangt 28 Tage Abstand. Veröffentlicht vom 2. bis
    einschließlich 29. März sind 28 Tage, das Beispiel sagt `false`. Die Zählweise steht nirgends als Annahme. Vorschlag: am
    Grenztag `offen` oder die Annahme nennen und kein Beispiel darauf legen.
13. **Kl. 2, Befund ‚Sechs Wochen‘ in `Verfahren`.** Allgemein formuliert, aber `beschwerde_sechs_wochen_nach_beginn` beweist nur
    den 1. Juni 2026. Allsatz beweisen oder ‚zum Beispiel‘ schreiben. Ebenso ist der Befund ‚Fehler im Verfahren schadet der Verordnung
    nicht‘ zu weit: § 29a Abs 4 nennt nur unterlassene Übermittlung, Anhörung und Veröffentlichung.
14. **Kl. 2, `Fragen.FischereiVorarlberg.frage_beschwerde_umweltorganisation`.** ‚Kann eine Umweltorganisation … Ja‘ gilt nur für eine
    anerkannte (§ 29b Abs 3) und eine nach der FFH-Richtlinie geschützte Art. Beides fehlt in Frage und Antwort.
15. **Kl. 2, `Verfahren.altBescheidAnfechtbar` (§ 32a).** Ein 2024 erlassener und rechtskräftiger Bescheid ergibt `ja`; die Struktur
    spricht von Bescheiden vor der Novelle, prüft es aber nicht (auch nicht Rechtskraft vor Erlassung). Die anerkannte Organisation
    ist weder Eingabe noch genannte Annahme.
16. **Kl. 2, `Erlaubnis.zusatzNoetig`.** Ausstellung vor der Geburt ergibt `some ja`
    (`zusatzNoetig ⟨2030, 1, 1⟩ ⟨2026, 1, 1⟩ false`). Unmögliche Eingaben abfangen.
17. **Kl. 2, `Bewirtschaftung.anspruchAufZuweisung`, `katasterEinsicht`, `Aufseher.widerrufAnzuzeigen`.** Konstante mit ungelesenem
    Parameter und zwei Identitäten (AGENTS 3.2, ‚keine Scheinparameter‘). Voraussetzungen ausbauen oder als nicht modelliert führen.
18. **Kl. 2, `Bewirtschaftung.unbewirtschaftbar_wird_zugewiesen`.** Der Docstring sagt ‚Zusammenhang oder Bewirtschaftbarkeit fehlt‘
    und ‚ist zuzuweisen‘; bewiesen ist nur der Fall der Bewirtschaftbarkeit, als Gleichung ohne `.zuweisung`.
19. **Kl. 2, `Aufseher.selbstaufsichtWirksam` (§ 20 Abs 2).** Dass die sinngemäße Geltung des § 21 auch die Bewilligung verlangt, ist
    eine Lesart (`Aufsicht.andererAufseherNoetig` lässt sie ausdrücklich offen). Als Lesart nennen.
20. **Kl. 2, `Erlaubnis.aufzeichnungGenuegt` (§ 12 Abs 4).** ‚die im Abs. 3 genannten Angaben‘: Der Begleitvermerk (Abs 3 Satz 2) wird
    ohne Hinweis nicht verlangt. Verlangen oder als Lesart nennen.
21. **Kl. 2, `Erlaubnis.standInhalt` (§ 34 Abs 1).** 19. Februar 2026 folgt dem RIS-Feld zu § 12; dort läuft die alte Fassung
    ebenfalls ‚bis 19.02.2026‘, und §§ 14, 21, 27, 34 beginnen am 20. Februar. Rückwirkend sind nur Abs 1 und 5. Am 19. Februar
    antwortet `erlaubnisVollstaendig` nach neuem Recht. Vorschlag: 20. Februar, Abweichung des RIS-Felds im Kopf nennen (vorher die
    Kundmachung von LGBl Nr 12/2026 prüfen; nicht gelesen).
22. **Kl. 2, Abdeckung (AGENTS 3d).** `tools/stellen.py` meldet für die neuen Module 22 Absätze ohne `@key` und ohne
    `@nicht-modelliert`, darunter § 1 Abs 1, § 7 Abs 1 und 2, § 11 Abs 1, § 21 Abs 5, § 27 Abs 1 und 3, § 28 Abs 1, 2, 4, § 29 Abs 1,
    2, 4, 6 bis 8, § 29a Abs 1, § 32b Abs 1, § 33 Abs 1 und 2, § 34 Abs 1. § 29 Abs 4 (Vertretung, Ersatzmitglieder) ist weder
    modelliert noch unter ‚Nicht modelliert‘ genannt. Teilweise gedeckt, aber als ganz getaggt: § 21 Abs 3 (Angelobung und
    Ausfolgung fehlen; `Aufsicht` verweist für die Angelobung auf `Aufseher`), § 29b Abs 2 (vier Wochen Veröffentlichung,
    Akteneinsicht fehlen).
23. **Kl. 4, `auskunftRechtzeitig`, Docstring.** ‚`offen` innerhalb‘ stimmt nicht: Innerhalb der zwei Wochen ist das Ergebnis die
    Wertung `unverzueglich` (`some ja` im ersten Beispiel).
24. **Kl. 4, `veroeffentlichungPflicht`, Docstring.** ‚kann entfallen (`darfEntfallen`): dann `offen`‘; bei `darfEntfallen = ja`
    kommt `nein`. Gemeint ist: keine Pflicht, die Veröffentlichung steht frei.
25. **Kl. 4, `VbgFischG.Revier`, ‚Nicht modelliert‘.** § 31 Abs 3 steht weiter als `@nicht-modelliert`, obwohl
    `Verfahren.ueberleitung` ihn mit `@key` führt. Wie bei Abs 1 und 2 verweisen.
26. **Kl. 4, `frage_mit_dem_auto` und `frage_eingezaeunte_wiese`.** ‚Offen im Gesetz‘ führt irre; gemeint ist: § 23 gibt
    Fischfangberechtigten kein Recht zum Befahren. ‚öffentlichen Weg‘ sollte wie im Gesetz ‚jedermann zugänglichen Weg‘ heißen.
27. **Kl. 4, Köpfe.** `Verfahren`: ‚Davor geben die Funktionen `none`‘ gilt nicht für `beiratSitze`, `aufFuenfJahreBestellt`,
    `erlischtVorzeitig`, `zustellfiktion`, `veroeffentlichungLangGenug`. `Erlaubnis`: ‚eine „schriftlich erteilten“ Erlaubnis‘ ist
    grammatisch schief, und gelesen ist diese Fassung nur für 2017 bis 2025.

## Gesehen, kein Fund

Stichtage zu § 7 (2014), §§ 15, 16, 17, 19, § 29a, § 29b (15./16. Juli 2025), § 32a (16. Oktober 2019), § 33 Abs 3, Fristrechnung
1. Juni bis 13. Juli 2026, § 12 Abs 5 (14/15 Tage, Vermerk `offen`), § 14 Abs 4 Satz 2 und § 21 Abs 3 Satz 2 (19./20. Februar),
§ 31 Abs 1 bis 3.

Judikatur, anhand der gespeicherten Trefferlisten wiederholt: VwGH 13 Treffer, Landesverwaltungsgerichte zur Norm keine, Volltext 56
(einer aus Vorarlberg, Wettengesetz), Justiz 1 (siehe Fund 5). Keine Entscheidung gesehen, die eine Lesart umstößt; 1 Ob 26/91 bleibt
ungelesen.

## Hinweise ohne Wertung

§ 4 Abs 4 verweist auf ‚Eintragungen in das Grundbuch nach Abs. 2‘; den Erwerb durch Eintragung regelt Abs 3 (möglicher
Verweisfehler, Fassungsgeschichte nicht geprüft). VwGH 2005/03/0084 (Offenkundigkeit durchbricht den Eintragungsgrundsatz, zum
alten Recht und § 481 ABGB) steht in einer gewissen Spannung zu § 4 Abs 3; § 4 ist nicht modelliert.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Anteile je Bezirk werden summiert; Satz neu; Beispiel. |
| 2 | `darfDurchsuchen` setzt `darfAnhalten` voraus, Ergebnis `Option Wertung`. |
| 3 | `parteistellung false` gibt `none`. |
| 4 | Zehntelprozent. |
| 5 | 1 Ob 26/91. |
| 6 | Auf § 23 eingeschränkt. |
| 7 | Eingabe `abgelaufen` → `none`; Frage nennt die Annahme. |
| 8 | `inAusuebungDesDienstes` bei lit b und c. |
| 9 | Feld `schonend`. |
| 10 | `bewilligungErteilbar` (ab 4. September 2019). |
| 11 | Zwischen rechnerischem und verschobenem Ende `offen`. |
| 12 | Bei 27 Tagen Abstand `offen`; Lesart im Kopf. |
| 13 | Befunde als Beispiel bzw. enger gefasst. |
| 14 | Frage nennt FFH-Art und Anerkennung. |
| 15 | Anerkennung als Eingabe; Bescheide ab der Novelle und unmögliche Daten `none`. |
| 16 | Ausstellung vor der Geburt `none`. |
| 17 | Die drei Funktionen entfernt; Stellen als nicht modelliert mit Grund. |
| 18 | Satz deckt beide Fälle und nennt `.zuweisung`. |
| 19 | Als Lesart genannt. |
| 20 | Vermerk als Eingabe; fehlt nur er, `offen`. |
| 21 | Abs 2 bis 4 und 6 erst ab 20. Februar 2026; 19. Februar `none`; Grund im Kopf. Die Kundmachung ist nicht gelesen. |
| 22 | Jede Stelle zugeordnet (`tools/stellen.py`: 0 Fehler, 0 Warnungen). |
| 23 | Docstring berichtigt. |
| 24 | Docstring berichtigt. |
| 25 | Verweis auf `ueberleitung`. |
| 26 | Beide Fragen umformuliert. |
| 27 | Beide Köpfe berichtigt. |
