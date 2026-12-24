# Semantisches Review vom 24. Dezember 2026: HGG 2001, Ausbau (Besoldung, Entschädigung, Einkommen, Verjährung)

Reviewer: frische Sitzung, geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` in zwei Schritten: zuerst eigene
Antworten aus Signaturen, Fragen ohne Antworten und dem Gesetzestext, erst danach der Code.

## Gegenstand

* `AustrianLawLean/HGG/Besoldung.lean`, `HGG/Entschaedigung.lean`, `HGG/Einkommen.lean`, `HGG/Verjaehrung.lean`
* `AustrianLawLean/Fragen/Heeresgebuehren.lean` (neue Fragen)

Quellen: gespeicherte RIS-Seiten (HGG 2001 gesamt, Fassung 24. 12. 2026, frühere Fassungen 2019 und 2022, BGBl. II
Nr. 220/2026, VwGH-Rechtssätze). Keine neuen RIS-Abfragen. Gegenbeispiele mit `#eval` nachgerechnet.

## Ergebnis des blinden Schritts

Die eigenen Antworten stimmen mit dem Modell überein bei: § 6 Abs 4 (30. 8. 2027: Z 1; 31. 8.: 86 vH; 28. 2. 2028: 14 vH;
29. 2.: kein Fall), § 43 Abs 1 (2. 11. 2027) und Abs 2 (30. 6. 2028), § 56a (3. 5. 2030), § 3 Abs 2 am 31. 7. 2021 (frühere
Fassung), § 9b (vier Tage: nichts; fünf: alle ab 2020) und allen acht Fragen. Die Rechtssatz-Zitate zu 2006/11/0124 X01,
2005/11/0138 X02, 2003/11/0303 X02 und 2004/11/0085 X01 stimmen mit den gespeicherten Texten überein.

## Klasse 1: Richtung und Rundung

1. **`Einkommen.kuerzen`, `kuerzung_hoechstens`: die Kürzung überschreitet 80 vH.** § 30 Abs 4: FU und PU dürfen gemeinsam
   „in keinem Fall“ 80 vH übersteigen. Der Satz beweist selbst die Summe 160001 bei einer Grenze von 160000, unter einem Namen,
   der „höchstens“ sagt. Lesart 2 nennt die Abweichung, aber der Wortlaut schließt sie aus. Vorschlag: so runden, dass die
   Summe die Grenze nie übersteigt (abrunden), und `(kuerzen bg l).sum ≤ 80 vH` allgemein beweisen. Auch die Grenze selbst
   sollte nicht aufgerundet werden.
2. **`Besoldung.verguetung`: weicht vom festgestellten Tagessatz ab.** BGBl. II Nr. 220/2026 Z 9 stellt 116,59 € je Tag fest.
   Das Modell rundet erst die Summe: 100 Tage ergeben 11 658,98 € statt 11 659,00 €. Vorschlag: Tagessatz runden, dann
   vervielfachen, oder beide Werte als Lesarten führen.

## Klasse 2: Widerspruch zum Text

1. **`Einkommen.nettoeinkommen`: Steuerabzug auch für die Entschädigung.** Der Doc-Kommentar nennt „§ 27 Abs 5 und § 38
   Abs 5“ und zieht die Einkommensteuer ab. § 27 Abs 5 ordnet das an, § 38 Abs 5 nicht: „Das Einkommen besteht aus dem
   Gesamtbetrag der Einkünfte“. Beispiel: Einkünfte 40 000, Steuer 8 000, Freibetrag 500: Das Modell gibt 32 500, nach
   § 38 Abs 5 mit § 61 Abs 10 sind es 40 500. Die Entschädigung Selbständiger wird zu niedrig.
2. **`Besoldung.anrechenbareTage`: zählt Übungen nach ihrem Beginn.** § 61 Abs 20 stellt auf geleistete Übungen und Tage ab.
   `anrechenbareTage [⟨⟨2024,8,31⟩, 10⟩] = 0`, obwohl neun Tage ab dem 1. 9. 2024 geleistet wurden; richtig wären zehn. Ebenso
   verliert eine Übung ab 30. 12. 2019 ihre Tage im Jahr 2020 (`fuenf_tage_grenze` hält das fest). Das steht nur im
   Doc-Kommentar, nicht unter den Lesarten. Vorschlag: Eingabe tageweise oder an den Stichtagen geteilt.
