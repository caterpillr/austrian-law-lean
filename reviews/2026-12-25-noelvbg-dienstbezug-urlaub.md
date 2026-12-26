# Review: NÖ Landes-Vertragsbedienstetengesetz, Dienstverhinderung, Urlaub, Dienstzeit, Jubiläum, Übernahme, Ausbildungskosten (25. 12. 2026)

Keine Rechtsauskunft.

## Umfang

`AustrianLawLean/NOeLVBG/{Arbeitszeit,Ausbildungskosten,Dienstverhinderung,Laufbahn,Urlaub}.lean` und
`Fragen/NOeLandesbedienstete.lean` (§§ 14, 14a bis 14g, 40, 42, 43, 44, 54, 57, 60, 60a, 71). Zuerst nur die Gesetzestexte gelesen und
die Fragen selbst beantwortet, dann das Modell verglichen. Rechtsprechung stichprobenweise über das RIS abgefragt. Erneut gelesen
(im Prüfblatt ‚ohne Wirkung‘): §§ 25, 46, 49. Kein Build und kein Mutationstest; die Gegenbeispiele sind am Code abgelesen.
Klassen: 1 falsches Ergebnis, 2 irreführend oder unbelegt, 3 Ungenauigkeit, 4 Prosa.

## Klasse 1

### 1.1 § 60a Abs 1, Fassung 30. 1. bis 9. 12. 2024: Freibetrag, nicht Freigrenze

`Ausbildungskosten.ersatz`, `restZaehler`, Kopf (‚Rechtsprechung‘, ‚Befunde‘, ‚Geltungsbeginn‘).

Das Modell wendet ab dem 30. 1. 2024 eine Freigrenze an. Die Fassung bis 9. 12. 2024 lautet „wenn diese den Betrag von € 2.500,–
übersteigen“ (ohne „(Freigrenze)“). Zum gleichlautenden § 94 Abs 1 NÖ LBG hat der OGH entschieden (8 ObA 57/15p, 28. 6. 2016,
RS0131212, ECLI:AT:OGH0002:2016:RS0131212): »Beim Grenzbetrag von 2.500 EUR handelt es sich um einen Freibetrag, der durch Abzug von
den aufgewendeten Ausbildungskosten zu berücksichtigen ist. Er ist von den ältesten innerhalb des Rückforderungszeitraums liegenden
Kosten (vor Aliquotierung) abzuziehen.« Im selben Verfahren hatten die Vorinstanzen § 60a NÖ LVBG und § 94 NÖ LBG als im
maßgeblichen Teil gleich behandelt. Das Wort „(Freigrenze)“ kam offenbar als Antwort darauf hinzu (Materialien nicht gelesen).
Der Kopf sagt, zu § 60a gebe es nichts, und behandelt den Unterschied der Fassungen als bedeutungslos.

Beispiel: Kosten 6 000 Euro, Ausbildungsende 20. 1. 2024, Ende am 30. 6. 2024 (5 Monate). Modell: 6 000 · 55/60 = 5 500 Euro.
Nach dem Rechtssatz (Analogie zu § 94 NÖ LBG): (6 000 − 2 500) · 55/60 = 3 208,33 Euro.

Vorschlag: Für Enden vor dem 10. 12. 2024 Freibetrag (oder `none`/offen mit beiden Werten), Abschnitt `## Spannungen` bzw.
Novelle, Rechtsprechungsabschnitt und Befund ‚keine Freibetragsregel‘ auf die Fassung ab 10. 12. 2024 einschränken. Die heutige
Fassung ist mit „(Freigrenze)“ richtig modelliert.

### 1.2 § 14f: Nachtschwerarbeit verliert den 14-Tage-Durchschnitt

`Arbeitszeit.nachtarbeit`: `if schwer then maxTag ≤ 480 else minuten14 ≤ 14 * 480`.

