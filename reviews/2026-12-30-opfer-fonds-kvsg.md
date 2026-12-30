# Review: EntschFG-Fristen und KVSG-Hausrat (30. Dezember 2026)

Geprüft gegen die RIS-Gesamttexte. Kein Build, keine Änderung am Code. Pfade unter `AustrianLawLean/`.

## Befunde

### Klasse 1 (falsches Ergebnis oder falsche Aussage)

1. `KVSG/Hausrat.lean:105-113` (`einzelpruefung`), Beispiel `beispiel_ausnahme_einkommen`: Abs 4 gibt `ja` auch ohne jeden Verlust. `einzelpruefung 15000 0 0 100 .nein = .ja`, ebenso mit 0 Punkten und `alter = .ja`. § 5 Abs 1 setzt „Wegnahme, Verlust oder Zerstörung von Gegenständen“ voraus; Abs 4 erlässt nur den Bruchteil. Es braucht `0 < punkte`; Beispiel und Docstring („auch ohne Punkte“) ändern.
2. `Fragen/OpferFondsKVSG.lean:33-39` (`frage_hausrat_kind_51000`): „Bekommen Sie eine Entschädigung? Ja.“ § 13 Abs 1: Ansprüche nach §§ 5 und 9 „erlöschen“, wenn sie nicht bis 31. Dezember 1960 angemeldet werden. Heute ist ohne Anmeldung die Antwort Nein; §§ 1 bis 4 sind auch nicht geprüft. Frage auf 1958 und „Ist der Bruchteil erreicht?“ umstellen und § 13 nennen. Ebenso `:41-47` („Haben Sie Anspruch?“).
3. `EntschFG/Fristen.lean:12` und `:61-62`: „die Funktionen geben dafür `offen`“ stimmt nur für `laenderGebrauch`. `laenderAntrag ⟨2008,3,15⟩ ⟨2010,3,31⟩ = .ja`; `nochNichtVerjaehrt` kennt gar keinen Vorfassungsfall.
4. `EntschFG/Fristen.lean:49-52`: „ein Rechtssatz im Justizbereich“ und „keine Treffer in Vwgh, Vfgh und Lvwg … Suche nach dem Gesetzesnamen“. Laut `fleet/state/work/opfer-fonds-kvsg/RIS-WEB.md` liefert die Wortsuche in der Justiz 9 Treffer (auch RS0042656) und beim VwGH 2 (2009/08/0016, 2003/08/0227), alle ungeöffnet außer RS0117209. Lvwg ist dort nicht belegt. Die Norm-Suchen zu §§ 8, 13a, 38 ergaben 0.
5. `EntschFG/Fristen.lean:51`: „Wortlaut noch nicht gelesen (RIS-WANT)“ ist überholt. Er liegt vor (RIS-WEB.md Punkt 1) und betrifft die Verjährung: Der Einwand bei um wenige Wochen verspäteter Antragstellung von Opfern politischer Verfolgung sei unangemessen. Auswerten (Reichweite: „allg“, kein Paragraph) und prüfen, ob `## Spannungen: Keine` und `nein` kurz nach dem Ende so stehen bleiben können.
6. `Fragen/OpferFondsKVSG.lean:28`: „ob ein Fristende auf einen Feiertag fällt, ist hier nicht berechnet“ ist falsch. `laenderAntrag` rechnet das (`rechtzeitigMitOderOhneVerschiebung`); der 31. März 2015 ist ein Dienstag.
7. `KVSG/Hausrat.lean:69`: „§ 20 und § 21: Schlussbestimmungen, die Verordnungen nennen“. § 20 betrifft Personal und Mittel, § 21 die Vollziehung; keine Verordnungen.
8. `KVSG/Hausrat.lean:65`: „Anrechnung von Zuwendungen ab 1.000 S“. § 4 Abs 5: nur soweit sie 1000 S „übersteigen“, und nur für die Anrechnung nach Abs 4.

### Klasse 2 (fehlende Bedingung oder irreführende Prosa)

