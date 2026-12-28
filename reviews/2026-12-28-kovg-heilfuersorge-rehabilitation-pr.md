# Review (vor dem PR): KOVG §§ 8, 21 bis 24, 26 bis 29, 31, 32, 49, 60

Zweite semantische Gegenprüfung vom 28. 12. 2026. Zuerst wurden die Fragen und Grenztage aus dem gespeicherten Wortlaut und den
Signaturen beantwortet, danach wurde mit den Modulen verglichen, zuletzt mit dem ersten Review. Rechtssätze wurden in den
gespeicherten RIS-Seiten nachgelesen. Keine eigene RIS-Abfrage, kein Build. Keine Rechtsauskunft.

**Grenztage und Antworten:** Die acht Antworten der Fragen und die Grenztage zu §§ 8 Abs 2, 26 Abs 3 und 29 Abs 1 bis 4 stimmen
mit der eigenen Rechnung überein. Die Geltungstage der Fassungen passen zu den gespeicherten Vorfassungen der §§ 22a, 22b, 23,
26, 28, 29 und 32 und zu § 115.

**Korrekturen aus dem ersten Review:** 2.1 bis 2.6, 3.1 bis 3.5, 3.7 und 3.8 sind im Code nachvollziehbar. Die Einstufung von
§ 8a als „nicht modelliert“ steht in keinem Modul (3.1 unten). 3.6 (Stellenprüfung) wurde nicht nachgerechnet.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zum Rechtstext oder zur Prosa)

**2.1 `KOVG/Heilfuersorge.lean:145`, `gebuehrt`: „ja“ für das Krankengeld ohne jede Voraussetzung.**
`gebuehrt .krankengeld _ = .ja`, ebenso über `gebuehrtAm`. § 24 Abs 1 sagt nur, was die Heilfürsorge „umfaßt“; Krankengeld
gebührt nach § 28 Abs 1 erst bei Arbeitsunfähigkeit und gemindertem Einkommen, Zugeteilten nach § 26 Abs 2 „nur nach Maßgabe der
Vorschrift des § 28“. Vorschlag: für `.krankengeld` `.offen` (oder einen Ausgang „siehe § 28“), und im Docstring sagen, dass
`.ja` bei den übrigen Leistungen nur „vom Umfang umfasst“ heißt.

**2.2 `KOVG/Krankengeld.lean:69`, `anspruch`: Anspruch nach dem KOVG trotz Ruhens und ohne Heilfürsorgeanspruch.**
`Fall` fragt weder, ob für die Erkrankung Heilfürsorge zusteht (§ 23), noch, ob ein Anspruch gegen die Krankenversicherung
besteht. § 26 Abs 1: „Der Anspruch auf Heilfürsorge nach diesem Bundesgesetz ruht, solange und insoweit der Beschädigte
Anspruch auf Leistungen der gesetzlichen Krankenversicherung hat.“ Das Krankengeld ist Teil der Heilfürsorge (§ 24 Abs 1 Z 2).
Gegenbeispiel: Versicherter mit laufendem Kassenkrankengeld, Ergebnis `.ja`. Vorschlag: beide Voraussetzungen als Eingaben, oder
sie im Docstring und unter „Lesarten“ als vorausgesetzt nennen.

**2.3 `KOVG/Heilfuersorge.lean:199`, `ausSozialversicherung`: „ja“ aus dem Schweigen.**
Der Docstring sagt „über andere Erkrankungen sagt der Satz nichts“, die Funktion gibt dafür aber `true` (aus den Mitteln der
Sozialversicherung). Vorschlag: `Wertung` oder `Option Bool` mit `offen`, oder eine Funktion `ausgeschlossenAusSv`, deren `false`
nicht wie eine Zusage wirkt; `kovgRuht` entsprechend.

## Klasse 3 (überzogen oder unvollständig)

**3.1 § 8a Abs 2 fehlt ganz, mit ihm eine Antragsfrist.** Kein neues Modul nennt § 8a, auch nicht unter „Nicht modelliert“.
Abs 2: Eine Erhöhung der Beschädigtenrente wegen Änderung der Richtsatzverordnung „ist vom Versorgungsberechtigten durch Antrag
geltend zu machen“; nur bei Antrag „binnen einem Jahre nach dem Inkrafttreten der Änderung“ gebührt sie ab der Änderung.
`KOVG/Leistungsbeginn.lean` behält § 8a Abs 2 nur vor. Vorschlag: modellieren, mindestens `@nicht-modelliert` mit Grund in
`Rehabilitation.lean`.

