import AustrianLawLean.MRG.Mietzins

/-!
# Praxisfall 10: Mietzinsüberprüfung acht Jahre nach Vertragsabschluss, rechtzeitig wegen wirksamer Befristung

Der OGH hält den Antrag eines Mieters auf Überprüfung des Hauptmietzinses nach § 16 Abs 8 MRG für rechtzeitig, weil der Mietvertrag wirksam befristet war und der Antrag drei Tage nach Ende des Mietverhältnisses einlangte; das Modell kommt zum selben Ergebnis.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 5 Ob 150/21a, 21. 3. 2022 (Sachbeschluss im wohnrechtlichen Außerstreitverfahren, dem Revisionsrekurs wird nicht Folge gegeben)
* **ECLI:** ECLI:AT:OGH0002:2022:0050OB00150.21A.0321.000
* **RIS-Dokumentnummer:** JJT_20220321_OGH0002_0050OB00150_21A0000_000
* **Angewandte Rechtssätze:** RS0112243 (19 Entscheidungen, darunter 7 Ob 179/99w, 5 Ob 208/10i, 6 Ob 124/20h, 5 Ob 150/21a, 1 Ob 150/25b): „Voraussetzung für die Wirksamkeit der Befristung bei einem Mietvertrag ist die Einhaltung der Schriftform; dies bedeutet, dass eine die Vereinbarung des unbedingten, durch Datum oder Fristablauf von vornherein bestimmten Endtermines dokumentierende Urkunde von beiden Vertragsteilen unterfertigt sein muss oder unterfertigte Anbot- und Annahmeerklärungen derartigen Inhaltes vorliegen müssen.“ RS0126514 (5 Ob 208/10i, 5 Ob 150/21a, 5 Ob 211/22y): „Wenn keine gesetzlich durchsetzbare Befristung des Mietverhältnisses vereinbart wurde, dann beginnt die Präklusionsfrist des § 16 Abs 8 Satz 2 MRG mit dem Zeitpunkt des Mietvertragsabschlusses zu laufen.“
* **Tragende Stelle (RIS-Volltext, Randzahl 19):** „Diese Unwirksamkeit muss bei unbefristeten Mietverträgen binnen einer Frist von drei Jahren geltend gemacht werden. Bei befristeten Hauptmietverhältnissen endet diese Präklusivfrist frühestens sechs Monate nach Auflösung des Mietverhältnisses oder nach seiner Umwandlung in ein unbefristetes Mietverhältnis.“ Und (Randzahl 21): „Ist eine vereinbarte Befristung des Mietverhältnisses gesetzlich nicht durchsetzbar, dann beginnt die Präklusivfrist des § 16 Abs 8 Satz 2 MRG nach der Rechtsprechung des Obersten Gerichtshofs bereits mit dem Zeitpunkt des Mietvertragsabschlusses zu laufen“.

## Sachverhalt

Der Mieter mietete ab 1. 6. 2010 eine Wohnung in einem Zinshaus in Wien. Der schriftliche Mietvertrag mit einer Mietdauer vom 1. 6. 2010 bis 31. 5. 2013 wurde am 29. 5. 2010 unterschrieben, und zwar vom Mieter und von einem der beiden damaligen Hälfteeigentümer; die andere Hälfteeigentümerin wusste vom Vertragsabschluss und war damit einverstanden. Das Mietverhältnis wurde durch Zusatzvereinbarungen (2013 und 2018) verlängert und mit 30. 11. 2018 vorzeitig beendet. Am 3. 12. 2018 brachte der Mieter bei der Schlichtungsstelle einen Antrag auf Überprüfung des gesetzlich zulässigen Hauptmietzinses ein.

## Wertungen des Gerichts

