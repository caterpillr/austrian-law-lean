import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ÖPNRV-G 1999: Bundesmittel für Verkehrsdienste und Jahresbericht der Länder (§§ 26, 30b)

Fassung: RIS, Öffentlicher Personennah- und Regionalverkehrsgesetz 1999 (Gesetzesnummer 20000097), geltende
Fassung am 30. Dezember 2026: § 26 `NOR40170110`, § 30b `NOR40170118`, beide seit 28. Mai 2015. CC BY 4.0.

Zitate:
* **§ 26 Abs 2:** „Die Finanzmittel gemäß Abs. 1 Z 1, 3 und 4 stehen insoweit zur Verfügung, als diese nicht für Verkehre
  gemäß § 24 gebunden sind.“
* **§ 26 Abs 3:** „maximal 50% der den Bundesländern für den öffentlichen Personennah- und Regionalverkehr im Jahr 1999
  zugekommenen Finanzzuweisungen gemäß § 20 Abs. 4 des Finanzausgleichsgesetzes 1997 seitens des Bundes für
  zusätzliche Verkehrsdienste unter der Voraussetzung beigestellt, dass ein jeweils gleich hoher Betrag durch das
  betreffende Bundesland bzw. durch die betroffene Gemeinde aus nicht durch den Bund zugewiesenen Mitteln zur Verfügung
  gestellt wird und die Finanzzuweisungen aus dem Finanzausgleich zur Gänze zweckentsprechend aufgewendet werden.“
  Zweiter Satz: „Seitens des Bundes steht ab Inkrafttreten dieses Bundesgesetzes bundesweit ein jährlicher zusätzlicher
  Betrag jedenfalls in Höhe von insgesamt 5 813 826 Euro zur Verfügung.“
* **§ 26 Abs 4:** „Maximal 10% der Mittel im Sinne des Abs. 3 können im jeweiligen Bundesland für Verkehrsdienste von
  Unternehmen vorgesehen werden, die ausschließlich Personennahverkehre betreiben.“
* **§ 30b Abs 2:** „bis 30. Juni des Folgejahres zu übermitteln.“

Lesarten:
* **Obergrenze je Land:** „jeweils gleich hoher Betrag“ und „maximal 50%“ lesen wir so, dass der Bund je Land höchstens den
  kleineren der beiden Beträge beistellt: die Hälfte der Zuweisungen 1999 und den gleich hohen Eigenbetrag von Land und
  Gemeinde. Ein Anspruch folgt daraus nicht („nach Maßgabe der budgetären Möglichkeiten“).
* **Mindestbetrag (Satz 2):** Ob auch die „jedenfalls“ verfügbaren 5 813 826 Euro nur gegen Eigenmittel fließen, ist
  offen; das Modell verbindet Satz 2 mit keiner Bedingung und verteilt ihn nicht.
* **Ungerade Cent:** „maximal“ ist eine Obergrenze: der höchste Centbetrag, der die Hälfte bzw. das Zehntel nicht übersteigt,
  ist die abgerundete Hälfte bzw. das abgerundete Zehntel.
* **Bericht:** Der Wortlaut des Abs 1 („spätestens ab dem Jahr 2016“) lässt offen, ob der erste Bericht 2016 erstattet
  wird (über 2015) oder das Jahr 2016 behandelt. Für die Jahre 2016 und später gilt die Frist des Abs 2; für 2015 ist sie
  offen.

## Geltungsbeginn

§ 26 Abs 3 gilt in der heutigen Fassung seit 28. Mai 2015 (`NOR40170110`); § 26 Abs 3 in der Fassung BGBl. I Nr. 32/2002
trat mit 1. Jänner 2002 in Kraft (§ 38 Abs 2). Diese frühere Fassung (`NOR40026651`, bis 27. Mai 2015) begrenzte den
Anteil des Abs 4 für andere Unternehmen (die nicht der Verordnung (EWG) Nr. 1191/69 unterliegen) und verlangte in Abs 3
die Verwendung der Zuweisungen nach § 20 Abs 4 FAG; sie ist nicht modelliert. Für Stichtage vor dem 28. Mai 2015 gibt
das Modell `none`.

## Rechtsprechung