Abs 2 betrifft „Nachtarbeitern, deren Dienst mit besonderen Gefahren …“; sie bleiben Nachtarbeiter, Abs 1 (Durchschnitt acht Stunden
in 14 Kalendertagen) gilt für sie weiter, Abs 2 kommt dazu. Beispiel: `nachtarbeit … true 9000 480` ergibt `eingehalten`, obwohl
der Durchschnitt über 14 Tage bei rund 10,7 Stunden liegt (Nächte zu 8 Stunden, dazwischen lange Tagdienste).

Vorschlag: `minuten14 ≤ 6720 && (!schwer || maxTag ≤ 480)` und ein Satz dazu.

### 1.3 § 40 Abs 2 wird nirgends angewandt

`Dienstverhinderung.gewichtSechstel` wird nur in `gewicht_grenzen` benutzt; `Frueher`, `verbraucht`, `Lage`, `hoeheAmTag` und
`anspruch` kennen keine Schädigung. Der Kopf führt Abs 2 als modelliert, ‚Nicht modelliert‘ nennt ihn nicht.

Beispiel: Rente nach dem KOVG, Minderung 70 v.H., unter fünf Jahren Dienst, Tag 43 einer auf die Schädigung zurückgehenden
Verhinderung: Es zählt nur die Hälfte, also noch volle Leistungen (bis Tag 84). `anspruch` gibt 40 v.H.

Vorschlag: Gewicht je Verhinderung (auch der früheren) in die Rechnung aufnehmen (in Sechsteln), oder `anspruch` für diesen Fall
ausdrücklich ausnehmen und Abs 2 als nur als Faktor modelliert bezeichnen.

## Klasse 2

### 2.1 § 60a: Freigrenze je Ausbildung statt auf die Summe
`ersatz` nimmt ein Ausbildungsende und einen Betrag. Die Grenze gilt für die bis zum Ende aufgewendeten Kosten insgesamt. Zwei
Ausbildungen zu je 2 000 Euro ergeben im Modell zweimal `keiner`, obwohl 4 000 Euro die Grenze übersteigen. Vorschlag: Als Annahme
(genau eine Ausbildung) nennen oder die Summe als eigene Eingabe führen.

### 2.2 § 60a Abs 2 fehlt, ‚Nicht modelliert‘ setzt ihn voraus
Der Kopf zitiert Abs 2 und schreibt ‚Abs 2 Satz 2 (… wie Abbruch)‘, aber es gibt keine Funktion und keinen Eingang für den Abbruch
(Satz 1). Der Abbruch kennt weder die Freigrenze im Wortlaut noch das Ende des Dienstverhältnisses. Vorschlag: ganz als nicht
modelliert führen.

### 2.3 § 60a Abs 3 Z 4: unbelegte Lesart als Befund
Befund: ‚Die unbillige Härte gibt kein Recht auf Nachsicht‘. Der Einleitungssatz sagt „Der Ersatz … entfällt insoweit, als …“ auch
für Z 4; Z 4 fügt „wobei das Land … nachsehen kann“ an. Ob bei festgestellter Härte ein Anspruch auf Entfall besteht, ist offen.
`hoechstens` ist vertretbar, der Befundsatz nicht; die Lesart fehlt unter ‚Lesarten‘.

### 2.4 Frage `frage_ausbildung_ein_jahr`
Gefragt ist ‚ein Jahr nach ihrem Ende‘, der Satz rechnet Ausbildungsende 20. 1. 2025 und Ende 31. 1. 2026. Genau ein Jahr danach
(20. 1. 2026) sind es nach dem Modell elf vollendete Monate, also 4 900 Euro. Die Antwort sollte das sagen (4 800 erst mit Ende
am 31. 1.; Ende am 20. 1.: 4 900). Das ‚Nein‘ stimmt. Die Annahme ‚abgeschlossene Ausbildung, Ende nach dem 9. 12. 2024‘ gehört dazu.