9. `EntschFG/Fristen.lean:147` (`laenderAntrag`): prüft § 38 Abs 1 nicht. `laenderAntrag ⟨2014,6,1⟩ ⟨2016,1,1⟩ = .ja`, obwohl `laenderGebrauch ⟨2014,6,1⟩ = .nein`. Mit `laenderGebrauch` verknüpfen.
10. `KVSG/Hausrat.lean:115-122` (`anspruch`): Abs 3 überträgt nur die Voraussetzungen „hinsichtlich der Einkommenshöhe“. Das Modell verknüpft die ganze Einzelprüfung (auch Alter nach Abs 4 und Punkte), ohne das als Lesart zu nennen. Beispiel: Geschädigter 70 (ja), Berechtigte Person mit 50.000 S und 30/100 → `nein`. Der Docstring muss die Einschränkung nennen.
11. `KVSG/Hausrat.lean` (Annahmen `:59`, Nicht modelliert): § 6 fehlt. Einkünfte von Ehegatten im gemeinsamen Haushalt und von Lebensgefährten sind zusammenzurechnen; Verlustvorträge sind hinzuzurechnen. Wer nur das eigene Einkommen eingibt (2 × 40.000 S), bekommt ein falsches `ja`. §§ 7 und 8 fehlen ebenfalls.
12. `KVSG/Hausrat.lean:110`: unmögliche Eingaben werden nicht abgefangen: `einzelpruefung 60000 0 0 0 .nein = .ja` (Höchstpunkte 0).
13. `KVSG/Hausrat.lean:67`: § 13 Abs 1 (bis 31. Dezember 1960, „erlöschen“) ist eine rechenbare Frist im Gesetz; „Fristen … sind nicht gerechnet“ begründet das nicht. Den Ausschluss im Kopf deutlich nennen (vgl. B287/65: materiellrechtlich, zu § 13 Abs 3).
14. `KVSG/Hausrat.lean:32-35`: „Zu § 5 selbst gibt es … keinen Rechtssatz; die Suche nach § 5 steht noch aus“ widerspricht sich. Die Suche ist laut RIS-WEB.md erledigt (0 Treffer, Norm-Feld unsicher); B287/65 ist neu. Den internen Pfad `state/ris-web/…` und „Reader“ streichen.
15. `EntschFG/Fristen.lean:42-45`: COVID nur für Enden vom 22. März bis 30. April 2020. Wäre die Zeit nicht einzurechnen (Fortlaufshemmung), träfe das auch spätere Enden: `nochNichtVerjaehrt ⟨2016,1,1⟩ ⟨2021,1,2⟩ = .nein`. Entweder `offen` ausdehnen oder die Annahme nennen.
16. `EntschFG/Fristen.lean:159-161`: Der Docstring behauptet `offen` bis 2. Jänner 2018; der Satz beweist nur das Ende und `ja` am 30. Dezember. Zwei Konjunkte ergänzen.
17. `EntschFG/Fristen.lean:69`: „Die Verjährung endet nie vor dem 31. Dezember 2017“ ohne Allsatz (`∀ z, le ⟨2017,12,31⟩ (verjaehrungsEnde z)`).
18. `EntschFG/Fristen.lean:12`: „Vorfassungen von § 13a“: INDEX.md führt für § 13a keine frühere Fassung (nur § 38 hat welche).

### Klasse 3 (Wortlaut und Stil)

19. `EntschFG/Fristen.lean:34-36`: „Der Text sagt nicht ausdrücklich, ob der Tag der Zustellung mitzählt“: „nach Ablauf des Tages der Zustellung“ sagt, dass er nicht mitzählt.
20. `EntschFG/Fristen.lean` Kopf (4): nennt nur § 33 Abs 2 AVG; für die Verjährung läge § 903 ABGB näher (Ergebnis gleich `offen`). § 13a gilt nur für Ansprüche „nach Teil 1“; in Kopf und Docstring ergänzen.
21. `KVSG/Hausrat.lean` Befund 1: „auch nicht wegen … eines fehlenden Bruchteils“ ist sinnlos (gemeint: Abs 4 erlässt nur den Bruchteil). Abs 5 zählt nur „dem Geschädigten gegenüber“ unterhaltsberechtigte Kinder; der Docstring lässt das weg.

Geprüft und ohne Befund: Grenzen 48.000/72.000/15.000 S samt Kinderzuschlag, Bruchteile, Vorrang von Abs 2, Alter nach beiden Lesarten, Monatsende nach § 38 Abs 2, Untergrenze 2017, Zitate in „…“, VfGH B206/61 und B144/65.

## Eigene Antworten (vor dem Lesen des Codes)

