import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EheG.Eheverbote

/-!
# Grade der Verwandtschaft, Ehebegriff, Gewaltverbot (§§ 41, 44, 137 ABGB)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 41 (`NOR12017731`), § 44 (`NOR40199479`, seit 1. Jänner 2019; davor § 44 (`NOR12017734`)), § 137 (`NOR40146724`).

Fassung: RIS, Eingetragene Partnerschaft-Gesetz (EPG, Gesetzesnummer `20006586`): § 43 (`NOR40233249`).

Zitate:
* **§ 41 ABGB:** „Die Grade der Verwandtschaft zwischen zwey Personen sind nach der Zahl der Zeugungen, mittelst welcher in der geraden Linie eine derselben von der andern, und in der Seitenlinie beyde von ihrem nächsten gemeinschaftlichen Stamme abhängen, zu bestimmen. In welcher Linie und in welchem Grade jemand mit dem einen Ehegatten verwandt ist, in eben der Linie und in eben dem Grade ist er mit dem andern Ehegatten verschwägert.“
* **§ 44 ABGB:** „Die Familien-Verhältnisse werden durch den Ehevertrag gegründet. In dem Ehevertrage erklären zwey Personen gesetzmäßig ihren Willen, in unzertrennlicher Gemeinschaft zu leben, Kinder zu zeugen, sie zu erziehen, und sich gegenseitigen Beystand zu leisten.“
* **§ 44 ABGB in der Fassung bis 31. Dezember 2018** (`NOR12017734`), Satz 2: „In dem Ehevertrage erklären zwey Personen verschiedenen Geschlechtes gesetzmäßig ihren Willen, in unzertrennlicher Gemeinschaft zu leben, Kinder zu zeugen, sie zu erziehen, und sich gegenseitigen Beystand zu leisten.“
* **§ 137 Abs 2 ABGB:** „Eltern haben das Wohl ihrer minderjährigen Kinder zu fördern, ihnen Fürsorge, Geborgenheit und eine sorgfältige Erziehung zu gewähren. Die Anwendung jeglicher Gewalt und die Zufügung körperlichen oder seelischen Leides sind unzulässig. Soweit tunlich und möglich sollen die Eltern die Obsorge einvernehmlich wahrnehmen.“
* **§ 43 Abs 3 EPG:** „Bundesgesetzliche Bestimmungen, die auch auf eingetragene Partner anzuwenden sind und die Schwägerschaft betreffen, gelten in den für die Schwägerschaft maßgeblichen Linien und Graden auch für die Verwandten des eingetragenen Partners.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 41 und § 137 wurde keine Judikaturabfrage durchgeführt. Zu § 44: Der VfGH hat mit Erkenntnis vom 4. 12. 2017, G 258/2017, die Beschränkung auf Personen verschiedenen Geschlechtes aufgehoben (Außerkrafttreten mit 31. 12. 2018); der Wortlaut der geltenden Fassung entspricht dem. Die Entscheidung selbst wurde nicht gelesen.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung, die sich aus den gelesenen Texten belegen ließe.

## Befunde

* **§ 41 Satz 1: In der geraden Linie zählen die Zeugungen zwischen den beiden, in der Seitenlinie die Zeugungen beider vom nächsten gemeinsamen Stamm: Geschwister zweiter, Onkel oder Tante dritter, Cousins vierter Grad (`geschwister_zweiter_grad`, `onkel_dritter_grad`, `cousins_vierter_grad`, `gerade_linie_grad`, `grad_wie_eheverbot`).**
* **§ 41 Satz 2 und § 43 Abs 3 EPG: Verschwägerte haben Linie und Grad der Verwandten des Ehegatten; bei eingetragenen Partnern gilt das für Vorschriften, die auch auf sie anzuwenden sind (`schwaegerschaft_wie_verwandtschaft`, `partner_nur_bei_anwendbarer_vorschrift`).**
* **§ 44: Seit 2019 ist der Ehebegriff nicht mehr auf Personen verschiedenen Geschlechtes beschränkt (`gleichgeschlechtlich_seit_2019`).**
* **§ 137 Abs 2 Satz 2: Gewalt und Zufügung von Leid sind unzulässig; liegt nichts davon vor, sagt der Satz nichts (`gewalt_unzulaessig`).**

