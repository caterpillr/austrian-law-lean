import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Umgebungslärm an Hauptverkehrsstraßen (§§ 66 lit g, 67 Abs 2, 68, 69)

Fassung: RIS, Landesrecht Kärnten, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 66 `LKT40011399`, § 67
`LKT40011400`, § 68 `LKT40011401` (ab 10. 3. 2017), § 69 `LKT40015079` (ab 5. 11. 2020); frühere Fassung des § 69 bis 4. 11. 2020:
`LKT40011402`.
Zitate (RIS, Landesrecht Kärnten):
* **§ 66 lit g:** „„Hauptverkehrsstraßen“: öffentliche Straßen im Sinne des § 3 Abs. 1 mit einem Verkehrsaufkommen von über drei Millionen Kraftfahrzeugen pro Jahr;“
* **§ 67 Abs 2 Schlusssatz:** „Die Feststellung ist längstens alle fünf Jahre zu überprüfen und bei Bedarf zu ergänzen.“
* **§ 68 Abs 1:** „Bis spätestens 31. Mai 2007 sind von der Landesregierung und den betroffenen Gemeinden strategische Lärmkarten (§ 66 lit. h) für jeweils sämtliche von ihnen gemäß § 63 Abs. 1 verwalteten Hauptverkehrsstraßen mit einem Verkehrsaufkommen von über sechs Millionen Kraftfahrzeugen pro Jahr auszuarbeiten.“
* **§ 68 Abs 2:** „Bis spätestens 31. Mai 2012 und danach alle fünf Jahre sind von der Landesregierung sowie von den betroffenen Gemeinden“
* **§ 69 Abs 5:** „In den Aktionsplänen sind geeignete Maßnahmen zur Lärmminderung vorzusehen, wenn sich aufgrund der Schwellenwerte, insbesondere unter Heranziehung der Belästigungswirkung und der Dosis-Wirkung-Relation, ergibt, dass der Umgebungslärm in bestimmten erhobenen Situationen schädliche Auswirkungen auf die menschliche Gesundheit haben kann, eine unzumutbare Belästigung darstellen kann oder die Einhaltung geltender Grenzwerte nicht gewährleistet erscheint.“
* **§ 69 Abs 6:** „Durch Abs. 1 bis 5 werden keine subjektiv-öffentlichen Rechte begründet.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 28. 12. 2026: `LStG Krnt 2017` §§ 68 und 69 je 0 Treffer; §§ 66 und 67 nicht je Paragraph abgefragt.

## Geltungsbeginn

Das K-StrG 2017 nennt Termine der Kalenderjahre 2007 bis 2013, die bei seinem Inkrafttreten (10. 3. 2017) abgelaufen waren. Die
Funktionen rechnen die Termine aus dem Text; ob frühere Fassungen dieselben Pflichten begründet hatten, ist nicht ausgewertet. Für
die Überprüfung der Aktionspläne unterscheidet das Modell die Fassungen vor und ab 5. 11. 2020; frühere Tage als der 10. 3. 2017 sagen `none`.

## Befunde

* **Ein Verkehrsaufkommen von genau drei Millionen Kraftfahrzeugen macht noch keine Hauptverkehrsstraße
  (`drei_millionen_genau_nicht`).**
* **Die Lärmkarten sind alle fünf Jahre ab 2012 fällig, die nächsten nach 2026 bis 31. Mai 2027 (`karten_nach_2026`).**
* **§ 69 Abs 6 schließt für die Aktionspläne subjektive Rechte aus.**

## Nicht modelliert

* § 65 (Ziel), § 66 lit a bis f und h bis l (Begriffe), § 67 Abs 1, 3 und 4 (Bewertungsmethoden, Ausweisung), § 68 Abs 3 bis 5, § 69
  Abs 3 und 4 Satz 1, §§ 70 und 71.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p67/abs1: Bewertungsmethoden nach Verordnung
