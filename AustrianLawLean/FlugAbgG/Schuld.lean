import AustrianLawLean.FlugAbgG.Abgabe

/-!
# Flugabgabe: Schuldner, Haftung, Entstehung, Fälligkeit und Fiskalvertreter (§§ 6 bis 8, 11 Abs 7 Flugabgabegesetz – FlugAbgG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Flugabgabegesetz (FlugAbgG, BGBl. I Nr. 111/2010, Gesetzesnummer 20007051): § 6 (`NOR40124222`), § 7 (`NOR40217603`), § 8 (`NOR40217604`), § 11 (`NOR40217607`).

Zitate:
* **§ 6 FlugAbgG:** „Abgabenschuldner ist der Luftfahrzeughalter, der den Abflug durchführt. Der Flugplatzhalter des inländischen Flughafens, von dem aus der Abflug erfolgt, haftet für die Abgabe.“
* **§ 7 Abs 1 FlugAbgG:** „Die Abgabenschuld entsteht mit Ablauf des Kalendermonats, in dem der Abflug erfolgt ist.“
* **§ 7 Abs 2 FlugAbgG:** „Der Abgabenschuldner hat die Abgabe selbst zu berechnen und spätestens am 15. Tag (Fälligkeitstag) des auf den Kalendermonat, in dem die Abgabenschuld entstanden ist (Anmeldungszeitraum),
  zweitfolgenden Kalendermonats eine Anmeldung beim Finanzamt Österreich einzureichen. Die Einreichung der Anmeldung hat elektronisch zu erfolgen.“
* **§ 7 Abs 3, 4, 5 FlugAbgG:** „Der Abgabenschuldner hat die Flugabgabe spätestens am Fälligkeitstag (Abs. 2) zu entrichten.“ „Der Abgabenschuldner hat bis zum 31. März jeden Kalenderjahres eine Abgabenerklärung für das
  vorangegangene Kalenderjahr dem Finanzamt Österreich elektronisch zu übermitteln.“ „Eine gemäß § 201 der Bundesabgabenordnung (BAO), BGBl. Nr. 194/1961, festgesetzte Abgabe hat den in Abs. 2 genannten Fälligkeitstag.“
* **§ 8 Abs 1 FlugAbgG:** „1. Ein Luftfahrzeughalter, der in einem Mitgliedstaat der Europäischen Union außerhalb Österreichs Wohnsitz, Sitz oder Betriebsstätte hat, darf einen nach Abs. 3 zugelassenen Fiskalvertreter
  beauftragen. 2. Ein Luftfahrzeughalter, der weder im Inland noch in einem Mitgliedstaat der Europäischen Union Wohnsitz, Sitz oder Betriebsstätte hat, ist verpflichtet, vor der Durchführung des ersten Abfluges von einem
  inländischen Flughafen, durch den eine Abgabenschuld entsteht, einen nach Abs. 3 zugelassenen Fiskalvertreter zu beauftragen.“
* **§ 8 Abs 2 FlugAbgG:** „Der Fiskalvertreter hat die abgabenrechtlichen Pflichten des von ihm Vertretenen zu erfüllen. Er ist befugt, die dem Vertretenen zustehenden Rechte wahrzunehmen. Er haftet für die Abgabe.
  Der Fiskalvertreter muss auch Zustellungsbevollmächtigter sein.“
* **§ 8 Abs 3 FlugAbgG:** „Als Fiskalvertreter können nur 1. Wirtschaftstreuhänder, Rechtsanwälte, Notare oder Unternehmer im Sinne des § 2 Abs. 1 des Umsatzsteuergesetzes 1994 (UStG 1994), BGBl. 663/1994, jeweils mit
  Sitz oder Wohnsitz im Inland oder 2. internationale Verbände von Flugunternehmen, die mit einer inländischen Zweigniederlassung im Firmenbuch eingetragen sind, bestellt werden, wenn sie in der Lage sind, den
  abgabenrechtlichen Pflichten nachzukommen.“
* **§ 11 Abs 7 FlugAbgG:** „Übermittelt der Flugplatzhalter die abgeglichenen Daten korrekt, vollständig und rechtzeitig, dann entfällt die Haftung des Flugplatzhalters gemäß § 6 für die Abgabe, die auf jenen Zeitraum entfällt,
  für den die Daten übermittelt worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine (siehe `FlugAbgG.Abgabe`).

## Befunde

* **Schuldner ist der Luftfahrzeughalter, nie der Passagier (`schuldner`):** Der Flugplatzhalter und der Fiskalvertreter haften (`haftet`); die Haftung des Flugplatzhalters entfällt für einen Zeitraum, für den er die
  abgeglichenen Daten korrekt, vollständig und rechtzeitig übermittelt hat (`flugplatzhalterHaftet`); die des Fiskalvertreters nie.
