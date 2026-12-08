/-!
# Abgabe von Zuwendungen (Art 2 Abgabe von Zuwendungen, BGBl. Nr. 391/1975)

Fassung: RIS, geltende Fassung vom 8. Dezember 2026 (Stichtag des Pakets 7. Dezember 2026), CC BY 4.0. Bundesgesetz „Abgabe von
Zuwendungen“ (Gesetzesnummer 10004219): Art 2 (`NOR40141488`) und die Inkrafttretensbestimmung (`NOR40141489`). Das Gesetz hat im RIS nur diese
drei Einträge (§ 0 `NOR11004255`, Art 2 `NOR40141488` und `NOR40141489`); eine künftige Fassung ist nicht kundgemacht (die Liste mit
`--datum 2027-01-01` ist gleich).

Zitate:
* **Art 2 Abs 1 Abgabe von Zuwendungen:** „Zuwendungen von Berufs- und Wirtschaftsverbänden und anderen Interessenvertretungen mit freiwilliger
  Mitgliedschaft im Sinne des Art. I an politische Parteien sowie an Organisationen, die einer politischen Partei nahestehen oder die nicht
  selbst als Berufs- und Wirtschaftsverband (Interessenvertretung) anzusehen sind, unterliegen einer Abgabe in Höhe von 15 vH der zugewendeten
  Beträge.“ „Das gleiche gilt für Zuwendungen dieser Berufs- und Wirtschaftsverbände (Interessenvertretungen) an Personen oder
  Personengemeinschaften, wenn die Zuwendungen unter das Abzugsverbot des § 20 Abs. 1 Z 3 des Einkommensteuergesetzes 1972 bzw. des § 16 Z 4 des
  Körperschaftsteuergesetzes 1966 fallen.“ „Die Abgabe ist vom Zuwendenden spätestens am 10. Tage nach Ablauf des Kalendermonates, in dem die
  Zuwendung erfolgte, an sein Betriebsfinanzamt (§ 59 der Bundesabgabenordnung) abzuführen.“
* **Art 2 Abs 2:** „Die Abgabe im Sinne des Abs. 1 stellt eine ausschließliche Bundesabgabe dar.“
* **Inkrafttreten (Art II BGBl. Nr. 739/1988):** „Art. I ist auf Zuwendungen anzuwenden, die nach dem 31. Dezember 1988 erfolgen.“ Die Anmerkung des RIS
  sagt, dass die Bestimmung aus BGBl. Nr. 739/1988 stammt und zu BGBl. Nr. 391/1975 gehört; dieses „Art. I“ ist daher der Artikel der Novelle von 1988
  (aus der Anmerkung geschlossen, die Novelle selbst nicht gelesen), nicht der „Art. I“, auf den Art 2 Abs 1 verweist.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: beim VwGH und VfGH mit den Suchworten „Abgabe von Zuwendungen“ und „Zuwendungsabgabe“, jeweils ohne Treffer. Zu dieser Abgabe gibt es im
RIS keine Rechtsprechung (Stand 8. Dezember 2026); die Auslegungsfragen sind ungeklärt.

## Befunde

* **Der Satz ist 15 % der zugewendeten Beträge, der Zuwendende schuldet (`abgabe_ist_15`, `abgabe_monoton`):** Die Abgabe trifft die zuwendende
  Interessenvertretung, nicht den Empfänger; sie ist bis zum 10. Tag des Folgemonats an das Betriebsfinanzamt abzuführen (`abfuhrMonat`).
* **Verweis ins Leere:** Art 2 Abs 1 spricht von Interessenvertretungen „im Sinne des Art. I“; der RIS führt zu diesem Gesetz keinen Art I
  (nur § 0 und Art 2). Wer eine „Interessenvertretungen mit freiwilliger Mitgliedschaft“ ist, lässt sich daher nicht aus dem RIS ablesen; das
  Modell nimmt es als Eingabe (`Zuwendung.vonFreiwilligerInteressenvertretung`).
* **Verweise auf außer Kraft getretene Gesetze:** Der zweite Tatbestand verweist auf das Abzugsverbot des Einkommensteuergesetzes 1972 und
  des Körperschaftsteuergesetzes 1966. Ob dynamisch auf die geltenden Gesetze 1988 zu lesen ist, ist nicht bestimmt; das Modell nimmt das
  Abzugsverbot als Eingabe (`Zuwendung.unterAbzugsverbot`). Offene Rechtsfrage.
* **Zwei Tatbestände (`ergebnis`):** Zuwendungen an politische Parteien und ihnen nahestehende Organisationen sind erfasst; Zuwendungen an
  andere Personen nur bei Abzugsverbot. Erfasste Zuwendungen von anderen als freiwilligen Interessenvertretungen sind nicht abgabepflichtig; das
  Ergebnis sagt `nichtErfasst`, nicht null Euro.

**Annahmen:** Beträge in Cent. Die Abgabe wird nach § 204 Abs 2 BAO kaufmännisch auf Cent gerundet. Die Eigenschaft des Empfängers
(Partei, nahestehende Organisation) und der Zuwendenden ist jeweils Eingabe.

## Nicht modelliert

* Wann eine Zuwendung vorliegt (Geld, Sachzuwendung, Wert der Sachzuwendung), der Zeitpunkt der Zuwendung im Einzelnen, die Verzinsung und Säumniszuschläge, die
  Zuständigkeit (Betriebsfinanzamt nach § 59 BAO; seit der Organisationsreform das Finanzamt Österreich), und der Begriff der „nahestehenden“
  Organisation.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZuwAbgG.Abgabe

