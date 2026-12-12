import AustrianLawLean.FSVG.Pflichtversicherung
import AustrianLawLean.FSVG.Beitrag

/-!
# Fall: Wahlarztpraxis neben dem Landesdienst (fiktiv)

## Sachverhalt

Anna, 38, ist Fachärztin und seit Jahren als Landesbedienstete in einem Spital angestellt; aus dem Dienstverhältnis steht ihr
die Anwartschaft auf Ruhegenuss zu. Am 12. März 2027 eröffnet sie nebenbei eine Wahlarztpraxis (freiberufliche Tätigkeit, sie ist
ordentliche Kammerangehörige der Ärztekammer und nicht als Wohnsitzärztin eingetragen). Am 15. Mai 2027 scheidet sie aus dem
Landesdienst aus und arbeitet nur noch in der Praxis; ihre monatliche Beitragsgrundlage beträgt 6 000 Euro. Ihr Kollege Ben, 41,
Architekt und Ziviltechniker, steht ebenfalls im Landesdienst mit Anspruch auf Ruhegenuss und betreibt daneben ein Büro.

## Was der Fall zeigt

* **Während des Landesdienstes (`anna_landesdienst`):** Anna ist in der Pensionsversicherung nach dem FSVG nicht pflichtversichert
  (§ 5 Z 2 FSVG), in der Unfallversicherung aber pflichtversichert (§ 2 Abs 2 FSVG).
* **Ben als Ziviltechniker (`ben_nicht_ausgenommen`):** Für Ben greift die Ausnahme des § 5 Z 2 nicht; er ist pensionsversichert
  (VwGH 4. 5. 2017, Ro 2014/08/0060).
* **Nach dem Ausscheiden (`anna_beginn`):** Die Pensionsversicherung beginnt nicht schon am 15. Mai 2027, sondern, weil der Tag
  kein Monatserster ist, am 1. Juni 2027 (§ 6 Abs 1 Z 3 FSVG).
* **Beitrag (`anna_beitrag`):** Auf 6 000 Euro zahlt Anna 1 200,00 Euro im Monat, der Bund trägt 168,00 Euro (§ 8 FSVG, Fassung ab
  1. Jänner 2027; die Maßgabe nach § 27 Abs 6 GSVG trifft sie nicht).

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FSVG § 2 (`NOR40254613`),
§ 5 (`NOR40146605`), § 6 (`NOR40146606`), § 8 (`NOR40060190`, ab 2027 `NOR40280819`).

## Nicht modelliert

* Die Krankenversicherung, die Unfallversicherung im Einzelnen (Beginn und Beitrag richten sich nach den Bestimmungen des ASVG,
  § 3 Abs 2 FSVG) und das Zusammentreffen mit der Pflichtversicherung nach dem B-KUVG.
* Der Wohlfahrtsfonds der Ärztekammer und andere Beiträge.
* Ob Annas Tätigkeit freiberuflich ist (angenommen: Wertung `ja`), und ihre Beitragsgrundlage (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Wahlarztpraxis

open AustrianLawLean.FSVG.Pflichtversicherung
open AustrianLawLean.FSVG.Beitrag

/-- Anna im Landesdienst mit Wahlarztpraxis. -/
def anna : Lage :=
  { gruppe := .arzt, kammermitglied := true, dentist := false, wohnsitzarzt := false, freiberuflich := .ja,
    abs2a := false, alter := 38, ordinationGeschlossen := false, oeffDienst := true, orden := false,
    ruhenBerufsbefugnis := false }

/-- Ben im Landesdienst mit eigenem Büro (Ziviltechniker). -/
def ben : Lage :=
  { gruppe := .ziviltechniker, kammermitglied := true, dentist := false, wohnsitzarzt := false, abs2a := false,
    alter := 41, ordinationGeschlossen := false, oeffDienst := true, orden := false, ruhenBerufsbefugnis := false }

theorem anna_landesdienst : pv anna = .nichtVersichert ∧ uv anna = .pflichtversichert := by decide

theorem ben_nicht_ausgenommen : pv ben = .pflichtversichert ∧ ausnahmePv ben = none := by decide

/-- Nach dem Ausscheiden aus dem Landesdienst am 15. Mai 2027 ist Anna in der Pensionsversicherung pflichtversichert, und die
    Pflichtversicherung beginnt am 1. Juni 2027. -/
theorem anna_beginn :
    pv { anna with oeffDienst := false } = .pflichtversichert ∧ beginnZ3 ⟨2027, 5, 15⟩ = ⟨2027, 6, 1⟩ := by decide

theorem anna_beitrag : teile2027 false false 600000 = ⟨120000, 0, 16800⟩ := by decide

end AustrianLawLean.Faelle.Wahlarztpraxis
