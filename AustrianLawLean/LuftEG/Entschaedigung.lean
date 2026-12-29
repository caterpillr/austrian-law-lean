import AustrianLawLean.Grundlagen.Datum

/-!
# Luftfahrt-Entschädigungsgesetz: Höchstbetrag der Entschädigung (§ 3 LuftEG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 20002869, CC BY 4.0. Dokumentnummern:
§ 1 `NOR40043655`, § 3 `NOR40043657` (seit 21. August 2003). Das Gesetz betrifft ein einziges Ereignis: die Einstellung
des Luftverkehrs durch die Behörden der Vereinigten Staaten von Amerika vom 11. bis 14. September 2001.

Zitate (Wortlaut des RIS):
* **§ 1:** „Der Bundesminister für Finanzen wird ermächtigt, Entschädigungen an Luftfahrtunternehmen mit
  österreichischer Betriebsgenehmigung (Luftverkehrsbetreiberzeugnis) über deren Antrag für Schäden zu leisten, die auf
  Grund der durch die Behörden der Vereinigten Staaten von Amerika in der Zeit vom 11. bis 14. September 2001 verfügten
  Einstellung des Luftverkehrs entstanden sind.“
* **§ 3 Satz 1:** „Die Entschädigungsleistungen sind mit jenem Betrag begrenzt, der dem festgestellten
  Einnahmenausfall in der Zeit zwischen 11. und 14. September 2001 entspricht, wobei sowohl den geleisteten als auch den
  vermiedenen Aufwendungen Rechnung zu tragen ist.“
* **§ 3 Satz 2:** „Die Entschädigungsleistungen je Luftfahrtunternehmen dürfen nicht mehr als 4/365 der Umsatzerlöse
  gemäß § 232 Abs. 1 HGB des letzten vor dem 11. September 2001 endenden Geschäftsjahres betragen.“

## Lesarten (nicht im Wortlaut entschieden)

* **Beträge in ganzen Cent.** Der Umsatz ist eine Eingabe in Cent. Die Obergrenze ist `4/365` davon, auf ganze Cent
  nach unten gerundet. Weil eine Entschädigung ein ganzzahliger Betrag ist, ist das ohne Verlust: Eine ganze Zahl ist
  genau dann höchstens `4/365` des Umsatzes, wenn sie höchstens die abgerundete Grenze ist (Satz
  `obergrenze_genau`). Die Rundung ist damit eine Lesart ohne Wirkung auf zulässige Beträge.
* **Umsatzerlöse nach § 232 Abs 1 HGB.** Das Modell nimmt die Zahl als Eingabe. Ob die Zahl dem § 232 Abs 1 HGB entspricht,
  wird nicht geprüft.
* **Der Einnahmenausfall (§ 3 Satz 1).** Eingabe: der festgestellte Ausfall zwischen dem 11. und dem 14. September 2001,
  bei dem geleistete und vermiedene Aufwendungen berücksichtigt sind. Das Modell nimmt die Summe als gegeben an.

## Befunde

* **Zwei Grenzen gelten nebeneinander.** Die Entschädigung ist durch den festgestellten Ausfall und durch den Anteil am
  Umsatz begrenzt; der kleinere Betrag ist die Höchstgrenze (so ist `hoechstbetrag` definiert).
* **Die Umsatzgrenze ist scharf.** Der Anteil von `4/365` ist das einzige Maß in § 3 Satz 2; die Ungleichung
  `c * 365 ≤ 4 * u` ist genau die Bedingung „nicht mehr als 4/365“ für ganze Cent (`obergrenze_genau`).
* **Das Gesetz gibt keinen Anspruch, sondern eine Ermächtigung.** § 1 ermächtigt den Bundesminister für Finanzen zu
  leisten. Eine Entschädigung ist nach dem Wortlaut keine Pflicht. Das Modell prüft keinen Anspruch.

## Rechtsprechung

Suche im RIS (Rechtssätze, Stand 29. Dezember 2026): ‚Luftfahrt-Entschädigungsgesetz‘ im Gericht Justiz ohne Treffer;
die Titelsuche für Vwgh, Lvwg und Vfgh ebenfalls ohne Treffer. Es gibt darum keinen Rechtssatz in diesem Modul.

## Geltungsbeginn

* Das Gesetz ist auf die Einstellung des Luftverkehrs vom 11. bis 14. September 2001 bezogen. Für andere Ereignisse
  ist im Gesetz keine Entschädigung vorgesehen. `hoechstbetragAm` gibt dort `none` („nicht geregelt“), mit dem Tag
  der Verfügung als Eingabe (`stichtag`); ein Schaden nach dem 14. September 2001 ist davon erfasst.

## Nicht modelliert

* **§ 2** (Schadensberechnung: Vergleich des Verkehrsaufkommens mit der Vorwoche und dem Trend des Jahres 2000): eine
  Berechnungsvorschrift, deren Eingaben (Verkehrsaufkommen, Trend) im Modell nicht vorkommen.
