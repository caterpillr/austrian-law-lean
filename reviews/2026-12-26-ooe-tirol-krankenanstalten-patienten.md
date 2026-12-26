# Semantisches Review vom 26. Dezember 2026: Oö. Krankenanstaltengesetz 1997, Patienten, Gebühren, Betrieb (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/OoeKAG/Patient.lean`, `AustrianLawLean/OoeKAG/Gebuehren.lean`, `AustrianLawLean/OoeKAG/Betrieb.lean`,
`AustrianLawLean/Fragen/KrankenanstaltenOoe.lean`.

## Prüfumfang

* Zuerst Normtext (geltende und frühere Fassungen), Fragen und Grenztage, dann Vergleich mit dem Modell.
* Als „ohne Wirkung“ geführte Stellen nachgelesen: § 47 (kein Ergebnis betroffen), §§ 57 und 58 (Ermittlung und Festsetzung der Gebühren,
  kein Ergebnis betroffen), § 62 (siehe 3.8); dazu § 50 und, wegen der Verweisung in § 55 Abs 2 Satz 2, § 47 Oö. Sozialhilfegesetz 1998
  (geltend `LOO40018744`, 2015 `LOO40011518`; ändert ein Ergebnis: 1.1).
* Rechtsprechung: die Abfragen ‚Oö. KAG 1997 § 56‘ (VwGH, wie im Modul 0 Treffer), § 55, § 76 und § 46 (VwGH) wiederholt. Die
  wörtlichen Zitate zu 2007/11/0078 und 2005/11/0175 stimmen.
* Kein `lake build`, kein `#eval`: Gegenbeispiele von Hand nachgerechnet.
* Nachgerechnet und bestätigt: Rechnung vom 2. März 2026: Zahlungsfrist 16. März, Zinsen ab 14. April, Einspruch bei Zustellung am 2. März
  bis 16. März; Anzeige bis 2. April 2026; Untersagung bei Anzeige am 2. März bis 27. April; Abgangsdeckung 740 000 und 960 000 Cent.

## Gesamturteil

Noch nicht fertig: Die Ausnahmen der Verweisung in § 55 Abs 2 fehlen ganz, und bei der Obduktion macht das Modell aus einem Beispiel
(‚insbesondere‘) einen zwingenden Grund.

