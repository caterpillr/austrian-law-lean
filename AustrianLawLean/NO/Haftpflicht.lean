import AustrianLawLean.RAO.Haftpflicht

/-!
# Notare: Berufshaftpflichtversicherung und Mindestversicherungssumme (§ 30 NO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Notariatsordnung (NO) § 30 (`NOR40021902`, in Kraft seit 1. Jänner 2002).
Eine später kundgemachte Fassung gibt es nicht (abgefragt mit `--datum 2029-06-01`: dieselbe Dokumentnummer). Die Parallele für Rechtsanwälte steht in
`RAO.Haftpflicht`, die für Wirtschaftstreuhänder in `WTBG.Berufsberechtigung`.

Zitate:
* **§ 30 Abs 1 NO:** „Jeder Notar und jeder Notariatssubstitut ist verpflichtet, vor Aufnahme seiner Berufstätigkeit der Notariatskammer nachzuweisen, daß zur Deckung der aus dieser Tätigkeit gegen ihn entstehenden Schadenersatzansprüche eine Haftpflichtversicherung bei einem zum Geschäftsbetrieb in Österreich berechtigten Versicherer besteht. Er hat die Versicherung während der Dauer seiner Berufstätigkeit aufrechtzuerhalten und dies der Notariatskammer auf Verlangen nachzuweisen.“
* **§ 30 Abs 2 NO:** „Kommt der Notar (Notariatssubstitut) seiner Verpflichtung zur Aufrechterhaltung der Haftpflichtversicherung trotz Aufforderung durch die Notariatskammer nicht nach, so ist über ihn die Suspension vom Amt zu verhängen (§ 180).“
* **§ 30 Abs 3 NO:** „Die Mindestversicherungssumme hat 400 000 Euro für jeden Versicherungsfall zu betragen. Bei einer Notar-Partnerschaft muß die Versicherung auch Schadenersatzansprüche decken, die gegen einen Notar auf Grund seiner Gesellschafterstellung bestehen.“
* **§ 30 Abs 4 NO:** „Der Ausschluß oder eine zeitliche Begrenzung der Nachhaftung des Versicherers ist unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NO §30" --gericht Justiz --text`: 0 Treffer. Keine Rechtsprechung zu dieser Bestimmung im RIS (Justiz).

## Befunde

* Die Mindestversicherungssumme des Notars ist dieselbe wie die des Einzelanwalts, 400 000 Euro je Versicherungsfall (`gleich_wie_einzelanwalt`); anders als bei der Rechtsanwalts-GmbH (§ 21a Abs 4 RAO) gibt es für Notare keine höhere Summe und keine ausdrückliche persönliche Haftung der Gesellschafter für den fehlenden Versicherungsschutz im Wortlaut des § 30 (`kleiner_als_anwaltsgesellschaft`).
* Bei fehlender Versicherung trotz Aufforderung ist **die Suspension zu verhängen**; anders als bei Rechtsanwälten (Untersagung bis zum Nachweis, § 21a Abs 2 RAO) nennt § 30 Abs 2 keine Befristung bis zum Nachweis (`folge`). Das Modell sagt zur Dauer nichts.
* Sätze, die nur Definitionen entfalten (ausgewiesen): `genuegt_iff`, `ohne_aufforderung_keine_suspension`.

## Annahmen und Lesarten

* Beträge in Cent. „Hat zu betragen“ wird als „mindestens“ gelesen (wie in § 21a RAO).
* Die Suspension setzt die Aufforderung der Notariatskammer und das Fehlen der Aufrechterhaltung voraus; die Verhängung der Suspension selbst ist das Disziplinarverfahren des § 180 NO (nicht modelliert).

## Nicht modelliert

* Die Verfahren der Suspension (§ 180), der Deckungsumfang, die Meldepflicht der Versicherer (Abs 5), die Nachhaftung (Abs 4), die Notar-Partnerschaft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NO.Haftpflicht

/-- § 30 Abs 3 NO: Mindestversicherungssumme je Versicherungsfall in Cent (400 000 Euro). -/
def mindestsummeCent : Nat := 40000000

/-- § 30 Abs 3 NO: Die Versicherungssumme (in Cent je Versicherungsfall) genügt, wenn sie die Mindestsumme erreicht. -/
def genuegt (summeCent : Nat) : Bool := mindestsummeCent ≤ summeCent

/-- Folge eines Mangels der Versicherung nach § 30 Abs 2 NO. -/
inductive Folge where
  /-- Keine Suspension: Versicherung besteht oder es fehlt die Aufforderung der Notariatskammer. -/
  | keine
  /-- Über den Notar (Notariatssubstitut) „so ist über ihn die Suspension vom Amt zu verhängen (§ 180)“. -/
  | suspensionVomAmt
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und 2 NO: Suspension, wenn die Versicherung nicht aufrechterhalten wird und die Notariatskammer aufgefordert hat. -/
def folge (aufrechterhalten aufgefordert : Bool) : Folge :=
  if !aufrechterhalten && aufgefordert then .suspensionVomAmt else .keine

/-- (ausgewiesen: entfaltet `genuegt`) Die Summe genügt genau dann, wenn sie die Mindestsumme erreicht. -/
theorem genuegt_iff (s : Nat) : genuegt s = true ↔ 40000000 ≤ s := by
  unfold genuegt mindestsummeCent
  exact decide_eq_true_iff

/-- (ausgewiesen: entfaltet `folge`) Ohne Aufforderung der Notariatskammer gibt es keine Suspension. -/
theorem ohne_aufforderung_keine_suspension (aufrechterhalten : Bool) : folge aufrechterhalten false = .keine := by
  cases aufrechterhalten <;> decide

/-- Befund: Die Mindestsumme des Notars ist die des Einzelanwalts (§ 21a Abs 3 RAO). -/
theorem gleich_wie_einzelanwalt :
    mindestsummeCent = RAO.Haftpflicht.mindestsummeCent .einzelanwaltOderPartnerschaft := by decide

/-- Befund: Die Mindestsumme einer Rechtsanwalts-GmbH ist höher als die des Notars. -/
theorem kleiner_als_anwaltsgesellschaft :
    mindestsummeCent < RAO.Haftpflicht.mindestsummeCent .kapitalgesellschaft := by decide

example : genuegt 40000000 = true ∧ genuegt 39999999 = false := by decide

example :
    folge false true = .suspensionVomAmt ∧ folge true true = .keine ∧ folge false false = .keine := by
  decide

end AustrianLawLean.NO.Haftpflicht
