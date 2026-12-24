import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.SeeversicherungEntschaedigung

/-!
# Seeversicherung: Doppelversicherung, Herabsetzung und Mitteilung (§§ 787 bis 789 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 787 (`NOR12022324`), § 788 (`NOR12022325`), § 789 (`NOR12022326`).

Zum Vergleich und zum Ausschluss zitiert (geltende Fassung vom 24. Dezember 2026), VersVG (Gesetzesnummer `10001979`): § 186 (`NOR12037726`), § 59 (`NOR12037684`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Erster Titel. Laut RIS in Kraft seit 1. März 1939. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Versicherungsvertragsgesetz.** Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG). Seine Regeln werden nicht übernommen. Die Haftung und der Ausgleich in § 59 VersVG sind ähnlich gebaut; § 59 Abs 1 erfasst aber auch eine Übersteigung des Gesamtschadens ‚aus anderen Gründen‘, § 787 nur das Übersteigen des Versicherungswerts.

**Lesarten.** Die Herabsetzung auf den ‚Anteil‘ (§ 788 Abs 1) rechnet das Modell als Anteil am Versicherungswert im Verhältnis der Summen; der Text sagt nicht, bei welchem Schaden der Anteil zu bemessen ist. Jede Summe zählt dabei nur bis zum Versicherungswert (§ 786 Abs 3). Beim Ausgleich (§ 787 Abs 2) wird abgerundet, der Rest (weniger als die Zahl der Versicherer) bleibt offen.

Zitate:
* **§ 787 UGB:**
  * § 787 Abs 1: „Ist ein Gegenstand gegen dieselbe Gefahr bei mehreren Versicherern versichert und übersteigen die Versicherungssummen zusammen den Versicherungswert (Doppelversicherung), so sind die Versicherer in der Weise als Gesamtschuldner verpflichtet, daß dem Versicherten jeder Versicherer für den Betrag haftet, dessen Zahlung ihm nach seinem Vertrag obliegt, der Versicherte aber im ganzen nicht mehr als den Betrag des Schadens verlangen kann.“
  * § 787 Abs 2 Satz 1: „Die Versicherer sind im Verhältnisse zueinander zu Anteilen nach Maßgabe der Beträge verpflichtet, deren Zahlung ihnen dem Versicherten gegenüber vertragsmäßig obliegt.“
  * § 787 Abs 2 Satz 2: „Findet auf eine der Versicherungen ausländisches Recht Anwendung, so kann der Versicherer, für den das ausländische Recht gilt, gegen den anderen Versicherer einen Anspruch auf Ausgleichung nur geltend machen, wenn er selbst nach dem für ihn maßgebenden Rechte zur Ausgleichung verpflichtet ist.“
  * § 787 Abs 3: „Hat der Versicherte eine Doppelversicherung in der Absicht genommen, sich dadurch einen rechtswidrigen Vermögensvorteil zu verschaffen, so ist jeder in dieser Absicht geschlossene Vertrag nichtig; der Versicherer kann die ganze Prämie verlangen, sofern er nicht bei der Schließung des Vertrags von der Nichtigkeit Kenntnis hatte.“
* **§ 788 UGB:**
  * § 788 Abs 1: „Hat der Versicherungsnehmer den Vertrag, durch den die Doppelversicherung entstanden ist, ohne Kenntnis von der anderen Versicherung geschlossen, so kann er von jedem Versicherer verlangen, daß die Versicherungssumme, unter verhältnismäßiger Minderung der Prämie, auf den Betrag des Anteils herabgesetzt wird, den der Versicherer im Verhältnisse zu dem anderen Versicherer zu tragen hat.“
  * § 788 Abs 2 Satz 1: „Die Herabsetzung der Versicherungssumme und der Prämie wirkt von dem Beginne der Versicherung an.“
  * § 788 Abs 2 Satz 2: „Hatte die Gefahr für den einen Versicherer schon zu laufen begonnen, bevor der Vertrag mit dem anderen Versicherer geschlossen wurde, so wird dem ersten Versicherer gegenüber die Herabsetzung erst mit dem Zeitpunkte wirksam, in welchem sie verlangt wird.“
  * § 788 Abs 3: „Dem Versicherer steht eine angemessene Ristornogebühr zu.“
  * § 788 Abs 4: „Das Recht, die Herabsetzung zu verlangen, erlischt, wenn der Versicherungsnehmer es nicht unverzüglich geltend macht, nachdem er von der Doppelversicherung Kenntnis erlangt hat.“