* **Fällig ist am 15. des zweitfolgenden Monats (`faelligMonat`):** Ein Abflug im Dezember 2026 löst Schuld mit Ablauf des 31. Dezember 2026 aus, fällig am 15. Februar 2027 (nicht am 15. Jänner); die Jahreserklärung ist bis 31. März
  des Folgejahres abzugeben (`erklaerungsfrist`). Auch die festgesetzte Abgabe ist an diesem Tag fällig.
* **Die Fiskalvertreterpflicht hängt vom Sitz ab (`fiskalvertreter`):** Mit Sitz im Inland keine, mit Sitz in einem anderen Mitgliedstaat ein Recht, mit Sitz in einem Drittland eine Pflicht. Ein EWR-Staat außerhalb der Union (Norwegen,
  Island, Liechtenstein) zählt hier nicht als Mitgliedstaat: Im Unterschied zum Paketsteuergesetz nennt das FlugAbgG nur die Union (Wortlaut, Lesart; Issue-Kandidat).
* **Wer Fiskalvertreter sein kann (`zugelassen`):** Wirtschaftstreuhänder, Rechtsanwälte, Notare oder Unternehmer mit Sitz oder Wohnsitz im Inland, oder internationale Verbände mit inländischer Zweigniederlassung im Firmenbuch,
  jeweils nur, wenn sie in der Lage sind, die Pflichten zu erfüllen.

**Annahmen:** (1) Monate als Zähler `12 * Jahr + Monat`. (2) Der „Sitz“ des Halters ist Eingabe (`Sitz`). (3) Die Fähigkeit des Fiskalvertreters, die Pflichten zu erfüllen, ist Eingabe.

## Nicht modelliert

Registrierung (§ 9), Aufzeichnungen und Meldungen der Halter (§ 10) und der Flugplatzhalter (§ 11 Abs 1 bis 6), die Verordnung (§ 12) und die Rechtsfolgen einer Verletzung von Pflichten; die Festsetzung nach § 201 BAO im Einzelnen
und Säumnis- und Verspätungszuschläge.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FlugAbgG.Schuld

open AustrianLawLean.FlugAbgG.Abgabe

/-- Die Beteiligten am Abflug. -/
inductive Beteiligter where
  | luftfahrzeughalter
  | flugplatzhalter
  | fiskalvertreter
  | passagier
  deriving DecidableEq, Repr

/-- § 6 Satz 1: Abgabenschuldner ist der Luftfahrzeughalter, der den Abflug durchführt. -/
def schuldner : Beteiligter → Bool
  | .luftfahrzeughalter => true
  | _ => false

/-- Haftung dem Grunde nach: Der Flugplatzhalter (§ 6 Satz 2) und der Fiskalvertreter (§ 8 Abs 2) haften. -/
def haftet : Beteiligter → Bool
  | .flugplatzhalter => true
  | .fiskalvertreter => true
  | _ => false

/-- Der Passagier ist weder Schuldner noch Haftender (Definitionssatz, ausgewiesen). -/
theorem passagier_zahlt_nicht : schuldner .passagier = false ∧ haftet .passagier = false := by decide

example : schuldner .luftfahrzeughalter = true ∧ schuldner .flugplatzhalter = false ∧ schuldner .fiskalvertreter = false ∧
    haftet .flugplatzhalter = true ∧ haftet .fiskalvertreter = true ∧ haftet .luftfahrzeughalter = false := by decide

/-- § 11 Abs 7: Die Haftung des Flugplatzhalters entfällt für den Zeitraum, für den er die abgeglichenen Daten korrekt, vollständig und rechtzeitig übermittelt hat; sonst haftet er (für diesen Zeitraum). -/
def flugplatzhalterHaftet (korrekt vollstaendig rechtzeitig : Bool) : Bool := !(korrekt && vollstaendig && rechtzeitig)

/-- Jede der drei Eigenschaften ist nötig: Fehlt eine, haftet der Flugplatzhalter. -/
theorem flugplatzhalter_haftung_entfaellt (k v r : Bool) : flugplatzhalterHaftet k v r = false ↔ (k = true ∧ v = true ∧ r = true) := by
  cases k <;> cases v <;> cases r <;> decide

/-! ## Entstehung und Fälligkeit (§ 7) -/

/-- Der Monatszähler: `12 * Jahr + Monat`. -/
def mz (jahr mon : Nat) : Nat := 12 * jahr + mon

/-- § 7 Abs 1: Die Schuld entsteht mit Ablauf des Kalendermonats des Abflugs (Monatszähler des Abflugmonats). -/
def entstehtMitAblaufVon (abflugMonat : Nat) : Nat := abflugMonat

/-- § 7 Abs 2: Fällig am 15. Tag des zweitfolgenden Kalendermonats nach dem Monat der Entstehung (Anmeldungszeitraum). -/
def faelligMonat (abflugMonat : Nat) : Nat := entstehtMitAblaufVon abflugMonat + 2

/-- § 7 Abs 4: Die Abgabenerklärung für das vorangegangene Kalenderjahr bis 31. März: als (Jahr, Monat, Tag) für den Abflug im Kalenderjahr `j`. -/
def erklaerungsfrist (j : Nat) : Nat × Nat × Nat := (j + 1, 3, 31)