- (a) § 8: 24 Monate ab Inkrafttreten, gleicher Monatstag; Wochenendverschiebung steht nicht im Gesetz (offene Lesart). Randtage: Ende und Folgetag.
- (b) § 13a: Jahrestag der Zustellung plus 5 Jahre; Ende ist der spätere aus diesem Tag und 31. Dezember 2017 (ein Sonntag). Grenze: Zustellung 31. Dezember 2012 / 1. Jänner 2013.
- (c) § 38 Abs 2: letzter Tag des 24. Kalendermonats nach dem Monat des Gebrauchs.
- (d) Ohne Kinder: 48.000 → 25/100 reicht; 48.001 und 72.000 → 34 nötig; 72.001 → nichts. Je Kind +3.000 (ein Kind 51.000/75.000, zwei 54.000/78.000; 15.000 → 18.000/21.000). Abs 4: 70 bei Inkrafttreten oder Einkommen bis 15.000: kein Bruchteil nötig, aber ein Verlust; Abs 2 bleibt.
- (e) Tod vor Ende 1955: Einkommen der sonst anspruchsberechtigten Person; Tod nach 1955: Einkommensgrenzen für beide; lebend: nur Geschädigte Person.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Abs 4 ohne Verlust | `KVSG/Hausrat.lean` `einzelpruefung`: Ausnahme nur mit `0 < punkte`; `beispiel_ausnahme_einkommen` angepasst |
| 2 Frage Hausrat ohne Anmeldung | `Fragen/OpferFondsKVSG.lean`: Frage mit Anmeldung 1959 (ja), verspätete Anmeldung 1961 (nein); `rechtzeitigAngemeldet`, `anspruchAngemeldet` |
| 3 Kopf „offen vor 2013“ | `EntschFG/Fristen.lean` Kopf: Vorfassungen für § 29 und § 38 genannt; `laenderAntrag` mit `laenderGebrauch`; `schiedsinstanzFrist` offen vor 26. 4. 2007 |
| 4 Rechtsprechung überholt | Abschnitt „Rechtsprechung“ neu nach RIS-WEB (RS0117209, VwGH-Treffer nicht geöffnet) |
| 5 RIS-WANT „noch nicht gelesen“ | erledigt: RS0117209 gelesen (Verjährungseinwand), als Spannung vorläufig, nicht als Spannung geführt |
| 6 Frage Feiertag „nicht berechnet“ | Satz entfernt; `laenderAntrag` rechnet das Ende |
| 7 §§ 20, 21 „Verordnungen“ | korrigiert: Personal, Vollziehung |
| 8 § 4 Abs 5 ohne Zusatz | Nicht-modelliert-Liste: Anrechnung über 1.000 S nach § 4 Abs 5 |
| 9 `laenderAntrag` ohne Gebrauch | verknüpft (`match laenderGebrauch`); Beispiel 2014 ergibt `nein` |
| 10 Abs 3 Umfang | als Lesart im Kopf und im Docstring benannt |
| 11 § 6 Einkommen | Eingabe; Zusammenrechnung nach § 6 Abs 1 im Kopf benannt |
| 12 Höchstpunkte 0 | `offen` |
| 13 § 13 Abs 1 Anmeldefrist | modelliert (`rechtzeitigAngemeldet`), § 13 Abs 2 und 3 nicht modelliert |
| 14 „Reader“ und Pfade im Text | entfernt; Rechtsprechung mit Fundstellen, B287/65 ergänzt |
| 15 COVID nur 22.3.–30.4.2020 | Überlappungsregel: jede Frist, deren Lauf die Frühjahrsperiode berührt, gibt nach dem Ende `offen`; Beispiel 2016/2021 |
| 16 Docstring 2. Jänner 2018 | Beispiel um die Tage 1., 2. und 3. Jänner 2018 erweitert (`decide`) |
| 17 Allsatz 31.12.2017 | `verjaehrungsEnde_nicht_vor_2017` bewiesen |
| 18 Vorfassung § 13a | Kopf korrigiert: keine frühere Fassung im Index |
| 19 Zählweise § 13a | Text: der Tag der Zustellung zählt nicht |
| 20 § 903 ABGB, Teil 1 | Verschiebungsfrage nennt § 903 ABGB; § 13a nur für Ansprüche nach Teil 1 |
| 21 Befund 1 und Abs 5 | Befund neu gefasst; Abs 5 nur dem Geschädigten gegenüber |
