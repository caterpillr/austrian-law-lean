import AustrianLawLean.PersFrBVG.Verfahren

/-!
# Praxisfall 20: Schubhaftbeschwerde am 15. Oktober 2019 um 18:04 Uhr, Entscheidung am 23. Oktober 2019: Wochenfrist des Art 6 Abs 1 PersFrBVG versäumt

Der VfGH stellt fest, dass der Beschwerdeführer in seinem Recht auf persönliche Freiheit verletzt wurde, weil das Bundesverwaltungsgericht über die Fortsetzung der Schubhaft nicht binnen einer Woche entschied: Die Woche begann mit dem Einlangen der Beschwerde am 15. 10. 2019 zu laufen (auch wenn sie außerhalb der Amtsstunden um 18:04 Uhr einlangte und erst am nächsten Tag
protokolliert wurde) und endete am 22. 10. 2019; die Entscheidung vom 23. 10. 2019 kam einen Tag zu spät. Das Modell kommt auf dieselben Tage (`pruefeArt6`, `art6Ende`).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH E4272/2019, 26. 6. 2020 (Erkenntnis)
* **ECLI:** ECLI:AT:VFGH:2020:E4272.2019
* **RIS-Dokumentnummer:** JFT_20200626_19E04272_00 (Rechtssatz: JFR_20200626_19E04272_01)
* **Angewandter Rechtssatz:** VfGH E4272/2019, 26. 6. 2020, Rechtssatz: „Die einwöchige Frist begann jedoch am 15.10.2019 zu laufen und endete demnach am 22.10.2019. Die Entscheidung des BVwG über die Beschwerde wurde am 23.10.2019 - somit einen Tag nach Ablauf der Frist - erlassen und auch an diesem selben Tag dem - in diesem Zeitpunkt zuständigen - Erwachsenenvertreter zugestellt.“
* **Tragende Stelle (RIS-Volltext, Begründung III. 3.):** „Die gemäß Art6 Abs1 letzter Satz PersFrSchG gebotene Frist von einer Woche ist grundsätzlich ab dem Einlangen einer Beschwerde bei der zuständigen Behörde zu berechnen“. Und: „Der Verfassungsgerichtshof hat wiederholt darauf hingewiesen, dass der Verfassungsgesetzgeber unabhängig von behördeninternen Vorgängen eine einwöchige Frist als Obergrenze festgelegt hat“.

## Sachverhalt

Der Beschwerdeführer, ein Fremder, wurde am 7. Oktober 2019 nach nicht rechtskräftigem Freispruch aus der Untersuchungshaft entlassen und am selben Tag auf Grund eines Festnahmeauftrags des Bundesamtes für Fremdenwesen und Asyl festgenommen; mit Bescheid vom 8. Oktober 2019 ordnete das Bundesamt die Schubhaft zur Sicherung der Abschiebung an
(zugestellt am selben Tag). Am 15. Oktober 2019 erhob er „rechtzeitig Beschwerde beim Bundesverwaltungsgericht“; sie langte noch am selben Tag ein, nach dem vorgelegten Schreiben um 18:04 Uhr, „somit außerhalb der Amtsstunden des Bundesverwaltungsgerichts“, und wurde erst am nächsten Tag protokolliert. Mit Erkenntnis vom 23. Oktober 2019 wies das Bundesverwaltungsgericht die Beschwerde gegen die Verhängung der Schubhaft und die andauernde Anhaltung als
unzulässig zurück und stellte nach § 22a Abs 3 BFA-VG fest, dass die Voraussetzungen für die Fortsetzung der Schubhaft zum Zeitpunkt der Entscheidung vorlagen; das Erkenntnis wurde am 23. Oktober 2019 dem Erwachsenenvertreter zugestellt.

## Wertungen des Gerichts

* Die Woche läuft ab dem Einlangen (hier 15. 10. 2019, 18:04 Uhr), nicht ab der Protokollierung am 16. 10. und nicht ab Beginn der Amtsstunden. Das Modell nimmt den Kalendertag des Einlangens (`einlangen`).
* Die Frist ist „unabhängig von behördeninternen Vorgängen“ eine „Obergrenze“; auch zusätzliche organisatorische Voraussetzungen ändern daran nichts. Keine Hemmung, keine Verschiebung im Modell (in diesem Fall fiel das Fristende, Dienstag, 22. 10. 2019, auf einen Werktag).
* Keine Aufhebung der verspätet ergangenen Entscheidung, „weil sich die Rechtsverletzung sonst verschärfen würde“: Der Ausspruch beschränkt sich auf die Feststellung der Verletzung (Spruch I). Das Modell stellt nur die Verspätung fest.

## Ergebnis