**Funde: Klasse 1: 2, Klasse 2: 9, Klasse 3: 9.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `OoeKAG/Gebuehren.lean`, `unterhaltspflichtige`, Kopf | § 55 Abs 2 Satz 2: „§ 47 Abs. 3 Z 1 und 2 des Oö. Sozialhilfegesetzes 1998 gilt sinngemäß.“ Der Satz fehlt im Zitat, im Modell und unter ‚Nicht modelliert‘. Die Zielstellen nehmen Großeltern und Enkel sowie Minderjährige für Leistungen an ihre Eltern vom Ersatz aus. `unterhaltspflichtige ⟨2026,1,7⟩ true false false .nein` ergibt `ja` auch für den Enkel oder das minderjährige Kind des Patienten; richtig ist `nein`. Volljährige Kinder (Z 3) sind nicht mitverwiesen. Nebenbefund: Im geltenden § 47 SHG stehen diese Ziffern seit LGBl. Nr. 39/2018 in Abs 2, einen Abs 3 gibt es nicht mehr; die Verweisung geht ins Leere. | Eingabe für das Verhältnis (Großelternteil oder Enkel; minderjähriges Kind für einen Elternteil) als Pflichtfeld; die umnummerierte Fundstelle als Lesart nennen (oder `offen` in diesen Fällen) und nach `AGENTS.md` 4.8a als mutmaßlichen Textfehler prüfen. |
| 1.2 | `OoeKAG/Patient.lean`, `obduktion`; `obduktion_faelle`; Annahme (3) | § 49 Abs 1 verlangt, dass die Obduktion zur Wahrung öffentlicher oder wissenschaftlicher Interessen „erforderlich ist“; Unklarheit und Eingriff stehen nach ‚insbesondere wegen‘ als Beispiele dafür. Das Modell gibt `muss` schon bei `operativerEingriff = true` mit `interesse = .nein` (erster Fall von `obduktion_faelle`): Jeder operierte Verstorbene wäre zu obduzieren, auch ohne Zustimmung. `obduktionPrivat` liest denselben Satzbau umgekehrt und verlangt `erforderlich = .ja`. | Die Erforderlichkeit allein entscheiden lassen (`interesse`); Unklarheit und Eingriff ohne festgestellte Erforderlichkeit höchstens `offen`, bei `.nein` nach Abs 2. |

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `OoeKAG/Patient.lean`, `einsicht`, `einsicht_ohne_vollmacht`; `nachbar_ohne_vollmacht` | Wer weder Patient noch besonders bevollmächtigt ist, erhält `nein`, also auch Eltern eines fünfjährigen Kindes oder ein gerichtlicher Erwachsenenvertreter. § 21 Abs 7 sagt zur gesetzlichen Vertretung nichts; diese folgt aus anderem Recht. Die Antwort ‚Vertreter brauchen eine besondere Vollmacht‘ ist dafür zu breit. | Eingabe `gesetzlicherVertreter` mit Ergebnis `offen`; Antwort auf gewillkürte Vertreter beschränken. |
| 2.2 | `OoeKAG/Gebuehren.lean`, `ersterZahler` | § 55 Abs 1: „ganz oder teilweise dazu verpflichtet“. Bei `andererVerpflichtet = true` ist der Patient aus dem Ergebnis verschwunden, auch wenn der andere nur einen Teil trägt und der Patient den Rest in erster Linie schuldet. | Drei Werte (nicht, teilweise, ganz verpflichtet); bei teilweise beide. |
| 2.3 | `OoeKAG/Gebuehren.lean`, `zahlungsfristEnde`, `vollstreckbarAb`, Annahme (2) | § 56 Abs 1 sagt nicht, ab wann die zwei Wochen ‚binnen zwei Wochen zu bezahlen‘ laufen; das Modell nimmt still die Vorschreibung. Bei Vorschreibung am 2. März und Zustellung am 9. März ist die Forderung im Modell ab 17. März vollstreckbar, der Einspruch aber bis 23. März offen. Außerdem hängt am Fristende eine Handlung (Zahlung), es wird trotzdem nicht als offen geführt: Vorschreibung 7. März, Ende Samstag 21. März, `vollstreckbarAb` 22. März; mit § 903 ABGB erst 24. März. Beim Einspruch gibt dasselbe Modul am Wochenende `offen`. | Beginn (Vorschreibung oder Zustellung) als Lesart nennen und bei Abweichung offen halten; am Wochenende zwei Enden führen. |
| 2.4 | `OoeKAG/Betrieb.lean`, `verlaengerungMoeglich`; `verlaengerung_am_geburtstag` | Am 32. Geburtstag ist das 32. Lebensjahr vollendet; eine Verlängerung ‚längstens bis‘ dahin hat keinen Zeitraum mehr. `vertreterErforderlich` zählt beim 18. Geburtstag genau so (`nein`). Die Antwort ‚Offen‘ ist ohne Grund unbestimmt und widerspricht dem. | Am Geburtstag `nein`, Antwort anpassen; oder die Gegenlesart belegen und in beiden Funktionen gleich behandeln. |
| 2.5 | `OoeKAG/Betrieb.lean`, `apothekerUeberpruefung`, `amtsarztNochRechtzeitig` | Weder Kopf noch Docstring sagen, dass dies die Regel für öffentliche Anstalten ist. Nach § 88 Abs 1 Z 3 genügt bei privaten selbständigen Ambulatorien eine Kontrolle ‚mindestens aber einmal jährlich‘: Sieben Monate nach der letzten Kontrolle ergibt das Modell `nein`. | Öffentlich oder privat im Kopf nennen; Eingabe oder eigene Funktion für das Ambulatorium. |
| 2.6 | `OoeKAG/Betrieb.lean`, `geschaeftsordnungGenehmigt` | Widerspricht Annahme (2) (Fristen mit Handlung, ‚Untersagung‘, am Wochenende `offen`): Einlangen 18. Jänner 2026, drei Monate enden Samstag, 18. April; am 19. April ergibt die Funktion `ja`, obwohl die Untersagung je nach Fristrahmen noch am 20. April möglich ist. | Verschobenes Ende wie bei `untersagungMoeglich` rechnen; bis dahin `offen`. |
| 2.7 | `OoeKAG/Betrieb.lean`, `gemeinde_vor_abschlag` | Docstring: ‚jeweils einen Monat vor dem Abschlag‘. Bewiesen ist nur, dass jede Fälligkeit vor dem Termin liegt. | Gleichheit mit `plusMonate … 1` beweisen oder ‚vor‘ schreiben. |
| 2.8 | `OoeKAG/Patient.lean`, `obduktionPrivat` | § 88 Abs 1 Z 1 wendet § 49 an und ändert nur, wann obduziert werden muss. Ohne Unklarheit und Eingriff bleibt die Zustimmungsregel des Abs 2; die Funktion nimmt keine Zustimmung entgegen und gibt nur `offen`. Ein Verstorbener ohne Grund und ohne jede Zustimmung in einer privaten Anstalt bekommt so keine Antwort, obwohl das Gesetz die Obduktion nicht erlaubt. | Zustimmungen als Eingaben; ohne Grund wie Abs 2, die Anordnung nach anderem Recht offen lassen. |
| 2.9 | `verlaengerung_am_geburtstag` (Frage) | Die Frage nennt weder Oberösterreich noch ein privates Spital noch den Tod des Rechtsträgers; ein Laie kann sie nicht zuordnen. | ‚Nach dem Tod der Inhaberin eines privaten Spitals in Oberösterreich …‘. |

## Klasse 3: Klein