### 2.5 § 44 Abs 4: Art der Kürzung ist eine nicht genannte Lesart
`Urlaub.nachKuerzung` rechnet `max verbraucht (Rest vom Jahresanspruch)`. „soweit er noch nicht verbraucht worden ist, um den Anteil
zu kürzen“ kann auch heißen: nur der unverbrauchte Teil wird anteilig gekürzt. Beispiel 200 Stunden, 100 verbraucht, 73 von 365
Tagen: Modell 160 (Rest 60), andere Lesart 180 (Rest 80). Vorschlag: unter ‚Lesarten‘ nennen und den Unterschied zeigen, oder offen.

### 2.6 § 54 Abs 7: Ergebnis über 25 Jahre und falsche Aussage zum Stichtag
`anteilCent true 26 300000 = some 900000`: Wer die Belohnung für 25 Jahre schon nach Abs 2 erhalten hat, bekäme sie nach dem Modell
ein zweites Mal. Abs 7 setzt das Jubiläum für 25 Jahre ersichtlich als noch nicht erreicht voraus (Lesart); über 25 sollte `none`
oder ‚nicht geregelt‘ stehen. Außerdem sagt ‚Geltungsbeginn‘, die Funktionen zu Abs 7 nähmen den Tag des Endes und gäben vor dem
30. 1. 2024 `none`; `anteilCent` hat keinen Datumseingang.

### 2.7 Frage `frage_jubilaeum`
‚Ja, 300 v.H. …, außer bei unbegründetem Austritt oder verschuldeter Entlassung‘ lässt § 54 Abs 6 weg: Bei Teilbeschäftigung in den
letzten fünf Jahren wird nach dem durchschnittlichen Ausmaß gekürzt. Die Annahme (durchgehend vollbeschäftigt) fehlt.

### 2.8 `tagesgrenze` prüft die elf Stunden nach § 14d nicht
`tagesgrenze` bekommt `ruheMinuten`, liest sie bis 13 Stunden aber nicht: `tagesgrenze … 780 0 = eingehalten`. Für § 14d gibt es
keine Prüfung (nur die Zahl `mindestRuheMinuten`), der Kopf führt ihn als modelliert, und der Docstring spricht von der Tagesdienstzeit
‚mit anschließender Ruhezeit‘. Vorschlag: eigene Prüfung `ruhezeit` oder die Einschränkung nennen.

## Klasse 3

* `umkleidezeitDienstzeit true .nein = .nein`: RS0132154 nennt eine hinreichende Bedingung (‚immer dann … wenn‘); aus ihrem Fehlen
  folgt nach der Projektregel nicht das Nein. `.offen` oder die Lesart nennen. Die Funktion berücksichtigt § 14g Abs 2 (Betriebe: § 14
  Abs 1 gilt nicht) nicht.
* `Urlaub`: ‚Nicht modelliert‘ nennt § 43 Abs 3 bis 6, nicht aber Abs 7 (Verfall zum 31. 12. des zweiten Folgejahres, Verschiebung bei
  Karenz) und Abs 8. Der Verfall ist die praktisch wichtigste Regel.
* `pause`: Teilung in mehr als drei Pausen oder ohne dienstliches Interesse wird als eingehalten gewertet (§ 14c Satz 2). § 14e Abs 1
  Satz 2 (Sonntag) fehlt auch unter ‚Nicht modelliert‘.
* § 60a Abs 5 ist nicht durch ‚das Ende der Ausbildung ist Eingabe‘ abgedeckt: Das Ausbildungsende steuert auch die Sechzigstel.
  Bei Karenz ohne Bezüge verlängert sich die Fünfjahresfrist, die Funktion gibt nach fünf Kalenderjahren `keiner` (Wirkung klein).
* `verjaehrt` ab 2015 ohne die COVID-19-Fristenunterbrechung 2020 (betrifft Ansprüche aus 2017); der Kopf sagt dazu nichts
  (Anwendbarkeit auf § 42 nicht geprüft).
* § 46 (sinngemäße Anwendung des 10. Abschnitts NÖ LBG: Umwandlung von Jubiläumsbelohnungen in Freistellung, Erwerb zusätzlichen
  Urlaubs) und § 49 Abs 2 (Sonderurlaub kann für dienstzeitabhängige Rechte unberücksichtigt bleiben) berühren §§ 44, 54, 40 und 57;
  sie sind nirgends als Annahme genannt.
