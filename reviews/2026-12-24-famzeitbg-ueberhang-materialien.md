# Review: FamZeitbG, Überhang der Freistellung und Materialien (24. 12. 2026)

Unabhängige Gegenprüfung. Keine Rechtsauskunft.

## Antworten vor Ansicht von Code und Diff (nur aus den Quellen)

**a) Familienzeit und Bezug 1. bis 31. 8. 2024, danach geringfügig, Bildungs- und Väterkarenz, Rückkehr 21. 9. 2025.**
Schadet nicht. Genau dieser Sachverhalt ist OGH 10 ObS 88/26b vom 20. 10. 2026 (Zurückweisungsbeschluss, Rz 13): Die
spätere Wiederaufnahme schadet auch bei geringfügiger Beschäftigung und nacheinander Bildungs- und Väterkarenz.
Randbedingungen des Falls: aufrechtes Dienstverhältnis, derselbe Dienstgeber, tatsächliche Rückkehr.

**b) 31 Tage Bezug, drei Wochen länger Freistellung vereinbart.**
Kein Text und keine gelesene Entscheidung ordnet den Verlust an. RS0132552 spricht nur von wenigen Tagen (OGH: vier
Tage; OLG Linz 11 Rs 82/26x: elf Tage, als „wohl“ wenige Tage). 10 ObS 68/26m Rz 9 und 10 und 88/26b Rz 8 bis 13
verlangen keine Wiederaufnahme zu einem bestimmten Zeitpunkt. Mit Rückkehr spricht das stark für: nicht verloren.
Der Fall ‚drei Wochen bloße Freistellung‘ selbst ist nicht entschieden. Ohne Angabe zur Rückkehr: offen.

**c) Grenztage.**
* Ende am letzten Bezugstag, Arbeit am nächsten Tag: unschädlich.
* Ein Tag früher: Am letzten Bezugstag wird gearbeitet; er war nicht im gesamten Anspruchszeitraum in Familienzeit
  (§ 2 Abs 1 Z 3; 10 ObS 10/19x Pkt 1.3). Für die beantragte Dauer kein Anspruch. Falle: Die Anspruchsdauer kann nach
  § 3 Abs 3 (NOR40269660) einmalig binnen 182 Tagen ab Geburt geändert werden; bei 31 beantragten und 30
  eingehaltenen Tagen wäre mit Änderung ein Anspruch möglich. Die Materialien von 2016 (nicht veränderbar) geben
  dazu eine ältere Rechtslage wieder.
* Vier Tage länger: unschädlich (10 ObS 10/19x, RS0132552).
* Beendigung ohne Rückkehr: Die Materialien und die Deutung in 10 ObS 10/19x Pkt 5.4, 157/21t Rz 35, 88/26b Rz 10
  sprechen für Verlust; 10 ObS 68/26m Rz 17 lässt ausdrücklich offen, ob die Fortführung überhaupt erforderlich ist.
  Also höchstgerichtlich offen. Nach Beendigung mit Wiedereinstellungszusage und Rückkehr nach rund einem Monat
  (samt Arbeitslosengeld dazwischen): unschädlich (68/26m). Ungerechtfertigte Beendigung durch den Dienstgeber
  unmittelbar nach Bezugsende: laut Materialien keine Rückforderung beim Dienstnehmer.


## Vergleich mit dem Diff

Die Ergebnisse des Modells decken sich mit den Antworten oben: a) `ja`, b) `offen`, c) Ende am letzten Bezugstag `ja`,
ein Tag früher `nein`, vier Tage länger mit Wertung `ja`. Die Beendigung ohne Rückkehr ist nicht abgebildet und so
ausgewiesen. Die Änderung der Anspruchsdauer (§ 3 Abs 3) steht unter `## Nicht modelliert`.

Geprüft und zutreffend: Daten, Gerichte, ECLI, Randzahlen und wörtliche Zitate zu 10 ObS 10/19x (Punkte 5.3, 5.4, 8, 9),
68/26m (Rz 16, 17), 88/26b (Rz 1, 13), OLG Linz 11 Rs 82/26x (‚wohl‘, Revision nicht zugelassen); das Zitat aus
ErläutRV 1110 BlgNR 25. GP, Zu Art. 1, S. 2; die Tageszahlen der drei Fälle und Tag 425. Die neuen Konstruktoren
verallgemeinern nicht in der Rechnung, weil `pruefen` den Anschluss nicht liest.

## Funde

Keine Funde der Klasse 1.

### Klasse 2