* Die Befristung ist wirksam vereinbart: Das Schriftformgebot ist gewahrt, weil der Hälfteeigentümer die Befristungsvereinbarung auch als wirksam bevollmächtigter Vertreter der anderen Hälfteeigentümerin unterzeichnet hat; eine schriftliche Vollmacht und ein schriftlicher Hinweis auf die Vertretung sind nicht nötig (Randzahlen 26 bis 31). Im Modell: `befristet := some true`.
* **Erstmals entschiedener Punkt:** Dass es keinen schriftlichen Hinweis auf die Vertretung braucht, war nach dem Rekursgericht in der höchstgerichtlichen Rechtsprechung
  „noch nicht geklärt“ (Randzahl 15); der OGH lässt den Revisionsrekurs „zur Klarstellung der Rechtslage“ zu (Randzahl 18) und entscheidet es in Randzahl 28 bis 30
  (gestützt auf RS0017983, RS0068954, RS0104122, 1 Ob 569/94). Dieser Punkt ist also keine gefestigte Linie. Der Praxisfall prüft aber nur die Folge daraus für die Präklusion
  (Frist ab Auflösung statt ab Vertragsabschluss, Randzahl 19 und 21), nicht die Wirksamkeit der Befristung selbst; sie geht als Parameter `befristet := some true` ein.
* **Spätere Rechtsprechung:** Dass die Verlängerung nur bei durchsetzbarer Befristung gilt (Randzahl 21), hat der OGH mit 5 Ob 211/22y vom 29. 8. 2023 (RS0134476) aufgegeben: Sie gilt auch, wenn die Befristung nicht durchsetzbar ist. Auf die Wirksamkeit der Befristung käme es heute für die Frist nicht mehr an (`praeklusion_nicht_durchsetzbar`).
* Die Entscheidung stellt den Antrag als fristgerecht fest (Randzahl 9, wiedergegeben als Ansicht des Erstgerichts, dem der OGH folgt, indem er dem Revisionsrekurs nicht Folge gibt; der OGH prüft die Einwendung der Präklusion, weil die Befristung unwirksam gewesen sei, Randzahl 7 und 22 bis 31). Dass die Präklusivfrist bei durchsetzbarer Befristung erst sechs Monate nach der Auflösung endet, sagt der OGH in Randzahl 19 mit dem Gesetzeswortlaut; die zusammengerechnete Frist bei den Zusatzvereinbarungen (Randzahl 20, RS0119647) rechnet das Modell nicht.

## Ergebnis

Spruch: Dem Revisionsrekurs wird nicht Folge gegeben. Der Antrag war nicht präkludiert. Modell: Die drei Jahre ab der Vereinbarung endeten am 29. 5. 2013, die sechs Monate nach der Auflösung rechnerisch am 30. 5. 2019; der Antrag vom 3. 12. 2018 liegt davor: rechtzeitig. Übereinstimmung. Das Gegenstück (keine Befristung vereinbart) liefert die Präklusion.

## Verwendete Module

* `AustrianLawLean.MRG.Mietzins`: `geltendmachungRechtzeitig`
* `AustrianLawLean.Grundlagen.Datum`: `Datum`, `plusJahre`, `plusMonate` (zur Probe der Fristenden)

## Nicht nachgerechnet