/-- Abflug im Dezember 2026: fällig Februar 2027; Abflug im November 2026: Jänner 2027; Abflug im Jänner 2027: März 2027; Jahreserklärung für 2026 bis 31. März 2027. -/
example : faelligMonat (mz 2026 12) = mz 2027 2 ∧ faelligMonat (mz 2026 11) = mz 2027 1 ∧ faelligMonat (mz 2027 1) = mz 2027 3 ∧
    erklaerungsfrist 2026 = (2027, 3, 31) := by decide

/-- Fällig nie im Monat des Abflugs und nie im folgenden: immer erst im zweitfolgenden Monat. -/
theorem faellig_zweitfolgend (m : Nat) : m + 2 = faelligMonat m := by
  simp [faelligMonat, entstehtMitAblaufVon]

/-- Die Abgabe eines Abflugs im Dezember 2026 (fiktives Beispiel aus `FlugAbgG.Abgabe`: 88 zahlende Personen, 1 000 km): 1 056 Euro, fällig im Februar 2027. -/
example : abgabe .ab2020 .lang 1000000 linienflug personenBeispiel = some 105600 ∧ faelligMonat (mz 2026 12) = mz 2027 2 := by decide

/-! ## Fiskalvertreter (§ 8) -/

/-- Wo der Luftfahrzeughalter Wohnsitz, Sitz oder Betriebsstätte hat. -/
inductive Sitz where
  | inland
  | anderesUnionsland
  | drittland
  deriving DecidableEq, Repr

/-- Die Pflicht zum Fiskalvertreter. -/
inductive Vertreterpflicht where
  /-- Keine Möglichkeit nötig (Inland). -/
  | keine
  /-- § 8 Abs 1 Z 1: darf beauftragen. -/
  | darf
  /-- § 8 Abs 1 Z 2: ist verpflichtet. -/
  | muss
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Wer im Inland ansässig ist, braucht keinen Fiskalvertreter; aus einem anderen Mitgliedstaat der Union darf einer beauftragt werden; wer weder im Inland noch in der Union ansässig ist, muss. -/
def fiskalvertreter : Sitz → Vertreterpflicht
  | .inland => .keine
  | .anderesUnionsland => .darf
  | .drittland => .muss

example : fiskalvertreter .inland = .keine ∧ fiskalvertreter .anderesUnionsland = .darf ∧ fiskalvertreter .drittland = .muss := by decide

/-- Wer als Fiskalvertreter bestellt werden kann (§ 8 Abs 3). -/
inductive Vertreter where
  | wirtschaftstreuhaender
  | rechtsanwalt
  | notar
  | unternehmer
  /-- Internationaler Verband von Flugunternehmen mit inländischer Zweigniederlassung im Firmenbuch. -/
  | internationalerVerband
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Zugelassen sind Wirtschaftstreuhänder, Rechtsanwälte, Notare oder Unternehmer jeweils mit Sitz oder Wohnsitz im Inland (Z 1) oder internationale Verbände mit inländischer Zweigniederlassung im Firmenbuch (Z 2),
    wenn sie in der Lage sind, den abgabenrechtlichen Pflichten nachzukommen. `sitzInland` für Z 1, `zweigniederlassungImFirmenbuch` für Z 2. -/
def zugelassen (v : Vertreter) (sitzInland zweigniederlassungImFirmenbuch inDerLage : Bool) : Bool :=
  inDerLage && (match v with
    | .wirtschaftstreuhaender | .rechtsanwalt | .notar | .unternehmer => sitzInland
    | .internationalerVerband => zweigniederlassungImFirmenbuch
    | .andere => false)

/-- Jeder Ausgang: Rechtsanwalt im Inland zugelassen; im Ausland nicht; Verband nur mit Zweigniederlassung im Firmenbuch; ohne Leistungsfähigkeit nie; andere Berufe nie. -/
example : zugelassen .rechtsanwalt true false true = true ∧ zugelassen .rechtsanwalt false false true = false ∧
    zugelassen .internationalerVerband false true true = true ∧ zugelassen .internationalerVerband true false true = false ∧
    zugelassen .rechtsanwalt true false false = false ∧ zugelassen .andere true true true = false := by decide

/-- Ohne Fähigkeit, die Pflichten zu erfüllen, wird nie jemand zugelassen. -/
theorem zugelassen_braucht_faehigkeit (v : Vertreter) (a b : Bool) : zugelassen v a b false = false := by
  cases v <;> simp [zugelassen]

/-- Der Fiskalvertreter haftet für die Abgabe und kann ihrer Fälligkeit nicht entgehen: Seine Haftung entfällt nie (anders als beim Flugplatzhalter nach § 11 Abs 7 gibt es dafür keine Regel). -/
theorem fiskalvertreter_haftet_immer : haftet .fiskalvertreter = true := rfl

end AustrianLawLean.FlugAbgG.Schuld