* **§ 789 UGB:**
  * § 789: „Wer für ein Interesse gegen dieselbe Gefahr bei mehreren Versicherern Versicherung nimmt, hat jedem Versicherer von der anderen Versicherung unverzüglich Mitteilung zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen dieses Pakets (§§ 779 bis 814): 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz, ‚Transportversicherung‘ 33 und 120 (Justiz; im Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen), VwGH und VfGH zur Seeversicherung 0. ‚Doppelversicherung‘ (Justiz 16 Rechtssätze und 46 Entscheidungstexte, VwGH 5 und 33, VfGH 1 und 6): die Suche mit ‚See‘ fand nur den Entscheidungstext 7Ob6/05s (dort Haftpflichtversicherung); die übrigen Treffer sind nicht gelesen. Zu §§ 787 bis 789 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 787 Abs 1 setzt ‚bei mehreren Versicherern‘ voraus; bei nur einem Versicherer gilt § 786.
* § 787 Abs 3 nennt den ‚Versicherten‘; die Kenntnis des Versicherers schließt den Prämienanspruch aus, die Kenntnis eines Vertreters nennt der Absatz nicht.
* § 789 nennt keine Folge der unterlassenen Mitteilung.

## Befunde

* **Befund:** Ist dieselbe Sache bei mehreren Versicherern zu hoch versichert, haftet jeder für seinen Betrag, der Versicherte bekommt zusammen aber nie mehr als den Schaden (`gesamt_hoechstens_schaden_787`, `ausgleich_hoechstens_eigener_betrag_787`).
* **Befund:** Wer von der anderen Versicherung nichts wusste, kann die Summen herabsetzen lassen; dafür steht dem Versicherer eine angemessene Ristornogebühr (Entgelt für den teilweisen Wegfall des Vertrags) zu, deren Höhe offen ist (`herabsetzung_788`, `ristornogebuehr_788`).

## Nicht modelliert

* Die Höhe der Ristornogebühr (nur ‚angemessen‘, ohne Maß).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 787 bis 789 UGB (Seeversicherung: Doppelversicherung, Ausgleich, Herabsetzung, Mitteilung) | `doppel_beispiel`, `doppel_grenzen`, `herabsetzung_788`, `mitteilung_789`

namespace AustrianLawLean.UGB.SeeversicherungDoppel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungEntschaedigung (entschaedigung wirksameSumme)

/-! ## Haftung und Ausgleich (§ 787 Abs 1, 2) -/

/-- Summe einer Liste. -/
def summe : List Nat → Nat
  | [] => 0
  | a :: as => a + summe as

/-- § 787 Abs 1: Doppelversicherung liegt vor, wenn derselbe Gegenstand gegen dieselbe Gefahr bei mehreren Versicherern versichert ist und die Summen zusammen den Versicherungswert übersteigen. -/
def doppelversicherung (summen : List Nat) (wertCent : Nat) (dieselbeGefahr : Bool) : Bool :=
  dieselbeGefahr && decide (2 ≤ summen.length) && decide (wertCent < summe summen)

/-- Die Beträge, die jedem Versicherer nach seinem Vertrag obliegen (ohne die anderen), abgerundet. -/
def betraegeNachVertrag (summen : List Nat) (wertCent schadenCent : Nat) : List Nat :=
  summen.map fun s => (entschaedigung s wertCent schadenCent).untereCent

/-- § 787 Abs 1: Der Versicherte kann im Ganzen höchstens den Schaden verlangen. Jeder Versicherer haftet dafür bis zu seinem Betrag.