**3.2 Datierte Funktionen: Der Stichtag hat mit dem gefragten Zeitraum nichts zu tun.**
`Ruhen.lean:249` `eingestelltAm` und `Rehabilitation.lean:257` `einschaetzungAm` prüfen nur `stichtag`, Monat und Beginn sind
frei: `einschaetzungAm ⟨2026, 1, 1⟩ … 1990 1` und `eingestelltAm ⟨2026, 1, 1⟩ … 1990 7` antworten für 1990 nach heutigem Recht.
Ebenso antworten `krankengeldAb` (`Heilfuersorge.lean:229`), `bescheidAufAntrag` (`Ruhen.lean:216`), `ruht`, `fruehestensAb` und
`dreissigstelImBeginnmonat`, die selbst Daten bekommen, für beliebig alte Tage. Vorschlag: am gefragten Tag bzw. Monat (Ende,
Wegfall, Beginn) prüfen.

**3.3 `site/fristen.md` nicht ergänzt.** Die sechs Wochen des § 26 Abs 3 (Ausschluss für die rückliegende Zeit) und die drei
Monate des § 29 Abs 4 sind Fristen, die Betroffene brauchen (dazu das Jahr des § 8a Abs 2). Vorschlag: Zeilen samt Sätzen im
Übersichtsmodul, oder im PR-Text begründen, warum nichts ergänzt wurde.

**3.4 Rechtssätze weiter angewandt als ihr Wortlaut.**
`Heilfuersorge.lean:272`, `vwgh_84_09_0093`: Der zweite Halbsatz („das KOVG ruht für eine Leistung nur, wenn die
Krankenversicherung sie schuldet“) steht in keinem der beiden Rechtssätze; er folgt aus der Definition `kovgRuht`.
`Ruhen.lean:84`, `vwgh_99_09_0178`: „ambulante ärztliche Hilfe nicht“ sagt der Rechtssatz nicht. `Orthopaedie.lean:109`,
`wunschausfuehrung`: Der Rechtssatz betrifft ein elektronisches Kniegelenk und die Gehfähigkeit; die Übertragung auf jedes
Hilfsmittel ist als Analogie zu kennzeichnen.

**3.5 `Heilfuersorge.lean:205`, `kovgRuht`: „insoweit“ fehlt.** Das Ergebnis kennt nur ganz oder gar nicht. Deckt die Kasse eine
Leistung nur zum Teil (Zuzahlung, Tarif), ruht im Modell alles, obwohl § 26 Abs 1 „solange und insoweit“ sagt (vgl.
84/09/0093, zweiter Rechtssatz: Kassentarif nicht maßgebend). Vorschlag: `kvAnspruch` als „voll“, „teilweise“ (dann `offen`)
oder „keiner“, oder die Annahme nennen.

**3.6 `Heilfuersorge.lean:145`, Kur ohne Indikation.** § 24 Abs 2 Z 2: Kur „gemäß den behördlich anerkannten Indikationen“.
Das wird weder gefragt noch als vorausgesetzt genannt; `gebuehrt .kur .ja = .ja`.

**3.7 `Heilfuersorge.lean:117`, `rezeptgebuehrenersatz`: „ja“ aus einer notwendigen Bedingung.** „lediglich Beziehern einer
Zusatzrente gemäß § 12 Abs. 2“ (ebenso 98/09/0224: »nur dann«). Vorschlag: ohne Zusatzrente `.nein`, sonst `.offen`, oder die
übrigen Voraussetzungen als Eingaben (Heilfürsorge, bezahlte Rezeptgebühr).

## Klasse 4 (kleinere Unschärfen)

* `Ruhen.lean`, „Nicht modelliert“: „die Höhe der nachgewiesenen pflegebedingten Aufwendungen ist Eingabe“. Es gibt keine solche
  Eingabe, nur `aufwendungenNachgewiesen : Bool`; das `.ja` von `weiter` heißt nur „in diesem Umfang“.