* @nicht-modelliert 20000303/p67/abs3: Ausweisung und Übermittlung
* @nicht-modelliert 20000303/p67/abs4: Zusammenführung durch die Landesregierung
* @nicht-modelliert 20000303/p68/abs3: Zusammenarbeit mit anderen Behörden
* @nicht-modelliert 20000303/p68/abs4: Zugänglichmachung und Bericht
* @nicht-modelliert 20000303/p68/abs5: Anforderungen nach Verordnung
* @nicht-modelliert 20000303/p69/abs3: Verweis auf § 68 Abs 3 und 4
* @nicht-modelliert 20000303/p67/abs2: Feststellung der Hauptverkehrsstraßen und ihre Überprüfung längstens alle fünf Jahre ab dem jeweiligen Feststellungstag, der nicht festgelegt ist
* @nicht-modelliert 20000303/p68/abs1: abgelaufener Termin 31. Mai 2007; die Schwelle steht in `ueberSechsMillionen`
* @nicht-modelliert 20000303/p69/abs1: abgelaufener Termin 31. Mai 2008
* @nicht-modelliert 20000303/p69/abs2: abgelaufener Termin 31. Mai 2013
* @nicht-modelliert 20000303/p69/abs6: Ausschluss subjektiver Rechte, ohne Voraussetzung
-/

-- Modultabelle: §§ 66, 67, 68, 69 Kärntner Straßengesetz 2017 (Hauptverkehrsstraßen, Termine der Lärmkarten und Aktionspläne, Maßnahmen) | `drei_millionen_genau_nicht`, `karten_nach_2026`

namespace AustrianLawLean.KtnStrG.Laerm

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten K-StrG 2017. -/
def ab2017 : Datum := ⟨2017, 3, 10⟩
/-- Inkrafttreten der Fassung des § 69 `LKT40015079`. -/
def abNovember2020 : Datum := ⟨2020, 11, 5⟩

/-- **§ 66 lit g:** Hauptverkehrsstraße ist eine öffentliche Straße im Sinne des § 3 Abs 1
    (`strasseNachPar3`) mit mehr als drei Millionen Kraftfahrzeugen im Jahr. -/
def hauptverkehrsstrasse (strasseNachPar3 : Bool) (kfzProJahr : Nat) : Bool := strasseNachPar3 && decide (3_000_000 < kfzProJahr)

/-- **§ 68 Abs 1, § 69 Abs 1:** mehr als sechs Millionen (erste Stufe). -/
def ueberSechsMillionen (kfzProJahr : Nat) : Bool := decide (6_000_000 < kfzProJahr)

/-- Jahr des nächsten Fünfjahrestermins (2012, 2017, …) der in oder nach dem Jahr `jahr` liegt. -/
def naechstesKartenjahr (jahr : Nat) : Nat :=
  if jahr ≤ 2012 then 2012 else 2012 + 5 * ((jahr - 2012 + 4) / 5)

/-- **§ 68 Abs 2:** Der erste Stichtag ‚bis spätestens 31. Mai‘ am oder nach dem Tag `tag` für die Lärmkarten sämtlicher
    Hauptverkehrsstraßen. Die Verschiebung eines Termins auf einen Werktag ordnet § 68 nicht an und ist nicht gerechnet.
    @key 20000303/p68/abs2 -/
def naechsterKartentermin (stichtag : Datum) : Option Datum :=
  if Datum.lt stichtag ab2017 then none
  else
    let j := naechstesKartenjahr stichtag.jahr
    let termin : Datum := ⟨j, 5, 31⟩
    some (if Datum.le stichtag termin then termin else ⟨naechstesKartenjahr (stichtag.jahr + 1), 5, 31⟩)

/-- **§ 69 Abs 4 in der Fassung `LKT40011402`** (bis 4. 11. 2020): Ein Aktionsplan ist mindestens alle fünf Jahre nach seiner
    Erstellung zu überprüfen. Spätester Tag der ersten Überprüfung (spätere Überprüfungen sind nicht gerechnet); `none` für spätere Stände, in denen der Text auf Art 8 Abs 5 der
    Richtlinie 2002/49/EG verweist (nicht gerechnet).
    @key 20000303/p69/abs4 -/
def erstePlanUeberpruefungBis (stand erstellt : Datum) : Option Datum :=
  if Datum.lt stand ab2017 || !Datum.lt stand abNovember2020 then none
  else some (Datum.plusJahre erstellt 5)

/-- **§ 69 Abs 5:** Sind im Aktionsplan Maßnahmen zur Lärmminderung vorzusehen? Eine der drei Möglichkeiten genügt.
    @key 20000303/p69/abs5 -/
def massnahmenNoetig (gesundheitsschaedlich unzumutbar grenzwerteNichtGesichert : Wertung) : Wertung :=
  match Wertung.oder gesundheitsschaedlich (Wertung.oder unzumutbar grenzwerteNichtGesichert) with
  | .ja => .ja
  | _ => .offen

/-! ## Sätze -/

/-- Genau drei Millionen sind keine Hauptverkehrsstraße, eine mehr schon. -/
theorem drei_millionen_genau_nicht :
    hauptverkehrsstrasse true 3_000_000 = false ∧ hauptverkehrsstrasse true 3_000_001 = true := by decide

/-- Für jede Zahl über sechs Millionen ist die Straße auch Hauptverkehrsstraße. -/
theorem ueber_sechs_ist_hauptverkehrsstrasse (n : Nat) (h : ueberSechsMillionen n = true) : hauptverkehrsstrasse true n = true := by
  simp [ueberSechsMillionen, hauptverkehrsstrasse] at *; omega

example : hauptverkehrsstrasse false 7_000_000 = false := by decide
example : hauptverkehrsstrasse true 7_000_000 = true := ueber_sechs_ist_hauptverkehrsstrasse _ (by decide)

/-- Stand Ende 2026: nächster Termin der Lärmkarten ist der 31. Mai 2027. -/
theorem karten_nach_2026 : naechsterKartentermin ⟨2026, 12, 29⟩ = some ⟨2027, 5, 31⟩ := by decide

/-- Für jedes Jahr ist das Kartenjahr nicht kleiner als das gefragte Jahr (über den Tag im Jahr sagt der Satz nichts). -/
theorem kartenjahr_nicht_frueher (j : Nat) : j ≤ naechstesKartenjahr j := by
  unfold naechstesKartenjahr
  split <;> omega

example : 2028 ≤ naechstesKartenjahr 2028 := kartenjahr_nicht_frueher _

example : naechsterKartentermin ⟨2027, 5, 31⟩ = some ⟨2027, 5, 31⟩ := by decide
example : naechsterKartentermin ⟨2027, 6, 1⟩ = some ⟨2032, 5, 31⟩ := by decide
example : naechsterKartentermin ⟨2017, 3, 10⟩ = some ⟨2017, 5, 31⟩ := by decide
example : naechsterKartentermin ⟨2017, 3, 9⟩ = none := by decide
example : ueberSechsMillionen 6_000_000 = false := by decide
example : ueberSechsMillionen 6_000_001 = true := by decide
example : erstePlanUeberpruefungBis ⟨2019, 1, 1⟩ ⟨2018, 5, 31⟩ = some ⟨2023, 5, 31⟩ := by decide
example : erstePlanUeberpruefungBis ⟨2020, 11, 5⟩ ⟨2018, 5, 31⟩ = none := by decide
example : erstePlanUeberpruefungBis ⟨2017, 3, 9⟩ ⟨2016, 5, 31⟩ = none := by decide
example : massnahmenNoetig .nein .nein .nein = .offen := by decide
example : massnahmenNoetig .nein .ja .offen = .ja := by decide
example : massnahmenNoetig .nein .nein .ja = .ja := by decide
example : massnahmenNoetig .nein .offen .nein = .offen := by decide

end AustrianLawLean.KtnStrG.Laerm