**Annahmen:** (1) Die Zahl der Zeugungen ist eine Eingabe; dass es einen gemeinsamen Stamm gibt, ebenso (Annahme: derselbe nächste). Voll- und Halbgeschwister zählen gleich. (2) Ob Gewalt oder Leid vorliegt, ist eine Wertung.

## Nicht modelliert

* § 44: Gültigkeit und Hindernisse der Ehe (EheG), die übrigen Inhalte des Satzes 2 (Gemeinschaft, Kinder, Beistand).
* § 137 Abs 1 und Abs 2 Satz 1 und 3: Beistand, Achtung, Gleichheit der Rechte, Förderung des Kindeswohls, einvernehmliche Obsorge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41, 44, 137 ABGB, § 43 EPG (Verwandtschaftsgrade, Schwägerschaft, Ehebegriff, Gewaltverbot) | `cousins_vierter_grad`, `schwaegerschaft_wie_verwandtschaft`, `gleichgeschlechtlich_seit_2019`, `gewalt_unzulaessig`

namespace AustrianLawLean.ABGB.VerwandtschaftGrade

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Grade (§ 41) -/

/-- Linie und Grad einer Verwandtschaft. -/
inductive Grad where
  /-- Gerade Linie im angegebenen Grad. -/
  | gerade (grad : Nat)
  /-- Seitenlinie im angegebenen Grad. -/
  | seite (grad : Nat)
  /-- Dieselbe Person (keine Zeugung). -/
  | keiner
  deriving DecidableEq, Repr

/-- § 41 Satz 1: Grad aus den Zeugungen `a` und `b`, die jede Person vom nächsten gemeinsamen Stamm trennen. Ist eine
    selbst der Stamm (0 Zeugungen), ist es die gerade Linie.
    * @key 10001622/p41/t1/satz1 -/
def grad (a b : Nat) : Grad :=
  if a + b == 0 then .keiner else if a == 0 || b == 0 then .gerade (a + b) else .seite (a + b)

/-- **Befund:** Geschwister sind im zweiten Grad der Seitenlinie verwandt. -/
theorem geschwister_zweiter_grad : grad 1 1 = .seite 2 := by decide

/-- **Befund:** Onkel oder Tante und Neffe oder Nichte sind im dritten Grad verwandt. -/
theorem onkel_dritter_grad : grad 1 2 = .seite 3 ∧ grad 2 1 = .seite 3 := by decide

/-- **Befund:** Cousins sind im vierten Grad verwandt. -/
theorem cousins_vierter_grad : grad 2 2 = .seite 4 := by decide

/-- **Befund:** Kind erster, Enkelin zweiter, Urenkel dritter Grad der geraden Linie. -/
theorem gerade_linie_grad : grad 0 1 = .gerade 1 ∧ grad 2 0 = .gerade 2 ∧ grad 0 3 = .gerade 3 ∧ grad 0 0 = .keiner := by
  decide

/-- **Befund (Übereinstimmung):** Die Einordnung im Eheverbot (`EheG.Eheverbote.verwandtschaftNachZeugungen`) trifft dieselbe
    Linie und in der Seitenlinie denselben Grad. -/
theorem grad_wie_eheverbot (a b : Nat) (h : 0 < a + b) :
    grad a b = (match EheG.Eheverbote.verwandtschaftNachZeugungen (some (a, b)) with
      | .geradeLinie => .gerade (a + b)
      | .seitenlinie g => .seite g
      | .keine => .keiner) := by
  have h0 : ¬ (a + b = 0) := by omega
  by_cases h1 : a = 0 ∨ b = 0 <;> simp [grad, EheG.Eheverbote.verwandtschaftNachZeugungen, h1] <;> omega

/-! ## Schwägerschaft (§ 41 Satz 2, § 43 Abs 3 EPG) -/