Spruch: Der Beschwerdeführer ist durch Spruchpunkt A) II. des Erkenntnisses des Bundesverwaltungsgerichts im Recht auf Freiheit und Sicherheit verletzt worden, weil die Feststellung nicht binnen einer Woche erging; im Übrigen keine Verletzung; der Bund hat die Prozesskosten zu ersetzen. Modell: Einlangen am 15. 10. 2019, Entscheidung (Zugang) am 23. 10. 2019 gibt `PruefungErgebnis.verspaetet`;
die Entscheidung am 22. 10. wäre rechtzeitig gewesen (`pruefeArt6`).

## Verwendete Module

* `AustrianLawLean.PersFrBVG.Verfahren`: `Ueberpruefung`, `pruefeArt6`, `art6Ende`, `PruefungErgebnis`
* `AustrianLawLean.AVG.Fristen`: `tagNr`

## Nicht nachgerechnet

* Dass die Schubhaft selbst zulässig war (`FPG.Schubhaft`, `BFAVG.Schubhaftkontrolle`), die Zuständigkeit, der Spruchpunkt A) I. (Zurückweisung der Beschwerde gegen die Verhängung der Schubhaft) und die Kosten.
* Die Hemmung durch einen Mängelbehebungsauftrag (§ 22a Abs 2 Satz 2 BFA-VG) war hier nicht einschlägig und ist nicht Teil der Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.SchubhaftWochenfrist

open AustrianLawLean.PersFrBVG.Verfahren
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Das Einlangen der Beschwerde beim Bundesverwaltungsgericht: Dienstag, 15. Oktober 2019 (18:04 Uhr; die Uhrzeit ändert die Frist nicht). -/
def einlangen : AustrianLawLean.AVG.Fristen.Tag := tagNr 2019 10 15

/-- **Frage:** Eine Schubhaftbeschwerde langt am 15. Oktober 2019 um 18:04 Uhr beim Bundesverwaltungsgericht ein, die Entscheidung geht am 23. Oktober 2019 zu. Ist das binnen einer Woche? **Antwort:** Nein: Die Woche begann am 15. Oktober zu laufen und endete am 22. Oktober; die Entscheidung am 23. Oktober kam einen Tag zu spät (VfGH E4272/2019). Am 22. Oktober wäre sie rechtzeitig gewesen. -/
theorem wochenfrist_versaeumt :
    art6Ende einlangen = tagNr 2019 10 22 ∧
    pruefeArt6 { einlangen := einlangen, stichtag := tagNr 2019 10 23, entscheidung := some (tagNr 2019 10 23) } = .verspaetet ∧
    pruefeArt6 { einlangen := einlangen, stichtag := tagNr 2019 10 22, entscheidung := some (tagNr 2019 10 22) } = .rechtzeitig := by
  decide

/-- **Frage:** Hätte die Woche erst mit der Protokollierung am 16. Oktober begonnen, wäre die Entscheidung am 23. Oktober dann rechtzeitig gewesen? **Antwort:** Ja, nach dieser Rechnung (Ende am 23. Oktober), aber der VfGH stellt auf das Einlangen ab, auch außerhalb der Amtsstunden und vor der Protokollierung; maßgeblich ist daher der 15. Oktober. Die Antwort zeigt, woran das Ergebnis hängt. -/
theorem protokollierung_nicht_massgeblich :
    pruefeArt6 { einlangen := tagNr 2019 10 16, stichtag := tagNr 2019 10 23, entscheidung := some (tagNr 2019 10 23) } = .rechtzeitig ∧
    pruefeArt6 { einlangen := einlangen, stichtag := tagNr 2019 10 23, entscheidung := some (tagNr 2019 10 23) } = .verspaetet := by
  decide

/-- **Frage:** Ist die Entscheidung am 22. Oktober noch rechtzeitig, und am 23. Oktober nicht mehr: Gilt die Grenze beidseitig, und was wäre, wenn die Anhaltung schon am 20. Oktober geendet hätte? **Antwort:** Ja, am letzten Tag (22. Oktober) rechtzeitig, am Tag danach verspätet. Hätte die Anhaltung vorher, hier am 20. Oktober, geendet, entfiele die Pflicht zur Entscheidung (Art 6 Abs 1: „es sei denn, die Anhaltung hätte vorher geendet“). -/
theorem grenze_und_ende :
    pruefeArt6 { einlangen := einlangen, stichtag := tagNr 2019 10 22, entscheidung := some (tagNr 2019 10 22) } = .rechtzeitig ∧
    pruefeArt6 { einlangen := einlangen, stichtag := tagNr 2019 10 23, entscheidung := some (tagNr 2019 10 23) } = .verspaetet ∧
    pruefeArt6 { einlangen := einlangen, stichtag := tagNr 2019 10 25, anhaltungEnde := some (tagNr 2019 10 20) } = .entfallen := by
  decide

end AustrianLawLean.Praxisfaelle.SchubhaftWochenfrist