* § 40: Die Lesart ‚Schwelle am Beginn der Verhinderung‘ ist fest verdrahtet, obwohl der Kopf selbst sagt, die Frage sei nicht
  geregelt; ein Satz, der den Unterschied zeigt, fehlt. Offen ist auch, ob Zeiten nach Abs 7 und Mutterschutz (Abs 8 letzter Satz)
  in `Frueher` gehören.

## Klasse 4

* `uebernahme_lesarten`: Der Docstring nennt Juni, November und September, der Satz prüft 1. 4., 2. 4., 1. 10. und 2. 10.
* `terminFolgend` gibt bei Erfüllung genau am 1. 7. bzw. 1. 1. den Termin ein Jahr später (‚nach dem Tag‘); das sollte bei der
  Lesart stehen.
* `frage_vierzehn_stunden` nennt § 14g Abs 2, nicht Abs 1.
* `anspruch`, Zweig Dienstunfall: Der Kommentar ‚dann bleibt die Prüfung nach Abs 1‘ passt nicht zu `.nichtErfasst`.

## Ohne Befund

§ 57 Abs 2 Fenster (2. 10. und 1. 4. einschließlich), § 40 Abs 1, 3, 7, 8 und 9 (Grenzen und Deckel), Kette nach Abs 5 als genannte
Lesart, § 44 Abs 1 bis 3 samt 1. Jänner, § 14b Abs 1 bis 4, § 14e Abs 2, Grenze des sechsten Geburtstags (29. 2. wird zum 28. 2.),
§ 71 Abs 11 als Eingabe. Das Zitate-Gate meldet für die Module unter `NOeLVBG` nichts.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `Ausbildungskosten.ersatz` gibt vor dem 10. Dezember 2024 `none`; RS0131212 mit Analogie-Vermerk im Kopf; Befund auf die Fassung seit diesem Tag eingeschränkt; Grenzbeispiel 9./10. Dezember |
| 1.2 | `Arbeitszeit.nachtarbeit`: Der Durchschnitt gilt auch bei Nachtschwerarbeit; Beispiel 9000/480 |
| 1.3 | § 40 Abs 2 wird gerechnet (Sechsteltage in `verbraucht`, `hoeheAmTag`, `Lage.gewicht`); Beispiele bei 70 v.H. |
| 2.1 | Als Annahme genannt: eine abgeschlossene Ausbildung, Freigrenze auf die Kosten insgesamt |
| 2.2 | § 60a Abs 2 ganz unter ‚Nicht modelliert‘ |
| 2.3 | Befund umformuliert, Lesart zu Z 4 ergänzt |
| 2.4 | Frage nennt Kündigungstag; zweiter Fall (20. Jänner: 4 900 Euro) mitbewiesen |
| 2.5 | `kuerzungGesamt` und `kuerzungRest`; `nachKuerzung` gibt `none`, wenn sie auseinandergehen |
| 2.6 | `anteilCent` mit `stichtag`, ab 25 Jahren `none` |
| 2.7 | Frage nennt Vollbeschäftigung und § 54 Abs 6 |
| 2.8 | Eigene Prüfung `Arbeitszeit.ruhezeit` mit Beispielen |
| Klasse 3 | Umkleidezeit nie `nein`, Betriebe offen; § 43 Abs 7 und 8, § 14c Satz 2, § 14e Sonntag, § 60a Abs 5, COVID-Unterbrechung, §§ 46 und 49 Abs 2 unter ‚Nicht modelliert‘. Zur Schwellen-Lesart des § 40: unverändert, sie steht unter ‚Lesarten‘; die Funktion nimmt die Monate als Eingabe, `anspruchstage_grenzen` zeigt den Unterschied an der Grenze |
| Klasse 4 | Docstrings zu `uebernahme_lesarten` und `terminFolgend`, Frage zu 14 Stunden (§ 14g Abs 1), Kommentar im Dienstunfall-Zweig berichtigt |
