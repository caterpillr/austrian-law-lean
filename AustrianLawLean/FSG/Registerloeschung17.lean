import AustrianLawLean.Grundlagen.Datum

/-!
# Wie lange bleiben Daten im Führerscheinregister? (§ 17 FSG)

Fristen für die Löschung im Führerscheinregister: Führerscheindaten bis zum Tod oder 100 Jahre, Entziehung fünf Jahre (außer über 18 Monate Dauer).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 17 (`NOR40277406`) FSG, Gesetzesnummer `10012723`. Gerechnet wird nach dieser Fassung (§ 43 Abs 36: seit 1. September 2026). Alle Funktionen geben Termine nach dem heutigen Text; die Rechtslage davor beurteilen sie nicht, auch wenn das Ergebnis oder das Ereignis
früher liegt.

§ 17 Abs 2 Z 3 FSG: „Daten gemäß § 16a Abs. 1 Z 4 lit. c bis e, Z 5 lit. a bis e und Z 8 lit. d fünf Jahre nach Begehung der dem Verfahren zugrundeliegenden strafbaren Handlung oder fünf Jahre nach Zustellung des
Entziehungsbescheides oder Bescheides mit dem ein Lenkverbot ausgesprochen wurde; eine Löschung hat jedoch nicht zu erfolgen, wenn die Entziehung einer Lenkberechtigung oder der Ausspruch eines Lenkverbotes für die
Dauer von mehr als 18 Monaten erfolgt ist;“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §17“ und OGH „FSG §17“ (je 0 Treffer).

## Spannungen

**Wortlautfragen:**

* Z 3 nennt zwei Beginne mit ‚oder‘ (Tat oder Zustellung). Das Modell rechnet beide und gibt nur dann ein Datum, wenn sie übereinstimmen.

## Annahmen

* **Lesart:** Der Tag der Frist ist der gleiche Monatstag der genannten Jahre; die logische Löschung darf bis dahin erfolgen.
* Ein 29. Februar wird in einem Jahr ohne Schalttag zum 28. Februar.

## Nicht modelliert

* @nicht-modelliert 10012723/p17/abs1/satz1: Einleitung der Ziffern.
* @nicht-modelliert 10012723/p17/abs2/satz1: Einleitung der Ziffern.
* @nicht-modelliert 10012723/p17/abs2/z5: Vormerkungen werden mit der Tilgung der Strafe gelöscht; keine eigene Frist.
* @nicht-modelliert 10012723/p17/abs2/s1/satz2: der Personendatensatz folgt den Daten nach § 16a Abs 1 Z 2 bis 8.
* Daten über ein nicht mehr bestehendes Fahrzeug (Abs 2 Z 1, letzter Halbsatz): unverzüglich, ohne Frist.
* Das Recht auf Auskunft, Berichtigung und Löschung nach der DSGVO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 FSG (Löschfristen im Führerscheinregister) | `fsg_loesch_grenzen`, `fsg_loesch_entziehung`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Registerloeschung17

open AustrianLawLean.Grundlagen (Datum)

/-- § 17 Abs 1 Z 1 und Abs 2 Z 1: nach Mitteilung des Todes, spätestens 100 Jahre nach der erstmaligen Erteilung.

* @key 10012723/p17/abs1/z1
* @key 10012723/p17/abs2/z1 -/
def fuehrerscheindatenBis (erstmalig : Datum) (todMitgeteilt : Option Datum) : Datum :=
  let hundert := erstmalig.plusJahre 100
  match todMitgeteilt with
  | some t => if Datum.lt t hundert then t else hundert
  | none => hundert

/-- § 17 Abs 2 Z 2: Nachschulung und Verlängerung der Probezeit fünf Jahre nach Zustellung des Bescheides.

* @key 10012723/p17/abs2/z2 -/
def nachschulungBis (zustellung : Datum) : Datum := zustellung.plusJahre 5

/-- Ergebnis für die Daten nach Z 3. -/
inductive Loeschung where
  | bis (d : Datum)
  /-- Bei Entziehung oder Lenkverbot von mehr als 18 Monaten wird nicht gelöscht. -/
  | bleibt
  /-- Tat und Zustellung geben verschiedene Tage. -/
  | zweiLesarten (nachTat nachZustellung : Datum)
  deriving DecidableEq, Repr

/-- § 17 Abs 2 Z 3: fünf Jahre nach der Tat oder nach der Zustellung; nicht bei mehr als 18 Monaten.

