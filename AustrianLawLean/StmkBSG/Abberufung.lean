import AustrianLawLean.StmkBSG.Kommission

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Abberufung von Sicherheitsvertrauenspersonen (§ 9 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000224, in Kraft am 31. Dezember 2026 (Abruf am 30. Dezember 2026).
Dokumentnummern: § 9 `LST40003594` (seit 30. Jänner 2010), Vorfassung `LST40003593` (1. Mai 2000 bis 29. Jänner 2010), § 56
`LST40036210`.

Zitate:
* **§ 9 Abs 3 Schlussteil**: „Eine Abberufung von Sicherheitsvertrauenspersonen hat zu erfolgen, wenn es die zuständige
  Dienststellenpersonalvertretung, eine (Teil-)Dienststellenversammlung oder mindestens die Hälfte der Bediensteten verlangt.“
* **§ 9 Abs 3**: „haben das Recht, Sicherheitsvertrauenspersonen aus wichtigem Grund mit Bescheid abzuberufen.“
* **§ 9 Abs 3 Z 4**: „gegen die Sicherheitsvertrauensperson rechtskräftig eine Disziplinarstrafe oder eine strafgerichtliche Strafe
  verhängt wurde.“

## Geltungsbeginn

Die Pflicht, auf Verlangen abzuberufen, stand schon in der Vorfassung (seit 1. Mai 2000). Das Recht zur Abberufung aus wichtigem
Grund hat erst die Novelle LGBl. Nr. 5/2010 eingefügt (§ 67 Abs 2, 30. Jänner 2010); davor gibt `rechtAusWichtigemGrund` `none`.

Lesarten:
* Die Zahl der Bediensteten ist die der Dienststelle der Sicherheitsvertrauensperson (Annahme).
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).

## Befunde

* **Ein Verweis genügt für die Sicherheitsvertrauensperson, nicht für das Kommissionsmitglied:** Jede rechtskräftige
  Disziplinarstrafe ist ein wichtiger Grund zur Abberufung (§ 9 Abs 3 Z 4, „Recht“, keine Pflicht), die Mitgliedschaft in der
  Kommission erlischt erst bei einer über den Verweis hinausgehenden Strafe (§ 56 Abs 5 Z 1).

## Nicht modelliert

* Ob im Einzelfall „gröblich“ verstoßen oder ein „unvereinbares Verhalten“ gezeigt wurde (Eingaben `groeblichOderWiederholt`, `unvereinbaresVerhalten`).
* Zuständiges Organ (Landesregierung, Gemeinderat, Verbandsversammlung) und das Verfahren des Bescheids.
-/

-- Modultabelle: § 9 Abs 3 Stmk BSG (Abberufung einer Sicherheitsvertrauensperson) | `pflichtZurAbberufung`, `rechtAusWichtigemGrund`, `disziplinarstrafe_abberufung_und_mitgliedschaft`

namespace AustrianLawLean.StmkBSG.Abberufung

open AustrianLawLean.Grundlagen

/-- § 9 Abs 3 Schlussteil: Muss die Person abberufen werden? `ja`, wenn die Dienststellenpersonalvertretung oder eine
(Teil-)Dienststellenversammlung es verlangt (`organVerlangt`) oder mindestens die Hälfte der Bediensteten. Sonst `offen`: der Satz
ist nur hinreichend. `none` vor dem 1. Mai 2000 und bei unmöglichen Zahlen.

@key 20000224/p9/abs3 -/
def pflichtZurAbberufung (stichtag : Datum) (organVerlangt : Bool) (bedienstete verlangende : Nat) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if bedienstete = 0 || bedienstete < verlangende then none
  else if organVerlangt || decide (bedienstete ≤ 2 * verlangende) then some .ja
  else some .offen

example : pflichtZurAbberufung ⟨2027, 2, 1⟩ false 10 5 = some .ja ∧ pflichtZurAbberufung ⟨2027, 2, 1⟩ false 10 4 = some .offen
    ∧ pflichtZurAbberufung ⟨2027, 2, 1⟩ true 10 0 = some .ja ∧ pflichtZurAbberufung ⟨2027, 2, 1⟩ false 0 0 = none
    ∧ pflichtZurAbberufung ⟨2000, 4, 30⟩ true 10 10 = none := by
  decide

/-- § 9 Abs 3 Z 1 bis 4: Darf aus wichtigem Grund mit Bescheid abberufen werden? `ja`, wenn einer der vier Gründe vorliegt. Sonst
`offen`. `none` vor dem 30. Jänner 2010, dem Tag, ab dem es dieses Recht gibt.

@key 20000224/p9/abs3 -/
def rechtAusWichtigemGrund (stichtag : Datum) (voraussetzungenFehlen : Bool)
    (groeblichOderWiederholt unvereinbaresVerhalten : Wertung.Wertung) (gesundheitlichVerhindert disziplinarOderGerichtsstrafe : Bool) :
    Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2010, 1, 30⟩ then none
  else if voraussetzungenFehlen || groeblichOderWiederholt == .ja || unvereinbaresVerhalten == .ja || gesundheitlichVerhindert
      || disziplinarOderGerichtsstrafe then some .ja
  else some .offen

example : rechtAusWichtigemGrund ⟨2010, 1, 30⟩ true .nein .nein false false = some .ja
    ∧ rechtAusWichtigemGrund ⟨2027, 2, 1⟩ false .ja .nein false false = some .ja
    ∧ rechtAusWichtigemGrund ⟨2027, 2, 1⟩ false .nein .ja false false = some .ja
    ∧ rechtAusWichtigemGrund ⟨2027, 2, 1⟩ false .nein .nein true false = some .ja
    ∧ rechtAusWichtigemGrund ⟨2027, 2, 1⟩ false .nein .nein false true = some .ja
    ∧ rechtAusWichtigemGrund ⟨2027, 2, 1⟩ false .offen .offen false false = some .offen
    ∧ rechtAusWichtigemGrund ⟨2010, 1, 29⟩ true .ja .ja true true = none := by
  decide

/-- Zwei Ergebnisse nebeneinander: Eine Disziplinarstrafe (auch ein Verweis) eröffnet ab 30. Jänner 2010 das Recht zur Abberufung
einer Sicherheitsvertrauensperson; für ein Kommissionsmitglied ohne eine über den Verweis hinausgehende Strafe, ohne Ausscheiden
und ohne Versäumnisse stellt `Kommission.mitgliedschaftErlischt` kein Erlöschen fest (`offen`). -/
theorem disziplinarstrafe_abberufung_und_mitgliedschaft :
    rechtAusWichtigemGrund ⟨2027, 2, 1⟩ false .nein .nein false true = some .ja ∧
    Kommission.mitgliedschaftErlischt ⟨2027, 2, 1⟩ false false 0 = some .offen := by
  decide

end AustrianLawLean.StmkBSG.Abberufung