Wortabfrage „ÖPNRV-G“ (RIS-Abfrage am 30. Dezember 2026): OGH/Justiz 9 Treffer, VfGH 6, VwGH 43 Rechtssätze (die zehn
neuesten Entscheidungen angesehen); in keinem gesichteten Text ist § 26 oder § 30b genannt. Die Abfrage nach der Norm
„ÖPNRV-G 1999 § 26“ beim OGH ergab keine Treffer. Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `bundesbeitrag_eigenmittel`: Ohne Eigenmittel von Land und Gemeinde gibt es keinen Cent nach § 26 Abs 3 Satz 1.
* `bundesbeitrag_hoechstens_haelfte`: Auch bei beliebig hohen Eigenmitteln bleibt es bei höchstens der Hälfte der
  Zuweisungen 1999.
* `nahverkehr_hoechstens_zehntel`: Unternehmen, die nur Nahverkehr betreiben, können höchstens ein Zehntel bekommen.

## Nicht modelliert

* § 26 Abs 1: Aufzählung der Bundesmittel (Katalog der Quellen), Abs 3 Satz 2: Aufteilung des Betrags von
  5 813 826 Euro auf die Länder (nicht geregelt).
* § 19 (Übergang von der Alteinnahmengarantie, Fünfjahresfrist ab 1. Jänner 2000): abgelaufener Übergang.
* § 30a (Transparenzstelle bis 31. Dezember 2015), § 30c (Betrauung), § 31 (Qualitätskriterien).
* §§ 27 und 28 (Bekanntgabe der Mittel).

@nicht-modelliert 20000097/p26/abs1: Aufzählung der Bundesmittel (Katalog)
@nicht-modelliert 20000097/p26/abs2: Bindung an Verkehre nach § 24: die Bindung selbst ist nicht modelliert
@nicht-modelliert 20000097/p30b/abs1: Berichtspflicht; der Termin steht in Abs 2, das Anfangsjahr ist offen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Abs 3 und 4, § 30b Abs 2 ÖPNRV-G: Obergrenzen der Bundesmittel, Berichtstermin | `bundesbeitrag_eigenmittel`, `bundesbeitrag_hoechstens_haelfte`

namespace AustrianLawLean.OePNRV.Bundesmittel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die heutige Fassung der §§ 26 und 30b gilt laut RIS seit 28. Mai 2015 (`NOR40170110`, `NOR40170118`). -/
def fassungModelliert (stichtag : Datum) : Bool := Datum.le ⟨2015, 5, 28⟩ stichtag

/-- § 26 Abs 3 Satz 2: bundesweiter Mindestbetrag je Jahr, in Cent.
@key 20000097/p26/abs3/satz2 -/
def mindestbetragBundCent : Nat := 581382600

/-- § 26 Abs 3 Satz 1: höchstmöglicher Beitrag des Bundes für ein Land, in Cent: höchstens die Hälfte der Zuweisungen
1999 und höchstens der gleich hohe Eigenbetrag aus nicht vom Bund zugewiesenen Mitteln. Die Finanzzuweisungen müssen zur
Gänze zweckentsprechend verwendet werden; sonst ist es 0, bei offener Wertung `none`.
@key 20000097/p26/abs3/satz1 -/
def bundesbeitragHoechstensCent (stichtag : Datum) (zuweisungen1999Cent eigenmittelCent : Nat)
    (zweckentsprechend : Wertung) : Option Nat :=
  if fassungModelliert stichtag then
    if eigenmittelCent = 0 then some 0
    else match zweckentsprechend with
    | .nein => some 0
    | .offen => none
    | .ja => some (min (zuweisungen1999Cent / 2) eigenmittelCent)
  else
    none

/-- § 26 Abs 4: höchstens ein Zehntel der Mittel des Abs 3 im jeweiligen Land für Unternehmen, die ausschließlich
Personennahverkehre betreiben.
@key 20000097/p26/abs4 -/
def nahverkehrHoechstensCent (stichtag : Datum) (mittelAbs3Cent : Nat) : Option Nat :=
  if fassungModelliert stichtag then some (mittelAbs3Cent / 10) else none

/-- § 30b Abs 2: letzter Tag der Übermittlung des Berichts über ein Jahr: der 30. Juni des Folgejahres. `none` für Jahre
vor 2016.
@key 20000097/p30b/abs2 -/
def berichtstermin (jahr : Nat) : Option Datum :=
  if 2016 ≤ jahr then some ⟨jahr + 1, 6, 30⟩ else none

/-! ## Sätze und Beispiele -/

private def t : Datum := ⟨2026, 12, 30⟩

