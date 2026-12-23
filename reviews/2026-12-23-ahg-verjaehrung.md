# Verjährung nach § 6 AHG gegen das Modell zu § 8 StEG 2005 (Issue #1270)

Stand 23. Dezember 2026. Wortlaut: § 6 AHG (`NOR40153328`, seit 1. März 2013), § 8 StEG (`NOR40057731`), § 14 StEG (`NOR40124555`). Übergangsbestimmung zu § 6 ist § 15 Abs 2 AHG (`NOR40270763`): Die neue Fassung des § 6 Abs 1 trat mit Ablauf des 28. Februar 2013 in Kraft;
die frühere Fassung (`NOR12012971`, „aus einem Verbrechen“) ist nicht modelliert.

**Nachtrag** (Durchsicht zu PR #1277, `2026-12-23-pr1277-maintainer.md`): Dieser Bericht beschreibt den ersten Stand. Seither rechnen beide Modelle auch § 2 1. COVID-19-JuBG, den Zugangstag und das Ende der drei Monate an einem
freien Tag als Spanne, unmögliche Eingaben als `none`. Die Punkte dazu unter „Offenes“ sind damit geändert. Rechtsprechung: Rechtssätze zu `AHG §6` und die genannten Entscheidungstexte gelesen.

## Wortlaut nebeneinander

| § 6 Abs 1 AHG | § 8 StEG |
|---|---|
| drei Jahre nach Ablauf des Tages, an dem „der Schaden dem Geschädigten bekanntgeworden ist“ | drei Jahre nach Ablauf des Tages, an dem „die anspruchsbegründenden Voraussetzungen bekannt geworden sind“ |
| „keinesfalls aber vor einem Jahr nach Rechtskraft einer rechtsverletzenden Entscheidung oder Verfügung“ | „keinesfalls aber vor einem Jahr nach Rechtskraft der Entscheidung oder Verfügung, aus der der Ersatzanspruch abgeleitet wird“ |
| „erst nach zehn Jahren nach der Entstehung des Schadens“ (nicht bekannt oder strafbare Handlung) | „erst in zehn Jahren nach der Festnahme oder der Anhaltung“ |
| Hemmung durch die Aufforderung nach § 8 für die Frist oder bis zur Zustellung der Antwort | ebenso, nach § 9; dazu bei Wiederaufnahme zum Nachteil |

## Entscheidungen je Zeile

| Zeile | Wortlaut | Rechtsprechung | Entscheidung |
|---|---|---|---|
| Zehn Jahre | „erst nach zehn Jahren“; ob daneben das Mindestjahr und bei späterer Kenntnis die drei Jahre gelten, sagt er nicht | RS0050336 (1 Ob 16/88, 1 Ob 23/12g): Ablaufhemmung auch für die zehn Jahre. RS0130160 (1 Ob 41/15h): spätestens zehn Jahre, früher, wenn die drei Jahre früher enden. RS0050392 | AHG: Beide Modelle lagen falsch. Ohne strafbare Handlung das frühere Ende, mit ihr die zehn Jahre, das Mindestjahr immer daneben. StEG: keine Entscheidung; wenn die drei Jahre nach den zehn enden, `offen`, sonst wie AHG. |
| Hemmung beim Mindestjahr | „Die Verjährung wird … gehemmt“, ohne Aussage zum Mindestjahr | 1 Ob 373/98d: Aufforderung in einer noch mehr als drei Monate wirksamen Ablaufhemmung ist bedeutungslos. 1 Ob 55/04a: Hemmung des Mindestjahrs vom Berufungsgericht angenommen, unbestritten, nicht geprüft. RS0122387 | Gleich gerechnet: Endet die Hemmung vor dem Ende des Mindestjahrs, verlängert sie es nie. Reicht sie darüber hinaus, `offen`. |
| Aufforderung zwischen den drei Jahren und dem Ende des Mindestjahrs | wie oben | 1 Ob 373/98d; 1 Ob 8/02m (abgelaufene Frist wird nicht gehemmt); 1 Ob 41/99g (Grenztag, Hilfsbegründung: eine am letzten Tag zugegangene Aufforderung hemmt) | Gleich gerechnet, nach derselben Regel: keine Wirkung, wenn die Hemmung vorher endet, sonst `offen`. |
| Hemmungstage vor der Kenntnis | die Frist läuft erst nach dem Tag der Kenntnis | 1 Ob 87/23k, 1 Ob 107/15i: Fortlaufhemmung hindert Beginn oder Weiterlauf | Gleich gerechnet: Sie zählen nicht (das AHG-Modell lag falsch). Für die zehn Jahre zählen die Tage ab der Entstehung. |
| Letzter Tag an einem freien Tag | schweigt | RS0017550 (§ 903 ABGB), 1 Ob 55/13i und 7 Ob 157/07z (Art 5 EuFrÜb), 1 Ob 41/99g (AHG: Samstag → Montag) | Gleich gerechnet: Verschiebung über `Grundlagen.Fristende` mit `Regel.zivilrecht`, Karfreitag offen. |

Zum freien Tag: Die Klage ist eine Handlung, die vor Fristablauf vorzunehmen ist; der OGH wendet § 903 Satz 3 ABGB und Art 5 EuFrÜb auf Verjährungsfristen an. `ABGB.Verjaehrung` verschiebt nicht und sagt das
im Dateikopf („hier nicht angewendet“); `ABGB.VerjaehrungHemmung` rechnet die Verschiebung (`endeZivil`). Die Module geben damit keine entgegengesetzten Antworten auf die Rechtsfrage, aber
`ABGB.Verjaehrung` rechnet nur bis zum rechnerischen Ende (offen, siehe unten).

## Über die Tabelle hinaus

* **Antwort auf die Aufforderung:** Das AHG-Modell ließ jede Antwort die Hemmung beenden. RS0126070 verlangt für das StEG eine eindeutige Antwort und nennt § 6 Abs 1 AHG nur für die Art der Hemmung. Für das AHG ist
  die Eindeutigkeit jetzt eine Wertung.
* **Strafbare Handlung:** jetzt eine Wertung (`strafbar`), „nicht bekannt geworden“ ist `kenntnis := none`.
* **Vor 2000:** Jede Fristfunktion gibt `none`, wenn ein Datum vor dem 1. Jänner 2000 liegt, auch bei den zehn Jahren; Grenztests auf beiden Seiten.

## Verhältnis der Modelle

`StEG.Verfahren.steg_gleich_ahg`: Ohne Wiederaufnahme, bei einem Freiheitsentzug ab 2005 und wenn die Kenntnis nie eintrat oder ab der Festnahme so früh, dass die drei Jahre nicht nach den zehn enden,
ist die Klagefrist dieselbe wie nach dem AHG-Modell mit der Festnahme als Entstehung des Schadens. Gegenbeispiel (`beispiel_ahg_und_steg`): Festnahme am 1. November 2025, Kenntnis am 1. Dezember 2033; am
3. November 2035 nach dem AHG-Modell verjährt, nach dem StEG-Modell `offen`.

## Mutationsprüfung

`tools/mutiere.py -j 1`. `AHG/Haftung.lean` (Definitionen der Verjährung): 100 Mutanten, 78 gültig, 71 getötet, 7 überlebt. Fünf davon waren ungeprüfte Grenzen von `endeUnter` (letzter Tag des Mindestjahrs,
Hemmung endet genau an ihm, Eindeutigkeit der Antwort beim Mindestjahr, Karfreitag); `verjaehrung_mindestjahr_grenzen` bindet sie (Nachlauf zu `endeUnter`: 18 gültig, alle getötet). Zwei sind gleichwertig: `mindestEnde` mit 1 statt 0 ohne Rechtskraft (jede Frist liegt weit darüber) und `eindeutigkeit` mit `offen` statt `nein` ohne Antwort
(ohne Antwort hängt `hemmungEnde` nicht an der Eindeutigkeit). `StEG/Verfahren.lean` (`klagefristRechnung`, `klagefrist`): 3 gültige Mutanten, alle getötet; für `alsAhg` und `verjaehrt` gab es keinen
gültigen Mutanten.

## Offenes

* Ob die zehn Jahre des § 8 StEG eine späte Kenntnis begrenzen; ob das AHG-Ergebnis zur strafbaren Handlung (zehn Jahre statt drei, auch bei Kenntnis) so ausjudiziert ist: Eine Entscheidung dazu wurde nicht
  gefunden, das Modell folgt dem Wortlaut und RS0050392.
* Ob eine Hemmung, die über das Ende des Mindestjahrs hinausreicht, dieses verlängert.
* Ob das Ende der drei Monate des § 8 AHG und § 9 StEG selbst auf den nächsten Werktag rückt.
* `ABGB.Verjaehrung` und andere Verjährungsmodule rechnen ohne Verschiebung am freien Tag.
* Nicht modelliert: Vergleichsverhandlungen, Hemmung und Unterbrechung nach §§ 1494 ff ABGB, endgültiges Absprechen (RS0050345), frühere Fassung des § 6.