3. **`Verjaehrung.zurueckforderbar`: Schweigen wird „ja“.** `zurueckforderbar true false = true`: Jede geleistete, nicht
   verjährte Zahlung wäre zurückforderbar, auch eine zu Recht geleistete. § 56a Abs 3 sagt nur, wann nicht zurückgefordert
   werden kann. Vorschlag: nur den Ausschluss modellieren (`none` oder `.offen` sonst).

## Klasse 3: fehlende Fälle und überzogene Aussagen

1. **`Besoldung.erstattung`, Befund 2.** In den Fällen der Z 2 werden `volle`, `teilTage`, `monatsTage` nicht gelesen:
   `erstattung ⟨2027,3,1⟩ ⟨2027,11,15⟩ .sonstig 0 0 30 352235` gibt 3 442,88 € auch ohne eine einzige Prämie. Lesart 2 nennt
   die sechs Prämien, aber der Befund „erstattet nie mehr, als er an Monatsprämie bekommen hat“ ist damit nicht bewiesen:
   `erstattung_kleiner_als_praemien` vergleicht nur die Sätze 28,58 und 32,99 vH.
2. **`Einkommen.basis`: § 29 Abs 2 fehlt.** `basis .familienunterhalt .fruehere true ⟨none,none,none,none⟩ = .keineUnterlage`
   (ebenso `.erstmalsLaufendesJahr` ohne vorherige Aufnahme). Kann keine Bemessungsgrundlage ermittelt werden, ist der
   Familienunterhalt nach der Mindestbemessungsgrundlage zu bemessen.
3. **§ 38 Abs 1 mit Abs 5 (`aufJahr`, `@key p38/abs5`).** Zeiten einer Wehrdienstleistung zählen nach Abs 1 bis 4 nicht,
   auch nicht bei früher Veranlagten. Dafür gibt es keine Eingabe; `monatsgrundlage` (ein Zwölftel, § 27) ist für § 38 zu
   niedrig. Beispiel: 1 100 000 ct in elf Monaten (ein Monat Übung) ergeben 100 000 je Monat, nicht 91 667.
4. **`Besoldung.verguetung`: Tage werden nicht verbraucht.** Dieselben Übungstage ergeben für jede weitere Maßnahme wieder
   den vollen Betrag. Es fehlt eine Eingabe für bereits zuerkannte Beträge oder ein Eintrag unter „Nicht modelliert“.
5. **§ 52 fehlt (`einsatzmonatsgeld`).** Beim Aufschubpräsenzdienst im Anschluss an den Grundwehrdienst gebührt im Einsatz
   das Einsatzmonatsgeld neben der Grundvergütung. § 52 Satz 1 stellt diese Personen sonst dem Grundwehrdienst gleich; wer
   deshalb `grundwehrdiener = true` eingibt, bekommt `.kein`. Ergänzen oder unter „Nicht modelliert“ nennen.
6. **`Entschaedigung.entschaedigung`: keine Art des Wehrdienstes.** § 36 Abs 1 nennt vier Dienstarten; die Funktion gibt die
   Pauschale für jeden Aufruf, ohne Eingabe und ohne ausgewiesene Annahme.
7. **`Entschaedigung.uebergenussSumme`, `@key p42/abs4`.** Satz 2 (nicht ersetzte Aufwendungen eines Arbeitgebers nach § 40
   Abs 1 Z 2 sind Übergenuss) fehlt.
8. **`Verjaehrung`, Befund 1.** „Vor dem 1. 12. 2019 verjährte … nicht der Anspruch auf Leistungen“ wird mit
   `anspruch_vor_2019_offen` belegt, das gerade `.offen` beweist. Auch eine Geltendmachung vor dem 1. 12. 2019 ergibt `.offen`,
   obwohl damals nach eigener Darstellung keine Verjährung bestand.
9. **`Verjaehrung`, Befund 2.** `haerte_hoechstens_ausmass` beweist den Ausschluss bei Übergenüssen nicht
   (das tut `haerte_beispiele` am Beispiel).
10. **`Verjaehrung.verzichtMoeglich`.** `@key p55/abs2` steht an einer Funktion, die Abs 2 (Abzug, Raten) nicht abbildet; die
    im Kommentar genannte Stundung ist nicht modelliert.