@key 10001702/p787/abs1 -/
def gesamtCent (betraege : List Nat) (schadenCent : Nat) : Nat := min (summe betraege) schadenCent

/-- § 787 Abs 1: Was der Versicherte von einem Versicherer höchstens verlangen kann. -/
def jeVersichererCent (betrag schadenCent : Nat) : Nat := min betrag schadenCent

/-- § 787 Abs 2 Satz 1: Die Anteile im Innenverhältnis nach den Beträgen, abgerundet; der Rest (weniger als die Zahl der Versicherer) bleibt offen.

@key 10001702/p787/abs2/satz1 -/
def anteile (betraege : List Nat) (schadenCent : Nat) : List Nat :=
  betraege.map fun a => gesamtCent betraege schadenCent * a / summe betraege

/-- § 787 Abs 2 Satz 2: Ein Versicherer mit ausländischem Recht kann Ausgleichung nur verlangen, wenn er nach diesem selbst zur Ausgleichung verpflichtet ist.

@key 10001702/p787/abs2/satz2 -/
def ausgleichsanspruch (anspruchstellerAuslandsrecht : Bool) (selbstVerpflichtet : Wertung) : Wertung :=
  if anspruchstellerAuslandsrecht then selbstVerpflichtet else .ja

/-! ## Absicht (§ 787 Abs 3) -/

structure AbsichtFolge where
  nichtig : Wertung
  ganzePraemie : Wertung
  deriving DecidableEq, Repr

/-- § 787 Abs 3: Jeder in der Absicht eines rechtswidrigen Vermögensvorteils geschlossene Vertrag ist nichtig; der Versicherer kann die ganze Prämie verlangen, sofern er nicht bei Abschluss von der Nichtigkeit wusste. Ohne die Absicht sagt der Absatz nichts: ‚offen‘.

@key 10001702/p787/abs3 -/
def absicht787 (inAbsichtGeschlossen versichererKannte : Wertung) : AbsichtFolge :=
  if inAbsichtGeschlossen = .ja then ⟨.ja, versichererKannte.nicht⟩ else ⟨.offen, .offen⟩

/-! ## Herabsetzung (§ 788) -/

/-- § 788 Abs 1 und 4: Das Recht hat, wer den Vertrag, durch den die Doppelversicherung entstanden ist, ohne Kenntnis von der anderen geschlossen hat; es erlischt, wenn er es nach Kenntnis nicht unverzüglich geltend macht.

@key 10001702/p788/abs1
@key 10001702/p788/abs4 -/
def herabsetzungsrecht (ohneKenntnis unverzueglichGeltendGemacht : Wertung) : Wertung :=
  Wertung.und ohneKenntnis unverzueglichGeltendGemacht

/-- § 788 Abs 1: Die herabgesetzte Summe ist der Anteil des Versicherers am Versicherungswert im Verhältnis der Summen (Lesart: Anteil beim Totalschaden); jede Summe zählt nur bis zum Wert (§ 786 Abs 3); abgerundet. -/
def herabgesetzteSumme (eigeneSumme : Nat) (summen : List Nat) (wertCent : Nat) : Nat :=
  let gedeckt := summe (summen.map fun s => wirksameSumme s wertCent)
  let eigene := wirksameSumme eigeneSumme wertCent
  if gedeckt ≤ wertCent then eigene else wertCent * eigene / gedeckt

/-- § 788 Abs 1: Die Prämie mindert sich verhältnismäßig; Rundung als Spanne. -/
def geminderePraemie (praemieCent summeAlt summeNeu : Nat) : Nat × Nat :=
  (praemieCent * summeNeu / summeAlt, (praemieCent * summeNeu + summeAlt - 1) / summeAlt)

/-- § 788 Abs 2: Die Herabsetzung wirkt vom Beginn der Versicherung an; dem ersten Versicherer gegenüber, dessen Gefahr schon lief, als der andere Vertrag geschlossen wurde, erst ab dem Verlangen. ‚none‘: offen.