* **§ 2 Satz 1** (Entschädigung nur auf Grund vorgelegter Schadensberechnungen): Verfahrensvoraussetzung.
* **Wer und wie (§ 1):** Luftfahrtunternehmen mit österreichischer Betriebsgenehmigung, auf Antrag. Beides prüft
  `hoechstbetragAm` nicht; die Funktion gibt nur die Grenze für ein solches Unternehmen.
* **§ 4** (Vollziehung): Zuständigkeit des Bundesministers für Finanzen, ohne Rechtsfolge für die Höhe.

-/

-- Modultabelle: §§ 1, 3 LuftEG, Höchstbetrag der Entschädigung | `obergrenze_genau`, `umsatz_zehn_euro`

set_option autoImplicit false

namespace AustrianLawLean.LuftEG.Entschaedigung

open AustrianLawLean.Grundlagen (Datum)

/-- Die Obergrenze nach § 3 Satz 2 in Cent: `4/365` des Umsatzes, abgerundet (Lesart, siehe Dateikopf). -/
def obergrenzeCent (umsatz : Nat) : Nat := umsatz * 4 / 365

/-- Die Höchstgrenze nach § 3: der kleinere von festgestelltem Ausfall und Obergrenze. -/
def hoechstbetrag (ausfall umsatz : Nat) : Nat := min ausfall (obergrenzeCent umsatz)

/-- Eine ganzzahlige Entschädigung `c` ist genau dann „nicht mehr als 4/365 der Umsatzerlöse“, wenn `c * 365 ≤ 4 * u`. -/
theorem obergrenze_genau (c u : Nat) : c ≤ obergrenzeCent u ↔ c * 365 ≤ 4 * u := by
  unfold obergrenzeCent
  rw [Nat.le_div_iff_mul_le (by decide), Nat.mul_comm u 4]

/-- Die Höchstgrenze nur, wenn die Einstellung des Luftverkehrs am 11. bis 14. September 2001 verfügt wurde (§ 1). Der
    `stichtag` ist der Tag der Verfügung; ein Schaden kann später entstehen und ist dann erfasst. Davor und danach
    `none` (nicht geregelt). -/
def hoechstbetragAm (stichtag : Datum) (ausfall umsatz : Nat) : Option Nat :=
  if stichtag.lt ⟨2001, 9, 11⟩ then none
  else if (⟨2001, 9, 14⟩ : Datum).lt stichtag then none
  else some (hoechstbetrag ausfall umsatz)

/-- Der Zeitraum nach § 1: am 10. September 2001 und am 15. September 2001 gibt es keine Höchstgrenze nach diesem
    Gesetz; am 11. und 14. September 2001 gilt sie. -/
theorem hoechstbetrag_zeitraum :
    hoechstbetragAm ⟨2001, 9, 10⟩ 100000000 36500000000 = none ∧
    hoechstbetragAm ⟨2001, 9, 11⟩ 100000000 36500000000 = some 100000000 ∧
    hoechstbetragAm ⟨2001, 9, 14⟩ 100000000 36500000000 = some 100000000 ∧
    hoechstbetragAm ⟨2001, 9, 15⟩ 100000000 36500000000 = none := by
  decide

/-- Die Höchstgrenze überschreitet nie den festgestellten Ausfall (ausgewiesen: folgt aus der Definition). -/
theorem hoechstbetrag_hoechstens_ausfall (a u : Nat) : hoechstbetrag a u ≤ a :=
  Nat.min_le_left a _

/-- Die Höchstgrenze überschreitet nie die Umsatzgrenze (ausgewiesen: folgt aus der Definition). -/
theorem hoechstbetrag_hoechstens_obergrenze (a u : Nat) : hoechstbetrag a u ≤ obergrenzeCent u :=
  Nat.min_le_right a _

/-- Umsatz 365 000 000 Euro (36 500 000 000 Cent): die Obergrenze sind 4 000 000 Euro. -/
example : obergrenzeCent 36500000000 = 400000000 := by decide

/-- Bei einem Umsatz von 10 Euro (1 000 Cent) ist die Obergrenze 10 Cent (`4000 / 365` abgerundet); 10 Cent sind
    zulässig, 11 Cent nicht. -/
theorem umsatz_zehn_euro :
    obergrenzeCent 1000 = 10 ∧ 10 ≤ obergrenzeCent 1000 ∧ ¬ (11 ≤ obergrenzeCent 1000) := by
  decide

/-- Ein Ausfall von 1 000 000 Euro bei dem großen Umsatz bleibt unter der Obergrenze; die Höchstgrenze ist dann der
    Ausfall. -/
example : hoechstbetrag 100000000 36500000000 = 100000000 := by decide

end AustrianLawLean.LuftEG.Entschaedigung