| Nr. | Stelle | Fund |
|---|---|---|
| 3.1 | `entlassungPrivat`, `privat_entlassung_offen` | § 88 Abs 1 Z 2 übernimmt § 48 Abs 1 Satz 2, der nur „Anstaltsbedürftige Patienten“ betrifft. Die Voraussetzung ist keine Eingabe, und die Antwort (‚verlangt ist die Entlassung nur bei … Überstellung‘) passt nicht auf den gefragten, nicht bedürftigen Patienten. |
| 3.2 | `einspruch_zu_spaet`, `raten_ansuchen_kein_einspruch` | Die Fragen nennen das Land nicht. |
| 3.3 | `anzeigeRechtzeitig` | Der Parameter `Nachfolger` wird nicht gelesen (`AGENTS.md`: keine Scheinparameter). `honorarVerlangbar` und `entgeltNichtVerboten` sind Identitäten. |
| 3.4 | `gemeindeFaelligkeiten`, `abschlagTermine`, `vorzug`, `hoechst`, `viertel` | Kein Stichtag, obwohl der Kopf sagt, davor gebe es `offen` oder `none`. |
| 3.5 | `kleines_haus_bekommt_vorzug` | ‚Jedes Haus erhält zuerst 63 Prozent‘ ist ein Allsatz, bewiesen ist ein Beispiel; kein Satz zur Untergrenze. Im Befund fehlt bei ‚740 000 statt 674 000‘ die Einheit Cent. |
| 3.6 | `untersagungMoeglich` | `nein` nach acht Wochen ist eine Lesart, die nur unter ‚Befunde‘ steht; der Docstring sagt ‚nur innerhalb‘. |
| 3.7 | `vernichtungZulaessig`; Kopf | ‚falls nicht … eine längere Aufbewahrung anordnet‘ steht beim Halbsatz mit zehn Jahren; die Anwendung auf die 30 Jahre ist eine nicht genannte Lesart. Die Übermittlung an die Landesregierung bei Auflassung (§ 21 Abs 5) und das Kopienrecht des Patienten (Abs 7) sind weder modelliert noch als nicht modelliert genannt; `kopien` hat keinen Empfänger ‚Patient‘. |
| 3.8 | `Gebuehren.lean`, Kopf | § 54 gilt auch für private Anstalten und verweist in Abs 4 für die Ärztehonorare auf §§ 55 und 56; der Satz ‚§§ 55 und 56 im Übrigen … nennt § 88 nicht‘ übergeht das. § 62 Abs 2 (Untergrenze der Gebühren nicht von Gebietskörperschaften verwalteter Anstalten) ist eine prüfbare Regel und fehlt unter ‚Nicht modelliert‘. |
| 3.9 | `zinsenAm`, `einspruchRechtzeitig`, `anzeigeRechtzeitig` | `zinsenAm` setzt still voraus, dass noch nicht bezahlt ist. Zur Fristenunterbrechung im Frühjahr 2020 (Anzeige an die Landesregierung nach § 89) sagt kein Modul etwas; die Funktionen antworten dort sicher. |

## Erledigung

Offen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 | `AustrianLawLean.OoeKAG.Gebuehren.unterhaltspflichtige` unterscheidet Großeltern und Enkel sowie minderjährige Kinder; dort `offen`, weil die Verweisung auf § 47 Abs 3 Oö. SHG 1998 seit LGBl. Nr. 39/2018 auf eine Stelle zeigt, die es nicht mehr gibt (Inhalt heute Abs 2). |
| 1.2 | `obduktion`: Unklarheit und Eingriff sind Beispiele; entscheidend ist die Wertung `interesse` (erforderlich). |
| 2.1 | `einsicht`: eigene Eingabe `gesetzlicherVertreter`, dort `offen`; Frage eingeschränkt. |
| 2.2 | `ersterZahler`: `Verpflichtung` keine, teilweise, ganz. |
| 2.3 | `zahlungRechtzeitig` und `vollstreckbar`: Fristbeginn (Vorschreibung oder Zustellung) und Wochenende offen. |
| 2.4 | 32. Geburtstag: `nein`. |
| 2.5 | `ambulatoriumUeberpruefung` (§ 88 Abs 1 Z 3). |
| 2.6 | `geschaeftsordnungGenehmigt`: Wochenende `offen`. |
| 2.7 | `gemeinde_vor_abschlag` beweist genau einen Monat. |
| 2.8 | `obduktionPrivat` wendet Abs 2 (Zustimmung) an. |
| 2.9, 3.2 | Fragen nennen Land und Art des Spitals. |
| 3.1 | `entlassungPrivat` nimmt die Anstaltsbedürftigkeit als Eingabe; Frage neu gefasst. |
| 3.3 | Ungelesener Parameter und Identitätsfunktionen entfernt; `@nicht-modelliert` mit Grund. |
| 3.4, 3.6 | Stichtage im Kopf und Lesart an `untersagungMoeglich` genannt. |
| 3.5 | Antwort nennt Gesetz und Beispiel getrennt, mit Einheit. |
| 3.7 | Längere Anordnung bei 30 Jahren `offen`; Übermittlung und Kopienkosten unter „Nicht modelliert“. |
| 3.8 | § 54 Abs 4 und § 62 Abs 2 im Kopf genannt. |
| 3.9 | `zinsenAm` nennt den unbezahlten Betrag; Fristenunterbrechung 2020 als nicht berücksichtigt genannt. |