/-- Womit die Verbindung vermittelt wird. -/
inductive Vermittlung where
  | ehe
  /-- Eingetragene Partnerschaft. -/
  | eingetragenePartnerschaft
  deriving DecidableEq, Repr

/-- § 41 Satz 2: Die Verschwägerung hat Linie und Grad der Verwandtschaft zum Ehegatten. Beim eingetragenen Partner nur
    bei Vorschriften, die auch auf eingetragene Partner anzuwenden sind (§ 43 Abs 3 EPG), sonst sagt § 43 nichts (`none`).
    * @key 10001622/p41/t1/satz2 -/
def schwaegerGrad (v : Vermittlung) (vorschriftGiltAuchFuerPartner : Bool) (a b : Nat) : Option Grad :=
  match v with
  | .ehe => some (grad a b)
  | .eingetragenePartnerschaft => if vorschriftGiltAuchFuerPartner then some (grad a b) else none

/-- **Befund:** Die Schwester der Ehefrau ist im zweiten Grad verschwägert, wie die Schwester im zweiten Grad verwandt ist. -/
theorem schwaegerschaft_wie_verwandtschaft : schwaegerGrad .ehe false 1 1 = some (.seite 2) := by decide

/-- **Befund (§ 43 Abs 3 EPG):** Beim eingetragenen Partner nur bei anwendbarer Vorschrift. -/
theorem partner_nur_bei_anwendbarer_vorschrift :
    schwaegerGrad .eingetragenePartnerschaft true 1 1 = some (.seite 2) ∧
    schwaegerGrad .eingetragenePartnerschaft false 1 1 = none := by decide

/-! ## Ehebegriff (§ 44) -/

/-- Erfasst der Ehebegriff des § 44 das Paar am Tag? Bis Ende 2018 nur Personen verschiedenen Geschlechtes.
    * @key 10001622/p44/t1/satz2
    * @nicht-modelliert 10001622/p44/t1/satz1: Gründung der Familienverhältnisse, kein Tatbestandsmerkmal. -/
def vomEhebegriffErfasst (gleichesGeschlecht : Bool) (tag : Datum) : Bool :=
  !gleichesGeschlecht || decide (2019 ≤ tag.jahr)

/-- **Befund:** Gleichgeschlechtliche Paare seit 1. Jänner 2019. -/
theorem gleichgeschlechtlich_seit_2019 :
    vomEhebegriffErfasst true ⟨2018, 12, 31⟩ = false ∧ vomEhebegriffErfasst true ⟨2019, 1, 1⟩ = true ∧
    vomEhebegriffErfasst false ⟨2018, 12, 31⟩ = true := by decide

/-! ## Gewaltverbot (§ 137 Abs 2) -/

/-- § 137 Abs 2 Satz 2: Ist die Maßnahme gegenüber dem minderjährigen Kind zulässig, soweit es um Gewalt oder Leid geht?
    Liegt nichts davon vor, sagt der Satz nichts (`offen`).
    * @key 10001622/p137/abs2/satz2
    * @nicht-modelliert 10001622/p137/abs1/satz1: Beistand und Achtung, ohne Rechtsfolge im Satz.
    * @nicht-modelliert 10001622/p137/abs1/satz2: Gleichheit der Rechte von Vater und Mutter.
    * @nicht-modelliert 10001622/p137/abs2/satz1: Förderung des Kindeswohls, Generalklausel.
    * @nicht-modelliert 10001622/p137/abs2/satz3: Einvernehmliche Obsorge, Soll-Vorschrift. -/
def zulaessig (gewaltOderLeid : Wertung) : Wertung :=
  match gewaltOderLeid with
  | .ja => .nein
  | .nein => .offen
  | .offen => .offen

/-- **Befund:** Gewalt oder zugefügtes Leid ist unzulässig. -/
theorem gewalt_unzulaessig : zulaessig .ja = .nein ∧ zulaessig .nein = .offen := by decide

/-- **Befund:** Bleibt offen, ob Gewalt vorliegt, bleibt auch die Zulässigkeit offen. -/
theorem gewalt_offen : zulaessig .offen = .offen := by decide

end AustrianLawLean.ABGB.VerwandtschaftGrade