@key 10001702/p788/abs2/satz1
@key 10001702/p788/abs2/satz2 -/
def wirktAb (ersterVersicherer : Bool) (gefahrLiefBeiZweitemAbschluss : Wertung) (beginn verlangen : Datum) : Option Datum :=
  if ersterVersicherer then
    match gefahrLiefBeiZweitemAbschluss with
    | .ja => some verlangen
    | .nein => some beginn
    | .offen => none
  else some beginn


/-- § 788 Abs 3: Dem Versicherer steht eine angemessene Ristornogebühr zu; ihre Höhe ist offen. Sie knüpft an die verlangte Herabsetzung an, zu der das Recht besteht (Abs 1, 4). ‚offen‘: ohne Verlangen oder ohne feststehendes Recht sagt der Absatz nichts.

@key 10001702/p788/abs3 -/
def ristornogebuehrSteht (ohneKenntnis unverzueglichGeltendGemacht : Wertung) (herabsetzungVerlangt : Bool) : Wertung :=
  if herabsetzungVerlangt && decide (herabsetzungsrecht ohneKenntnis unverzueglichGeltendGemacht = .ja) then .ja else .offen

/-! ## Mitteilung (§ 789) -/

/-- § 789: Wer für ein Interesse gegen dieselbe Gefahr bei mehreren Versicherern versichert, hat jedem unverzüglich Mitteilung zu machen. Eine Folge der Unterlassung nennt die Bestimmung nicht.

@key 10001702/p789/t1 -/
def mitteilungGeschuldet (dieselbeGefahr : Wertung) (anzahlVersicherer : Nat) : Wertung :=
  Wertung.und dieselbeGefahr (Wertung.ofBool (decide (2 ≤ anzahlVersicherer)))

/-! ## Sätze -/

/-- **Beispiel, von Hand:** Wert 100 000, Teilschaden 60 000, Summen 80 000 und 60 000: Jeder schuldet nach seinem Vertrag 48 000 bzw. 36 000, zusammen 84 000, höchstens aber 60 000; Ausgleich 34 285,71 und 25 714,28. -/
theorem doppel_beispiel :
    doppelversicherung [8000000, 6000000] 10000000 true = true ∧
      betraegeNachVertrag [8000000, 6000000] 10000000 6000000 = [4800000, 3600000] ∧
      gesamtCent [4800000, 3600000] 6000000 = 6000000 ∧
      anteile [4800000, 3600000] 6000000 = [3428571, 2571428] ∧
      jeVersichererCent 4800000 6000000 = 4800000 ∧ jeVersichererCent 7000000 6000000 = 6000000 := by decide

/-- **Befund (§ 787 Abs 1):** Ohne Übersteigen des Werts, ohne dieselbe Gefahr oder bei nur einem Versicherer keine Doppelversicherung; die Gesamtzahlung nie über dem Schaden. -/
theorem doppel_grenzen :
    doppelversicherung [5000000, 5000000] 10000000 true = false ∧
      doppelversicherung [5000000, 5000001] 10000000 true = true ∧
      doppelversicherung [8000000, 6000000] 10000000 false = false ∧
      doppelversicherung [12000000] 10000000 true = false ∧
      gesamtCent [1000, 2000] 5000 = 3000 ∧ gesamtCent [4000, 2000] 5000 = 5000 := by decide

/-- **Befund (§ 787 Abs 2 Satz 2, Abs 3):** Ausgleich mit ausländischem Recht braucht Verpflichtung; bei Absicht nichtig, ganze Prämie außer bei Kenntnis. -/
theorem ausland_und_absicht :
    ausgleichsanspruch false .nein = .ja ∧ ausgleichsanspruch true .ja = .ja ∧ ausgleichsanspruch true .nein = .nein ∧
      ausgleichsanspruch true .offen = .offen ∧
      absicht787 .ja .nein = ⟨.ja, .ja⟩ ∧ absicht787 .ja .ja = ⟨.ja, .nein⟩ ∧ absicht787 .ja .offen = ⟨.ja, .offen⟩ ∧
      absicht787 .nein .nein = ⟨.offen, .offen⟩ ∧ absicht787 .offen .nein = ⟨.offen, .offen⟩ := by decide