* `bescheidAufAntrag`: Ein Antrag vor dem Wegfall des Ruhensgrundes gibt `.ja`, obwohl der Text eine Frist „nach Wegfall“ nennt;
  „nur dann … wenn“ ist zudem nur notwendig. Ob `antrag` Absende- oder Eingangstag ist (§ 33 Abs 3 AVG, Postlauf), steht nirgends,
  ebenso bei `krankengeldAb`.
* `dreissigstelImBeginnmonat`: Endet die Behandlung im Beginnmonat, stimmt die Zahl nicht; die Funktion kennt kein Ende. Die
  Annahme gehört in den Docstring.
* `frage_kovg_26_wochen`: Der zweite Teil der Antwort (die Kasse leistet weiter) steht nicht im Satz; `kvTageGesamt` ergänzen.
* `Orthopaedie.lean`, § 49: `klasse`, `nahverkehr` und die übrigen Funktionen setzen einen Anlass nach Abs 1 (§§ 21 Abs 6, 24
  Abs 3, 32 Abs 5 oder Vorladung) voraus; das steht nicht unter „Lesarten“.
* § 30 Abs 2 (14 Tage, sonst kann der Ersatz für die Zeit davor abgelehnt werden) ist als nicht modelliert geführt, ohne Grund,
  warum die Frist nicht gerechnet wird.
* `ersatzOhneInanspruchnahme` und `auslandCent` setzen voraus, dass für die Behandlung überhaupt Heilfürsorge zusteht (§ 23);
  das ist nicht genannt.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 Krankengeld in § 24 | `gebuehrt .krankengeld` ergibt `offen`; Docstring: `ja` heißt nur ‚vom Umfang erfasst‘. |
| 2.2 Ruhen/Anspruch beim Krankengeld | Als Voraussetzung im Docstring von `Krankengeld.anspruch` genannt (nicht geprüft). |
| 2.3 `ausSozialversicherung` | Umgebaut zum Ausschlussprädikat `sozialversicherungAusgeschlossen`. |
| 3.1 § 8a | Unter ‚Nicht modelliert‘ in `Heilfuersorge.lean` genannt. |
| 3.2 Stichtage | `eingestelltAm`, `einschaetzungAm` prüfen auch den gefragten Monat; `krankengeldAb`, `bescheidAufAntrag`, `dreissigstelImBeginnmonat` geben für alte Fälle `none`; `ruht`, `fruehestensAb` als heutige Fassung bezeichnet. |
| 3.3 Fristenseite | § 26 Abs 3 und § 29 Abs 4 richten sich an Beschädigte; Zeilen für die Übersichtsseite sind beim Zusammenführen zu entscheiden. |
| 3.4 Rechtsprechung | Ruhen-Teil aus `vwgh_84_09_0093` und ‚ambulante Hilfe nicht‘ aus `vwgh_99_09_0178` gestrichen; Kniegelenk-Erkenntnis für andere Hilfsmittel als Analogie bezeichnet. |
| 3.5 ‚insoweit‘ | Docstring von `kovgRuht`: ruht, insoweit die Kasse leistet; das Maß ist nicht gerechnet. |
| 3.6 Kur | Eingabe `indikation` (Voreinstellung `offen`). |
| 3.7 Rezeptgebührenersatz | Ohne Zusatzrente `nein`, sonst `offen`. |
| 4: Ruhen ‚ist Eingabe‘ | Text berichtigt. |
| 4: Antrag vor Wegfall | `offen`. |
| 4: Postlauf | Unter ‚Nicht modelliert‘ bzw. im Dateikopf genannt. |
| 4: Aliquote bei Ende im selben Monat | Im Docstring genannt. |
| 4: Frage 26 Wochen | Satz um `kvTageGesamt` ergänzt. |
| 4: § 49 Reiseanlass | Als Voraussetzung genannt. |
| 4: § 30 Abs 2 | Begründung steht in der Zeile (Anmeldung zwischen Träger und Bund); keine Änderung. |
| 4: §§ 27, 60 Voraussetzung § 23 | In den Docstrings genannt. |

## Nachkontrolle der Korrekturen

Ein weiterer frischer Reviewer hat die Korrekturen zu diesem Bericht gegen den Gesetzestext nachgelesen: keine Funde der Klasse 1 oder 2.
Zwei Punkte der Klasse 3 sind behoben (`gebuehrtAm` reicht die Indikation durch; Doc-Kommentar zu VwGH 84/09/0093).