1. `AustrianLawLean/FamZeitbG/Anspruch.lean`, `spaetere_wiederaufnahme_10ObS88_26b` und
   `wiedereinstellung_10ObS68_26m`: Beide werten nur ein Intervall ohne Überhang aus. Der spätere Verlauf, nach dem sie
   benannt sind, trägt nichts bei (`anschluss_unerheblich`); jeder andere Konstruktor ergäbe dasselbe. Anders als bei
   `anschluss_unerheblich` sagt der Docstring nicht ‚ausgewiesen‘, und `spaetere_wiederaufnahme_10ObS88_26b` steht als
   Schlüsselsatz in der Zeile `-- Modultabelle:` (AGENTS.md 3.2). Das gilt auch für `frage_spaete_rueckkehr`
   (`Fragen/Familienzeitbonus.lean`): Die Antwort ‚Nein‘ stammt aus der Entscheidung, nicht aus dem Satz.
   Vorschlag: als ausgewiesen kennzeichnen und aus der Modultabelle nehmen.

### Klasse 3

2. `AustrianLawLean/Fragen/Familienzeitbonus.lean`, `frage_drei_wochen_ueberhang`: ‚Auch wenn man drei Wochen nicht
   mehr als wenige Tage ansieht‘ liest sich als ‚höchstens wenige Tage‘, also als das Gegenteil des Gemeinten
   (Wertung `nein`). Vorschlag: ‚Auch wenn man drei Wochen nicht mehr zu den wenigen Tagen zählt‘.

### Klasse 4

3. `site/module.md` ist nicht neu erzeugt, obwohl die Zeile `-- Modultabelle:` geändert ist:
   `python3 tools/module_erzeugen.py --pruefen` meldet einen Fehler (das Gate wird rot). Vor dem Push erzeugen und
   mitcommitten.
4. `Anspruch.lean`, Spannung ‚Die Erwerbstätigkeit „im Anschluss“ weiterführen‘: ‚Nach 10 ObS 88/26b schadet eine
   Wiederaufnahme erst nach mehr als einem Jahr nicht‘ lässt sich als ‚erst nach einem Jahr unschädlich‘ lesen. Besser:
   ‚schadet auch eine Wiederaufnahme nach mehr als einem Jahr nicht‘, mit dem Zusatz Zurückweisungsbeschluss. Dort fehlt
   auch, dass 10 ObS 68/26m (Rz 17) die Erforderlichkeit der Fortführung offen lässt (steht nur unter
   `## Nicht modelliert`).
5. `Anspruch.lean`, `## Nicht modelliert` (Beendigung ohne Wiederaufnahme): 10 ObS 157/21t Rz 39 stützt das Ergebnis
   bei Karenz auch darauf, dass das Dienstverhältnis nicht beendet ist und nichts gegen die Wiederaufnahme spricht.
   Diese Bedingung wäre dort ein nützlicher Satz (`karenzVKG` wirkt sonst unbedingt).
6. `frage_spaete_rueckkehr`: ‚wieder voll gearbeitet‘; die Entscheidung stellt kranken- und pensionsversicherungspflichtige
   Erwerbstätigkeit fest, nicht Vollzeit.

## Prüfblatt (außerhalb des Diffs)

Wiederholt: die Trefferzahlen der beiden Justiz-Suchen (4 und 5) anhand der gespeicherten Trefferlisten, bestätigt.
Auch § 12 Abs 7 (Geburten nach dem 31. 10. 2023) stimmt. Die Lese-Notiz zu den Quellen gibt den Spruch von OLG Linz
11 Rs 82/26x falsch wieder (‚Folge gegeben‘); der Text sagt ‚nicht Folge gegeben‘. Modul und Prüfblatt übernehmen den
Fehler nicht.

Nicht geprüft: Lean-Build (Gate läuft getrennt). Keine RIS-Abfrage.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 (ausgewiesene Fallsätze) | `spaetere_wiederaufnahme_10ObS88_26b` und `wiedereinstellung_10ObS68_26m` als ausgewiesen gekennzeichnet; in der Modultabelle steht statt des ersten `ueberhang_10ObS10_19x`. |
| 2 (Wortlaut der Frage) | Satz in `frage_drei_wochen_ueberhang` umformuliert. |
| 3 (`site/module.md`) | Mit `tools/module_erzeugen.py` im Integrationsschritt erzeugt. |
| 4 (Spannung) | Zurückweisung und die offene Frage aus 10 ObS 68/26m Rz 17 ergänzt, Satz klarer. |
| 5 (Karenz nach 157/21t Rz 39) | Unter „Nicht modelliert“ in `FamZeitbG/Anspruch.lean` ergänzt. |
| 6 (‚voll gearbeitet‘) | Ersetzt durch den Wortlaut der Entscheidung. |