/-- § 204 Abs 1 und 2 BAO: kaufmännische Rundung eines Bruchs `z / n` auf ganze Einheiten: `(2 z + n) / (2 n)`. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Der Empfänger der Zuwendung (Art 2 Abs 1). -/
inductive Empfaenger where
  /-- Eine politische Partei oder eine Organisation, die einer politischen Partei nahesteht oder nicht selbst Interessenvertretung ist (Satz 1). -/
  | parteiNahe
  /-- Eine Person oder Personengemeinschaft (Satz 2). -/
  | person
  deriving DecidableEq, Repr

/-- Eine Zuwendung. -/
structure Zuwendung where
  /-- Zuwendender ist ein Berufs- oder Wirtschaftsverband oder eine andere Interessenvertretung mit freiwilliger Mitgliedschaft. -/
  vonFreiwilligerInteressenvertretung : Bool
  /-- Der Empfänger. -/
  empfaenger : Empfaenger
  /-- Die Zuwendung fällt unter das Abzugsverbot (nur für Satz 2 maßgeblich). -/
  unterAbzugsverbot : Bool
  /-- Der zugewendete Betrag in Cent. -/
  betrag : Nat
  deriving DecidableEq, Repr

/-- Der Ausgang für eine Zuwendung. -/
inductive Ergebnis where
  /-- Nicht von Art 2 Abs 1 erfasst: keine Abgabe (nicht: null Euro Abgabe). -/
  | nichtErfasst
  /-- Die Abgabe in Cent. -/
  | abgabe (cent : Nat)
  deriving DecidableEq, Repr

/-- Art 2 Abs 1: 15 vH der zugewendeten Beträge, auf Cent gerundet. -/
def abgabeBetrag (betrag : Nat) : Nat := rundeKaufm (betrag * 15) 100

/-- Art 2 Abs 1 Satz 1 und 2: Erfasst sind Zuwendungen freiwilliger Interessenvertretungen an Parteien und nahestehende Organisationen sowie an
    Personen, wenn sie unter das Abzugsverbot fallen. -/
def ergebnis (z : Zuwendung) : Ergebnis :=
  if z.vonFreiwilligerInteressenvertretung && (decide (z.empfaenger = .parteiNahe) || z.unterAbzugsverbot) then
    .abgabe (abgabeBetrag z.betrag)
  else .nichtErfasst

/-- Art 2 Abs 1 Satz 3: Fällig am 10. Tag nach Ablauf des Kalendermonats der Zuwendung; Jahr und Monat, in dem der 10. liegt. -/
def abfuhrMonat (jahr monat : Nat) : Nat × Nat :=
  if monat = 12 then (jahr + 1, 1) else (jahr, monat + 1)

/-! ## Beispiele (jeder Ausgang) -/

/-- 100 000 Euro (10 000 000 Cent) an eine Partei: 15 000 Euro Abgabe. Dieselbe Zuwendung einer anderen Stelle: nicht erfasst. An eine Person ohne
    Abzugsverbot: nicht erfasst; mit Abzugsverbot: 15 000 Euro. -/
example :
    ergebnis ⟨true, .parteiNahe, false, 10000000⟩ = .abgabe 1500000 ∧
    ergebnis ⟨false, .parteiNahe, false, 10000000⟩ = .nichtErfasst ∧
    ergebnis ⟨true, .person, false, 10000000⟩ = .nichtErfasst ∧
    ergebnis ⟨true, .person, true, 10000000⟩ = .abgabe 1500000 := by decide

/-- Abfuhr im Folgemonat, bei Dezember im Jänner des Folgejahres. -/
example : abfuhrMonat 2026 5 = (2026, 6) ∧ abfuhrMonat 2026 12 = (2027, 1) := by decide

/-! ## Sätze -/

/-- Befund: Die Abgabe ist 15 % des Betrags: Bei 1 000 Cent sind es 150 Cent; allgemein liegt sie höchstens einen halben Cent über 15 %. -/
theorem abgabe_ist_15 (betrag : Nat) : 100 * abgabeBetrag betrag ≤ 15 * betrag + 50 := by
  unfold abgabeBetrag rundeKaufm
  have := Nat.div_mul_le_self (2 * (betrag * 15) + 100) (2 * 100)
  omega

/-- Befund: Mit dem Betrag steigt die Abgabe (schwach). -/
theorem abgabe_monoton {a b : Nat} (h : a ≤ b) : abgabeBetrag a ≤ abgabeBetrag b := by
  unfold abgabeBetrag rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund: Ohne freiwillige Interessenvertretung als Zuwendenden ist die Zuwendung nicht erfasst. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem nur_freiwillige (z : Zuwendung) (h : z.vonFreiwilligerInteressenvertretung = false) : ergebnis z = .nichtErfasst := by
  simp [ergebnis, h]

/-- Befund: Eine Zuwendung an eine Person ohne Abzugsverbot ist nicht erfasst. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem person_ohne_abzugsverbot (z : Zuwendung) (h : z.empfaenger = .person) (h2 : z.unterAbzugsverbot = false) :
    ergebnis z = .nichtErfasst := by
  simp [ergebnis, h, h2]

end AustrianLawLean.ZuwAbgG.Abgabe