/-- **Befund (§ 787 Abs 1):** Zusammen kann der Versicherte nie mehr als den Schaden verlangen. -/
theorem gesamt_hoechstens_schaden_787 (betraege : List Nat) (schadenCent : Nat) :
    gesamtCent betraege schadenCent ≤ schadenCent := Nat.min_le_right _ _

/-- **Befund (§ 787 Abs 2):** Im Ausgleich trägt kein Versicherer mehr als seinen Betrag. -/
theorem ausgleich_hoechstens_eigener_betrag_787 (betraege : List Nat) (schadenCent i : Nat) (h : i < betraege.length) :
    (anteile betraege schadenCent)[i]'(by simpa [anteile] using h) ≤ betraege[i] := by
  simp only [anteile, List.getElem_map]
  apply Nat.div_le_of_le_mul
  exact Nat.mul_le_mul_right _ (Nat.min_le_left _ _)

/-- **Befund (§ 788 Abs 1, § 786 Abs 3):** Eine Summe über dem Wert zählt nur bis zum Wert: 150 000 und 50 000 auf Wert 100 000 ergeben 66 666,66 und 33 333,33. -/
theorem herabsetzung_ueberversichert_788 :
    herabgesetzteSumme 15000000 [15000000, 5000000] 10000000 = 6666666 ∧
      herabgesetzteSumme 5000000 [15000000, 5000000] 10000000 = 3333333 ∧
      herabgesetzteSumme 10000000 [10000000, 5000000] 10000000 = 6666666 ∧
      herabgesetzteSumme 10000001 [10000001, 5000000] 10000000 = 6666666 ∧
      herabgesetzteSumme 15000000 [15000000] 10000000 = 10000000 ∧
      herabgesetzteSumme 5000000 [5000000, 5000000] 10000000 = 5000000 ∧
      herabgesetzteSumme 5000000 [5000000, 5000001] 10000000 = 4999999 := by decide

/-- **Befund (§ 788 Abs 3):** Die Gebühr steht zu, wenn die Herabsetzung mit Recht verlangt wird. -/
theorem ristornogebuehr_788 :
    ristornogebuehrSteht .ja .ja true = .ja ∧ ristornogebuehrSteht .ja .ja false = .offen ∧
      ristornogebuehrSteht .nein .ja true = .offen ∧ ristornogebuehrSteht .ja .offen true = .offen := by decide

/-- **Befund (§ 788 Abs 1, 2, 4):** Summen 80 000 und 60 000 auf Wert 100 000: 57 142,85 und 42 857,14; Prämie verhältnismäßig; Ausnahme des ersten Versicherers. -/
theorem herabsetzung_788 :
    herabsetzungsrecht .ja .ja = .ja ∧ herabsetzungsrecht .ja .nein = .nein ∧ herabsetzungsrecht .nein .ja = .nein ∧
      herabgesetzteSumme 8000000 [8000000, 6000000] 10000000 = 5714285 ∧
      herabgesetzteSumme 6000000 [8000000, 6000000] 10000000 = 4285714 ∧
      herabgesetzteSumme 4000000 [4000000, 6000000] 10000000 = 4000000 ∧
      geminderePraemie 1000 3 1 = (333, 334) ∧ geminderePraemie 1000 2 1 = (500, 500) ∧
      geminderePraemie 1000 7 3 = (428, 429) ∧
      wirktAb true .ja ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = some ⟨2026, 3, 1⟩ ∧
      wirktAb true .nein ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = some ⟨2026, 1, 1⟩ ∧
      wirktAb false .ja ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = some ⟨2026, 1, 1⟩ ∧
      wirktAb true .offen ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = none := by decide

/-- **Befund (§ 789):** Die Pflicht braucht dieselbe Gefahr und mehrere Versicherer. -/
theorem mitteilung_789 :
    mitteilungGeschuldet .ja 2 = .ja ∧ mitteilungGeschuldet .ja 1 = .nein ∧ mitteilungGeschuldet .nein 3 = .nein ∧
      mitteilungGeschuldet .offen 2 = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungDoppel
