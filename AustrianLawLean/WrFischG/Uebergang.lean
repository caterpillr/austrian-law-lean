import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Fischereigesetz: Übergang 2021, Aufsicht über den Fischereiausschuss, Anzeigen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 27. Dezember 2026, § 36 (`LWI40008668`), § 62 (`LWI40008698`), § 66
(`LWI40015045`); zu § 28a die Fassung `LWI40015035` (mit Stand 1. Jänner 2024 gelesen) und die geltende (`LWI40016219`);
Gesetzesnummer `20000446`.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 28a Abs 3, Fassung bis 13. Dezember 2024:** Außer in den Fällen des Abs 2 ist die Wiener Fischerkarte Personen auszustellen,
  die eine Wiener Fischerkarte oder eine gleichwertige Berechtigung vorweisen können, „die innerhalb der letzten drei Jahre vor
  Inkrafttreten des Landesgesetzes, LGBl. für Wien Nr. 72/2021, ausgestellt wurde.“
* **§ 36 Abs 2:** „Die Genehmigung ist zu erteilen, wenn die Satzung den Vorschriften dieses Gesetzes entspricht.“
* **§ 62 Abs 3:** „Die Landespolizeidirektion Wien hat die von ihren Organen dienstlich wahrgenommenen Übertretungen der §§ 27 Abs. 1
  zweiter Satz und Abs. 2 sowie 28 Abs. 2, der zuständigen Behörde anzuzeigen.“
* **§ 66 Abs 2:** „Drei Jahre nach dem Inkrafttreten des Landesgesetzes, LGBl. für Wien Nr. 72/2021, tritt § 28a Abs. 3 außer
  Kraft.“
* **§ 66 Abs 3:** Die Anlagen I und II in der Fassung LGBl Nr 32/2019 können „noch während eines Zeitraumes von einem Jahr nach dem
  Inkrafttreten“ ausgegeben werden.

## Geltungsbeginn

LGBl Nr 72/2021 ist am 14. Dezember 2021 in Kraft getreten (Fassungsdatum der geänderten Paragraphen im RIS; das Landesgesetzblatt
selbst ist nicht gelesen). Für frühere Tage antworten die Übergangsfunktionen mit `none`. §§ 36 und 62 stehen im RIS ab
1. Jänner 2014.

## Lesarten

* **§ 28a Abs 3, maßgeblicher Tag:** der Tag, an dem über die Ausstellung entschieden wird. Was für einen vor dem 14. Dezember 2024
  gestellten, danach erledigten Antrag gilt, regelt § 66 nicht ausdrücklich; das Modell nimmt das am Entscheidungstag geltende Recht.
* **§ 28a Abs 3, „innerhalb der letzten drei Jahre vor Inkrafttreten“:** ausgestellt vom 14. Dezember 2018 bis zum 13. Dezember
  2021. Ob der 14. Dezember 2018 selbst noch dazugehört, hängt von der Zählweise ab: offen.
* **§ 66 Abs 2:** ab dem 14. Dezember 2024 außer Kraft (die geltende Fassung des § 28a führt Abs 3 seit diesem Tag als außer
  Kraft).
* **§ 66 Abs 3, ein Jahr:** bis 13. Dezember 2022 jedenfalls, am 14. Dezember 2022 je nach Zählweise: offen.
* **§ 62 Abs 3:** Der Satz ordnet die Anzeige dienstlich wahrgenommener Übertretungen an. Zu anderen sagt er nichts: `none`.
* **§ 36 Abs 2:** Entspricht die Satzung dem Gesetz nicht, sagt der Text nicht ausdrücklich, was geschieht: offen.

## Rechtsprechung

Abfragen am 27. Dezember 2026 wie in `WrFischG.Fischereirecht`; kein Rechtssatz zu diesen Bestimmungen.

## Befunde

* **Die Übergangsregel ist ausgelaufen (`alte_karte_seit_ende_2024_ohne_wirkung`):** Wird seit dem 14. Dezember 2024 entschieden,
  hilft § 28a Abs 3 nach der Lesart zum Entscheidungstag nicht mehr. Ob jemand mit früherer Karte überhaupt eine Prüfung braucht, ist damit nicht gesagt: Abs 2 verlangt
  sie bei der erstmaligen Bewerbung; Abs 4 ist nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 20000446/p28a/abs5: Vorlage der Urkunden mit beglaubigter Übersetzung.
* @nicht-modelliert 20000446/p28a/abs6: Informationen auf der Homepage des Fischereiausschusses.
* @nicht-modelliert 20000446/p36/abs1: Regelungsgegenstände der Satzung.
* @nicht-modelliert 20000446/p36/abs2/satz1: Kundmachung der Satzung im Amtsblatt.
* @nicht-modelliert 20000446/p36/abs3/satz3-5: Teilnahmerecht, Verständigung und Befolgung der Anordnungen der Landesregierung.
* @nicht-modelliert 20000446/p62/abs1: Überwachungs- und Meldepflicht der Ausschussmitglieder und Aufseher ohne Schwelle.
* @nicht-modelliert 20000446/p62/abs2: dieselbe Pflicht der Marktpolizei zu § 46.
* @nicht-modelliert 20000446/p62/abs3/satz2: Hilfeleistung auf Ersuchen der Aufsichtsorgane.
* @nicht-modelliert 20000446/p66/abs1: Außerkrafttreten zweier Verordnungen.
* @nicht-modelliert 20000446/p28a/abs1: Ausstellung ohne Verweigerungsgründe (§ 30, in `WrFischG.Fischkarte`) und mit Eignungsnachweis.
* @nicht-modelliert 20000446/p28a/abs2: Nachweis durch die Wiener Fischereiprüfung (§ 28b, in `WrFischG.Lizenz`) und Vorlage des Zeugnisses.
* @nicht-modelliert 20000446/p28a/abs4: Gleichwertige Prüfung oder Berufsausbildung; die Gleichwertigkeit ist eine Wertung des Ausschusses.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28a Abs 3, 36, 62, 66 Wiener Fischereigesetz: alte Fischerkarten, Satzung und Aufsicht, Anzeigen der Polizei | `alte_karte_seit_ende_2024_ohne_wirkung`, `alte_karte_im_uebergang`

namespace AustrianLawLean.WrFischG.Uebergang

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten des LGBl Nr 72/2021. -/
def inkraft2021 : Datum := ⟨2021, 12, 14⟩
/-- Erster Tag, an dem § 28a Abs 3 nicht mehr gilt. -/
def ausserKraft28a3 : Datum := ⟨2024, 12, 14⟩

/-! ## Alte Fischerkarten (§ 28a Abs 3, § 66) -/

/-- § 28a Abs 3 (bis 13. Dezember 2024): Ersetzt eine Karte, die am Tag `ausgestellt` ausgestellt wurde, bei der Entscheidung am Tag
`entscheidung` den Eignungsnachweis? Verweigerungsgründe (§ 30) sind nicht geprüft. `none`: Entscheidung vor dem 14. Dezember 2021.

@key p28a/abs3
@key p66/abs2 -/
def karteErsetztNachweis (entscheidung ausgestellt : Datum) : Option Wertung :=
  if Datum.lt entscheidung inkraft2021 then none else
    some (if Datum.le ausserKraft28a3 entscheidung then nein
      else if Datum.lt ausgestellt ⟨2018, 12, 14⟩ || Datum.le inkraft2021 ausgestellt then nein
      else if ausgestellt = ⟨2018, 12, 14⟩ then offen else ja)

theorem alte_karte_im_uebergang :
    karteErsetztNachweis ⟨2022, 5, 1⟩ ⟨2019, 3, 1⟩ = some ja ∧ karteErsetztNachweis ⟨2024, 12, 13⟩ ⟨2021, 12, 13⟩ = some ja ∧
    karteErsetztNachweis ⟨2022, 5, 1⟩ ⟨2018, 12, 15⟩ = some ja ∧ karteErsetztNachweis ⟨2022, 5, 1⟩ ⟨2018, 12, 14⟩ = some offen ∧
    karteErsetztNachweis ⟨2022, 5, 1⟩ ⟨2018, 12, 13⟩ = some nein ∧ karteErsetztNachweis ⟨2022, 5, 1⟩ ⟨2021, 12, 14⟩ = some nein ∧
    karteErsetztNachweis ⟨2021, 12, 13⟩ ⟨2019, 3, 1⟩ = none := by decide +kernel