* @key 10012723/p17/abs2/z3 -/
def entziehungsdaten (tat zustellung : Datum) (dauerMonate : Nat) : Loeschung :=
  if 18 < dauerMonate then .bleibt
  else if tat.plusJahre 5 = zustellung.plusJahre 5 then .bis (tat.plusJahre 5)
  else .zweiLesarten (tat.plusJahre 5) (zustellung.plusJahre 5)

/-- § 17 Abs 2 Z 4: Begleiter ein Jahr nach Ende der Tätigkeit, spätestens fünf Jahre nach Antragstellung.

* @key 10012723/p17/abs2/z4 -/
def begleiterBis (ende antrag : Datum) : Datum :=
  let a := ende.plusJahre 1
  let b := antrag.plusJahre 5
  if Datum.lt a b then a else b

/-- § 17 Abs 2 Z 6: Daten nach § 16a Abs 1 Z 11 lit e bis i zehn Jahre nach Eintragung oder letzter Änderung.

* @key 10012723/p17/abs2/z6 -/
def sonstigeBis (letzteAenderung : Datum) : Datum := letzteAenderung.plusJahre 10

/-- § 17 Abs 2 Schlussteil Satz 1: Physisch zu löschen spätestens ein Jahr nach der logischen Löschung.

* @key 10012723/p17/abs2/s1/satz1 -/
def physischBis (logisch : Datum) : Datum := logisch.plusJahre 1

/-- § 17 Abs 1 Z 2: Verfahrensdaten sonstiger Verfahren spätestens zehn Jahre nach Eintragung oder letzter Änderung; sind die Registerdaten erst später zu löschen, mit diesen.

* @key 10012723/p17/abs1/z2/satz1 -/
def verfahrensdatenBis (letzteAenderung : Datum) (registerBis : Option Datum) : Datum :=
  let z := letzteAenderung.plusJahre 10
  match registerBis with
  | some r => if Datum.lt z r then r else z
  | none => z

/-- § 17 Abs 1 Z 2 Satz 2: Physisch spätestens zum Ende des Kalenderjahres der logischen Löschung.

* @key 10012723/p17/abs1/z2/satz2 -/
def verfahrensdatenPhysischBis (logisch : Datum) : Datum := ⟨logisch.jahr, 12, 31⟩

/-- 100 Jahre oder früher der Tod; Begleiter das frühere; Verfahrensdaten das spätere; physisch ein Jahr bzw. zum Jahresende. -/
theorem fsg_loesch_grenzen :
    fuehrerscheindatenBis ⟨2000, 3, 1⟩ none = ⟨2100, 3, 1⟩ ∧ fuehrerscheindatenBis ⟨2000, 3, 1⟩ (some ⟨2050, 1, 1⟩) = ⟨2050, 1, 1⟩ ∧
    fuehrerscheindatenBis ⟨2000, 3, 1⟩ (some ⟨2110, 1, 1⟩) = ⟨2100, 3, 1⟩ ∧ nachschulungBis ⟨2026, 3, 1⟩ = ⟨2031, 3, 1⟩ ∧
    begleiterBis ⟨2027, 1, 1⟩ ⟨2026, 1, 1⟩ = ⟨2028, 1, 1⟩ ∧ begleiterBis ⟨2031, 1, 1⟩ ⟨2026, 1, 1⟩ = ⟨2031, 1, 1⟩ ∧
    sonstigeBis ⟨2026, 1, 1⟩ = ⟨2036, 1, 1⟩ ∧ physischBis ⟨2026, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧
    verfahrensdatenBis ⟨2026, 1, 1⟩ none = ⟨2036, 1, 1⟩ ∧ verfahrensdatenBis ⟨2026, 1, 1⟩ (some ⟨2100, 1, 1⟩) = ⟨2100, 1, 1⟩ ∧
    verfahrensdatenBis ⟨2026, 1, 1⟩ (some ⟨2030, 1, 1⟩) = ⟨2036, 1, 1⟩ ∧ verfahrensdatenPhysischBis ⟨2026, 3, 1⟩ = ⟨2026, 12, 31⟩ ∧
    fuehrerscheindatenBis ⟨2000, 2, 29⟩ none = ⟨2100, 2, 28⟩ ∧ nachschulungBis ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ := by
  decide +kernel

/-- Entziehung: genau 18 Monate wird gelöscht, mehr nicht; Tat und Zustellung können zwei Tage geben. -/
theorem fsg_loesch_entziehung :
    entziehungsdaten ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ 18 = .bis ⟨2031, 1, 1⟩ ∧ entziehungsdaten ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ 19 = .bleibt ∧
    entziehungsdaten ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ 6 = .zweiLesarten ⟨2031, 1, 1⟩ ⟨2031, 4, 1⟩ := by
  decide +kernel

end AustrianLawLean.FSG.Registerloeschung17