/-- Zuweisungen 1999 von 10 000 Euro, Eigenmittel 3 000 Euro: höchstens 3 000 Euro. -/
theorem beispiel_eigenmittel_kleiner :
    bundesbeitragHoechstensCent t 1000000 300000 .ja = some 300000 := by decide

/-- Eigenmittel 8 000 Euro: höchstens die Hälfte, 5 000 Euro. -/
theorem beispiel_haelfte : bundesbeitragHoechstensCent t 1000000 800000 .ja = some 500000 := by decide

/-- Ohne Eigenmittel gibt es nichts. -/
theorem bundesbeitrag_eigenmittel (z : Nat) (w : Wertung) :
    bundesbeitragHoechstensCent t z 0 w = some 0 := by
  simp [bundesbeitragHoechstensCent, show fassungModelliert t = true by decide]

example : bundesbeitragHoechstensCent t 1000000 0 .ja = some 0 := bundesbeitrag_eigenmittel _ _

/-- Auch bei beliebig hohen Eigenmitteln nie mehr als die Hälfte. -/
theorem bundesbeitrag_hoechstens_haelfte (s : Datum) (z e x : Nat) (w : Wertung)
    (h : bundesbeitragHoechstensCent s z e w = some x) : 2 * x ≤ z ∧ x ≤ e := by
  unfold bundesbeitragHoechstensCent at h
  split at h
  · split at h
    · simp at h; omega
    · cases w with
      | nein => simp at h; omega
      | offen => simp at h
      | ja =>
        simp at h
        have h1 := Nat.min_le_left (z / 2) e
        have h2 := Nat.min_le_right (z / 2) e
        omega
  · simp at h

example : 2 * 500000 ≤ 1000000 ∧ 500000 ≤ 800000 :=
  bundesbeitrag_hoechstens_haelfte t 1000000 800000 500000 .ja beispiel_haelfte

/-- Ungerader Centbetrag: die Obergrenze wird abgerundet (500,50 Cent gibt es nicht); Eigenmittel unter der Hälfte entscheiden
allein. -/
theorem obergrenze_abgerundet :
    bundesbeitragHoechstensCent t 1001 1001 .ja = some 500 ∧ bundesbeitragHoechstensCent t 1001 300 .ja = some 300 ∧
    nahverkehrHoechstensCent t 1009 = some 100 := by decide

/-- Sind die Zuweisungen nicht zweckentsprechend verwendet, gibt es nichts. -/
theorem nicht_zweckentsprechend : bundesbeitragHoechstensCent t 1000000 800000 .nein = some 0 := by decide

/-- Vor dem 28. Mai 2015 nicht modelliert. -/
theorem vor_2015 : bundesbeitragHoechstensCent ⟨2015, 5, 27⟩ 1000000 800000 .ja = none := by decide

/-- Nahverkehrsunternehmen: höchstens ein Zehntel. -/
theorem nahverkehrsanteil_zehntel : nahverkehrHoechstensCent t 1000000 = some 100000 := by decide

/-- Kein Anteil über einem Zehntel. -/
theorem nahverkehr_hoechstens_zehntel (s : Datum) (m x : Nat) (h : nahverkehrHoechstensCent s m = some x) :
    10 * x ≤ m := by
  unfold nahverkehrHoechstensCent at h
  split at h
  · simp only [Option.some.injEq] at h
    omega
  · simp at h

example : 10 * 100000 ≤ 1000000 := nahverkehr_hoechstens_zehntel t 1000000 100000 nahverkehrsanteil_zehntel

/-- Der Bericht über 2026 ist bis 30. Juni 2027 zu übermitteln; über 2015 ist es offen (`none`). -/
theorem bericht_2026 : berichtstermin 2026 = some ⟨2027, 6, 30⟩ ∧ berichtstermin 2015 = none := by decide

/-- Der Mindestbetrag sind 5 813 826 Euro. -/
theorem mindestbetrag_euro : mindestbetragBundCent = 5813826 * 100 := by decide

/-- Grenztag der Fassung und erstes Berichtsjahr. -/
example : bundesbeitragHoechstensCent ⟨2015, 5, 28⟩ 1000000 300000 .ja = some 300000 ∧
    bundesbeitragHoechstensCent ⟨2015, 5, 27⟩ 1000000 300000 .ja = none ∧
    berichtstermin 2016 = some ⟨2017, 6, 30⟩ ∧ berichtstermin 2015 = none := by decide +kernel

end AustrianLawLean.OePNRV.Bundesmittel