/-- Ab dem 14. Dezember 2024 hilft keine alte Karte mehr, gleich wann sie ausgestellt wurde. -/
theorem alte_karte_seit_ende_2024_ohne_wirkung (entscheidung ausgestellt : Datum)
    (h : Datum.le ausserKraft28a3 entscheidung = true) (h' : Datum.lt entscheidung inkraft2021 = false) :
    karteErsetztNachweis entscheidung ausgestellt = some nein := by
  simp [karteErsetztNachweis, h, h']

example : karteErsetztNachweis ⟨2024, 12, 14⟩ ⟨2019, 3, 1⟩ = some nein ∧
    karteErsetztNachweis ⟨2027, 4, 1⟩ ⟨2021, 1, 1⟩ = some nein := by decide +kernel

/-- § 66 Abs 3: Darf am Tag `tag` noch eine Karte nach den Mustern der alten Anlagen I und II ausgegeben werden? `none` vor dem
14. Dezember 2021.

@key p66/abs3 -/
def alteAnlagenAusgebbar (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft2021 then none else
    some (if Datum.lt tag ⟨2022, 12, 14⟩ then ja else if tag = ⟨2022, 12, 14⟩ then offen else nein)

example : alteAnlagenAusgebbar ⟨2021, 12, 14⟩ = some ja ∧ alteAnlagenAusgebbar ⟨2022, 12, 13⟩ = some ja ∧
    alteAnlagenAusgebbar ⟨2022, 12, 14⟩ = some offen ∧ alteAnlagenAusgebbar ⟨2022, 12, 15⟩ = some nein ∧
    alteAnlagenAusgebbar ⟨2021, 12, 13⟩ = none := by decide +kernel

/-! ## Satzung und Aufsicht über den Fischereiausschuss (§ 36) -/

def giltAb : Datum := ⟨2014, 1, 1⟩

/-- § 36 Abs 2 Satz 2: Muss die Landesregierung die Satzung genehmigen?

@key p36/abs2/satz2 -/
def satzungZuGenehmigen (tag : Datum) (entspricht : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (match entspricht with
    | ja => ja
    | nein => offen
    | offen => offen)

/-- § 36 Abs 3 Sätze 1 und 2: Darf die Landesregierung eine Entscheidung eines Organs aufheben („insbesondere“ bei Verletzung des
Gesetzes, einer Verordnung oder der Satzung)? Liegt keine der drei vor, sagt der Text nicht, dass sie es nicht darf.

@key p36/abs3/satz1
@key p36/abs3/satz2 -/
def aufhebbar (tag : Datum) (gesetzVerletzt verordnungVerletzt satzungVerletzt : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (match oder gesetzVerletzt (oder verordnungVerletzt satzungVerletzt) with
      | ja => ja
      | nein => offen
      | offen => offen)

example : satzungZuGenehmigen ⟨2026, 1, 1⟩ ja = some ja ∧ satzungZuGenehmigen ⟨2026, 1, 1⟩ nein = some offen ∧
    satzungZuGenehmigen ⟨2026, 1, 1⟩ offen = some offen ∧ satzungZuGenehmigen ⟨2013, 1, 1⟩ ja = none ∧
    aufhebbar ⟨2026, 1, 1⟩ ja nein nein = some ja ∧ aufhebbar ⟨2026, 1, 1⟩ nein ja nein = some ja ∧
    aufhebbar ⟨2026, 1, 1⟩ nein nein ja = some ja ∧ aufhebbar ⟨2026, 1, 1⟩ nein nein nein = some offen ∧
    aufhebbar ⟨2026, 1, 1⟩ offen nein nein = some offen := by decide +kernel

/-! ## Anzeigen der Landespolizeidirektion (§ 62 Abs 3) -/

/-- Die übertretene Vorschrift. -/
inductive Vorschrift where
  | p27abs1satz2
  | p27abs2
  | p28abs2
  | andere
  deriving DecidableEq, Repr

/-- § 62 Abs 3 Satz 1: Muss die Landespolizeidirektion eine dienstlich wahrgenommene Übertretung anzeigen? Für andere Vorschriften
ordnet der Satz nichts an (`none`), ebenso für nicht dienstlich wahrgenommene: Er sagt nicht, dass sie nicht anzuzeigen sind.

@key p62/abs3/satz1 -/
def polizeiMussAnzeigen (tag : Datum) (dienstlichWahrgenommen : Bool) : Vorschrift → Option Bool
  | .andere => none
  | _ => if Datum.lt tag giltAb then none else if dienstlichWahrgenommen then some true else none

example : polizeiMussAnzeigen ⟨2026, 1, 1⟩ true .p27abs1satz2 = some true ∧ polizeiMussAnzeigen ⟨2026, 1, 1⟩ true .p27abs2 = some true ∧
    polizeiMussAnzeigen ⟨2026, 1, 1⟩ true .p28abs2 = some true ∧ polizeiMussAnzeigen ⟨2026, 1, 1⟩ false .p28abs2 = none ∧
    polizeiMussAnzeigen ⟨2026, 1, 1⟩ true .andere = none := by decide +kernel

example : polizeiMussAnzeigen ⟨2014, 1, 1⟩ true .p28abs2 = some true ∧
    polizeiMussAnzeigen ⟨2013, 12, 31⟩ true .p28abs2 = none ∧
    polizeiMussAnzeigen ⟨2013, 12, 31⟩ false .p28abs2 = none := by decide +kernel

end AustrianLawLean.WrFischG.Uebergang