11. **`Entschaedigung.AntragLage`.** „ein verspäteter Antrag ist damit nicht endgültig verloren“ sagt zu viel: Die
    Wiedereinsetzung ist zulässig, hat aber die Voraussetzungen des § 71 AVG.

## Klasse 4: kleinere Unschärfen

1. `bemessung_beispiele`, Doc-Kommentar: „ein Bezug von 30 Tagen (je 30.000 ct) ergibt bei 92 Tagen 92.000 ct je Monat“.
   `grundbetragKurz 900000 30 92 = 920000`; der Satz rechnet mit 90 Tagen (900 000) und mit 10 000 ct je Tag (306 667).
2. `verordnung_2026_nachgerechnet`: Offiziere lit. a fehlt, obwohl Befund und Kommentar das Einsatzmonatsgeld nennen.
3. `ablauf`: Bei Beginn am Monatsende klemmt `plusMonate` und `vortag` zieht noch einen Tag ab (Beginn 31. 8. 2027:
   Ablauf des sechsten Monats 28. 2. 2028 statt 29. 2.; Ende am 28. 2. ergibt 86 statt 100). § 902 Abs 2 ABGB führt nicht auf
   den „Tag davor“; die Berufung darauf prüfen.
4. `frage_uebergenuss_verjaehrt`: „war sie mit 1. März 2021 verjährt“; der 1. 3. 2021 ist noch rechtzeitig
   (`rueckforderung_vor_2019`), verjährt ist sie danach.
5. `mehrereArbeitgeber`: § 42 Abs 3 gewährt „auf seinen Antrag“; die Eingabe fehlt.
6. § 6 Abs 4 spricht vom „Wehrpflichtigen“; `erstattung` fragt danach nicht. Abs 5 Z 2 (Geburt) spricht dafür, dass auch
   Frauen erfasst sind; anhand des WG 2001 hier nicht geprüft.

## Prüfblatt, Stichproben

§ 2: Abs 2 Z 1 (entschuldigt versäumte Milizübung, Ansprüche nach dem 6. Hauptstück) ist in `entschaedigung` nicht
erwähnt, ohne Einfluss auf die Rechnung. §§ 44, 51: keine Wirkung auf die Beträge, bestätigt. § 52 (im Prüfblatt unter
„44-52, nicht modelliert“): hat Wirkung, siehe Klasse 3 Punkt 5.

## Erledigung

Bearbeitet am 24. Dezember 2026; die Module bauen mit `--wfail`.

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: `kuerzen` rundet ab; neuer Satz `kuerzen_nie_ueber_grenze` beweist die Grenze allgemein. |
| 1.2 | Behoben: `verguetung` rundet den Tagessatz und vervielfacht dann. |
| 2.1 | Behoben: `nettoeinkommen` zieht die Steuer nur beim Familienunterhalt ab. |
| 2.2 | Behoben: `tageAb` zählt die Tage nach ihrem Datum (aufeinanderfolgende Übungstage als Lesart). |
| 2.3 | Behoben: `zurueckforderbar` gibt nur den Ausschluss oder `none`. |
| 3.1 | Behoben: `erstattung` rechnet die Fälle der Z 2 mit den tatsächlich gebührten Prämien; Befund neu gefasst. |
| 3.2 | Behoben: beim Familienunterhalt ohne Unterlagen die Mindestbemessungsgrundlage. |
| 3.3 | Behoben: neue Funktion `monatsdurchschnitt` ohne die Tage des Wehrdienstes. |
| 3.4 | Unter „Nicht modelliert“ genannt. |
| 3.5 | Unter „Nicht modelliert“ genannt: § 52 ist nicht abgebildet, die Eingabe entscheidet der Aufrufer. |
| 3.6 | Behoben: Eingabe `dienstNachAbs1`. |
| 3.7 | Behoben: `uebergenussNichtErsetzt`. |
| 3.8, 3.9 | Befunde neu gefasst. |
| 3.10 | Behoben: `stundungMoeglich`; § 55 Abs 2 im Übrigen als nicht modelliert gekennzeichnet. |
| 3.11 | Kommentar zu `AntragLage` eingeschränkt. |
| 4.1, 4.2, 4.4 | Kommentar, Beispiel und Frage berichtigt. |
| 4.3 | Behoben: Fristende am Monatsende in `ablauf`, Satz `ablauf_monatsende`. |
| 4.5 | Behoben: Eingabe für den Antrag. |
| 4.6 | Unter „Nicht modelliert“ genannt. |