* Die Höhe des zulässigen Hauptmietzinses, die Kategorie der Wohnung (Kategorie D, später WC im Wohnungsverband) und die Rückzahlung von 27.927,90 Euro samt Zinsen.
* Ob das Schriftformgebot gewahrt ist (Stellvertretung, § 29 Abs 1 Z 3 MRG): Das Modell nimmt die Wirksamkeit der Befristung als Parameter.
* Der Rechtssatz RS0101797 (ECLI:AT:OGH0002:1996:RS0101797; zuletzt 5 Ob 106/26p vom 22. 10. 2026) lautet: „Jede Befristungsvereinbarung ist ein zweiseitig verbindlicher Vertrag, bei dem das Formgebot der Schriftlichkeit gemäß § 886 ABGB nur durch die Unterschrift aller Parteien erfüllt werden kann.“ Das ändert am Ergebnis dieses Falls nichts (die Unterschrift des einen Hälfteeigentümers auch als Vertreter der anderen, Randzahl 15 bis 30).
* Die Wirkung der Zusatzvereinbarungen (Aneinanderreihen befristeter Verträge; für die Frist zählt das Ende der letzten Befristung) wenn eine Befristung erst während der stillschweigenden Verlängerung (§ 29 Abs 3 lit b MRG) unwirksam vereinbart wird: Nur das lässt 5 Ob 211/22y ausdrücklich offen (Randzahl 49); für die Unwirksamkeit schon der ersten Befristung ist die Frage entschieden (Randzahlen 46 und 50). Ebenso die „stille Annahme“ einer neuen Mietzinsvereinbarung (§ 864 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Praxisfall 10: OGH 5 Ob 150/21a, RS0112243, RS0134476 (§ 16 Abs 8, § 29 Abs 1 Z 3 MRG) | `fristenden_stimmen`, `praeklusion_wie_entschieden`, `praeklusion_nicht_durchsetzbar`, `praeklusion_gegenstueck`

namespace AustrianLawLean.Praxisfaelle.MietzinsPraeklusion

open AustrianLawLean.Grundlagen AustrianLawLean.MRG.Mietzins
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- Tag der Mietzinsvereinbarung (Unterschrift des Mietvertrags). -/
def vereinbarung : Datum := ⟨2010, 5, 29⟩

/-- Tag der Auflösung des Mietverhältnisses. -/
def aufloesung : Datum := ⟨2018, 11, 30⟩

/-- Tag des Antrags bei der Schlichtungsstelle. -/
def antrag : Datum := ⟨2018, 12, 3⟩

/-- Die drei Jahre ab der Vereinbarung enden am 29. 5. 2013, die sechs Monate nach der Auflösung am 30. 5. 2019; der Antrag liegt
    nach dem ersten und vor dem zweiten Tag. -/
theorem fristenden_stimmen :
    Datum.plusJahre vereinbarung 3 = ⟨2013, 5, 29⟩ ∧ Datum.plusMonate aufloesung 6 = ⟨2019, 5, 30⟩ ∧
    Datum.lt ⟨2013, 5, 29⟩ antrag = true ∧ Datum.lt antrag ⟨2019, 5, 30⟩ = true := by
  decide

/-- **Frage:** Der Mieter beantragt am 3. 12. 2018 die Überprüfung des Hauptmietzinses aus dem Mietvertrag vom 29. 5. 2010; das wirksam befristete Mietverhältnis endete am 30. 11. 2018. Ist der Antrag nach § 16 Abs 8 MRG rechtzeitig? **Antwort:** Ja, bei befristetem Mietverhältnis endet die Frist frühestens sechs Monate nach der Auflösung, also nicht vor dem 30. 5. 2019 (so entschieden: OGH 5 Ob 150/21a; das Modell kommt zum selben Ergebnis). -/
theorem praeklusion_wie_entschieden :
    geltendmachungRechtzeitig (argKalender .offen) (some true) vereinbarung (.am aufloesung) antrag false = .ja := by
  decide +kernel

/-- **Frage:** Wäre derselbe Antrag rechtzeitig, wenn die vereinbarte Befristung nicht durchsetzbar ist (etwa weil der Mietvertrag nicht von beiden Vermietern oder ihren Vertretern unterfertigt war)? **Antwort:** Ja, nach OGH 5 Ob 211/22y vom 29. 8. 2023 (RS0134476) verlängert auch eine nicht durchsetzbare Befristung die Frist bis sechs Monate nach der Auflösung. Zur Zeit der Entscheidung 5 Ob 150/21a (2022) galt noch das Gegenteil. Das Modell fragt nur, ob eine Befristung vereinbart ist, darum rechnet es wie im entschiedenen Fall; die sechs Monate enden rechnerisch am 30. 5. 2019, das war Christi Himmelfahrt, darum wäre der Antrag am Freitag, 31. 5. 2019, noch rechtzeitig (Folgerung), am 1. 6. 2019 nicht mehr. -/
theorem praeklusion_nicht_durchsetzbar :
    geltendmachungRechtzeitig (argKalender .offen) (some true) vereinbarung (.am aufloesung) antrag false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) vereinbarung (.am aufloesung) ⟨2019, 5, 31⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) vereinbarung (.am aufloesung) ⟨2019, 6, 1⟩ false = .nein := by
  decide +kernel

/-- **Frage:** Wäre derselbe Antrag rechtzeitig, wenn der Mietvertrag von Anfang an unbefristet geschlossen worden wäre? **Antwort:** Nein, dann endet die Frist drei Jahre nach der Vereinbarung, am 29. 5. 2013, und der Antrag vom 3. 12. 2018 ist präkludiert (§ 16 Abs 8 Satz 2 MRG). -/
theorem praeklusion_gegenstueck :
    geltendmachungRechtzeitig (argKalender .offen) (some false) vereinbarung (.am aufloesung) antrag false = .nein := by
  decide +kernel

end AustrianLawLean.Praxisfaelle.MietzinsPraeklusion
