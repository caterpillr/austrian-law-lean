import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bestattungsgesetz: Wer bestimmt Art und Ort, Urne außerhalb eines Friedhofs

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Bestattungsgesetz (Vorarlberg), Gesetzesnummer 20000387, Fassung vom 25. Dezember 2026, CC BY 4.0: § 3
(`LVB40005450`), § 25 (`LVB40005467`).

**§ 3 Abs 2:** „Sofern keine Anordnung des Verstorbenen vorliegt oder die Befolgung einer solchen Anordnung nicht
durchführbar oder zumutbar ist, obliegt den Angehörigen insbesonders die Festlegung der Bestattungsart und des
Bestattungsortes“. Abs 6: Die Reihenfolge ist Ehegatte, eingetragener Partner, Lebensgefährte, „den Nachkommen vor den
Vorfahren, und zwar nach dem Grad der Verwandtschaft, und schließlich den Geschwistern“; bei gleichem Verhältnis „der an
Jahren älteste Verwandte“. „Die Rechte nach Abs. 1 bis 3 stehen nur den Angehörigen zu, die rechtzeitig der Verpflichtung
nach Abs. 1 nachkommen oder nachgekommen sind.“

**§ 25 Abs 7:** „Die Beisetzung oder Aufbewahrung einer Urne außerhalb eines Friedhofes ist nur ausnahmsweise zulässig und
bedarf der Genehmigung des Bürgermeisters der Gemeinde, in der die Urne beigesetzt oder aufbewahrt werden soll. Die
Genehmigung ist unverzüglich zu erteilen, wenn“ der Verstorbene die Überlassung der Asche an einen bestimmten Angehörigen
eigenhändig schriftlich angeordnet und unterfertigt hat und dieser zustimmt (dann muss eine Teilmenge der Asche in einer
separaten Urne auf einem Friedhof beigesetzt werden), wenn die Voraussetzungen des § 24 Abs 2 vorliegen oder wenn die
Person wegen Verlegung des Hauptwohnsitzes nach Vorarlberg eine Urne mitnimmt (ebenso beim Erwerb im Erbweg).

**§ 25 Abs 4:** „Falls der Verstorbene nicht eine gegenteilige Anordnung getroffen hat, kann auf Verlangen des Ehegatten, des
eingetragenen Partners, des Lebensgefährten, eines Kindes oder eines Elternteiles“ eine kleine Teilmenge entnommen werden.

**§ 3 Abs 6** (Alter): „so hat den Verpflichtungen nach diesem Gesetz der an Jahren älteste Verwandte nachzukommen.“

**Befund:** Die Urne daheim ist nur ausnahmsweise möglich; auf Anordnung bekommt sie nur eine angehörige Person, und ein Teil
der Asche muss auf den Friedhof (`teil_auf_friedhof_noetig`).

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung ausgewertet; wer ohne Landesregel entscheidet, siehe `Bestattung.Uebersicht`.

## Nicht modelliert

* Die Voraussetzungen des § 24 Abs 2 (lit b), Urnenbeschaffenheit und Ausfolgung (§ 25 Abs 3, 6) und die Überführung (§ 20)
  stehen in `VbgBestG/Leiche.lean`.
* Eine Mindestzeit vor der Bestattung und eine Zahl zur Ruhezeit nennt das Gesetz nicht (Negativbefund; § 31 Abs 2 lit e
  lässt die Friedhofsordnung die Mindestruhezeit festlegen).
-/

-- Modultabelle: §§ 3 Abs 2 und 6, 25 Abs 7 Vorarlberger Bestattungsgesetz (Bestimmungsrecht, Urne außerhalb) | `teil_auf_friedhof_noetig`

namespace AustrianLawLean.VbgBestG.Bestimmung

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- Die Angehörigen in der Reihenfolge des § 3 Abs 6. -/
inductive Angehoeriger where
  | ehegatte
  | partner
  | lebensgefaehrte
  | nachkomme
  | vorfahre
  | geschwister
  deriving DecidableEq, Repr

def reihenfolge : List Angehoeriger := [.ehegatte, .partner, .lebensgefaehrte, .nachkomme, .vorfahre, .geschwister]

/-- § 3 Abs 2 und 6: die erste Person der Reihenfolge, die rechtzeitig für die Bestattung sorgt. -/
def bestimmt (sorgtRechtzeitig : Angehoeriger → Bool) : Option Angehoeriger := reihenfolge.find? sorgtRechtzeitig

/-- § 3 Abs 2: Gilt die Anordnung der verstorbenen Person? Sonst legen die Angehörigen fest. `zumutbar`: durchführbar und
    zumutbar. -/
def willeGiltW (anordnung : Bool) (zumutbar : Wertung) : Wertung := und (ofBool anordnung) zumutbar

/-- § 3 Abs 6: Unter mehreren gleich Verwandten hat der an Jahren älteste nachzukommen. `alterTage`: Alter in Tagen. -/
def aeltestes (alterTage : List Nat) : Option Nat := alterTage.max?

/-- § 25 Abs 4: Wer die Teilasche verlangen kann (Ehegatte, Partner, Lebensgefährte, Kind, Elternteil), nur ohne
    gegenteilige Anordnung. `ersterGrad`: Die nachkommende Person ist ein Kind, die vorfahrende ein Elternteil (§ 3 Abs 6
    fasst alle Nachkommen und Vorfahren zusammen, § 25 Abs 4 nennt nur Kind und Elternteil). -/
def teilascheZulaessig (gegenteil ersterGrad : Bool) : Angehoeriger → Bool
  | .ehegatte | .partner | .lebensgefaehrte => !gegenteil
  | .nachkomme | .vorfahre => !gegenteil && ersterGrad
  | .geschwister => false

/-- § 25 Abs 7: Antrag auf Beisetzung oder Aufbewahrung außerhalb eines Friedhofs. -/
structure Antrag where
  /-- Eigenhändig schriftlich angeordnet und unterfertigt. -/
  anordnung : Bool
  /-- Die bestimmte Person ist Angehörige oder Angehöriger nach § 3 Abs 6. -/
  angehoerig : Bool
  /-- Diese Person stimmt zu. -/
  zustimmung : Bool
  /-- Eine Teilmenge der Asche wird in einer separaten Urne auf einem Friedhof beigesetzt. -/
  teilAufFriedhof : Bool
  /-- Die Voraussetzungen des § 24 Abs 2 liegen vor. -/
  fall24 : Bool
  /-- Mitnahme beim Zuzug oder Erwerb im Erbweg. -/
  mitgebracht : Bool

/-- § 25 Abs 7: `ja` in den drei Fällen, in denen zu genehmigen ist, sonst `offen` (die Genehmigung ist „nur
    ausnahmsweise“ möglich). -/
def urneAussenW (a : Antrag) : Wertung :=
  if (a.anordnung && a.angehoerig && a.zustimmung && a.teilAufFriedhof) || a.fall24 || a.mitgebracht then .ja else .offen

/-- **§ 25 Abs 7 lit a:** Alle vier Voraussetzungen sind nötig. -/
theorem teil_auf_friedhof_noetig :
    urneAussenW ⟨true, true, true, true, false, false⟩ = .ja ∧
    urneAussenW ⟨true, true, true, false, false, false⟩ = .offen ∧
    urneAussenW ⟨true, true, false, true, false, false⟩ = .offen ∧
    urneAussenW ⟨true, false, true, true, false, false⟩ = .offen ∧
    urneAussenW ⟨false, true, true, true, false, false⟩ = .offen := by decide

/-- **§ 3 Abs 2 und 6:** Eine unzumutbare Anordnung gilt nicht; unter Gleichen geht das älteste vor. -/
theorem vbg_wille_und_alter :
    willeGiltW true .ja = .ja ∧ willeGiltW true .nein = .nein ∧ willeGiltW false .ja = .nein ∧
    willeGiltW true .offen = .offen ∧ aeltestes [100, 300, 200] = some 300 ∧ aeltestes [] = none := by decide

/-- **§ 25 Abs 4:** Ehegatte, Partner, Lebensgefährte, Kinder und Eltern können die Teilasche verlangen, Enkel, Großeltern
    und Geschwister nicht; nie gegen den Willen. -/
theorem vbg_teilasche :
    teilascheZulaessig false false .ehegatte = true ∧ teilascheZulaessig false false .partner = true ∧
    teilascheZulaessig false false .lebensgefaehrte = true ∧ teilascheZulaessig false true .nachkomme = true ∧
    teilascheZulaessig false true .vorfahre = true ∧ teilascheZulaessig false false .nachkomme = false ∧
    teilascheZulaessig false false .vorfahre = false ∧ teilascheZulaessig false true .geschwister = false ∧
    teilascheZulaessig true true .ehegatte = false ∧ teilascheZulaessig true true .nachkomme = false := by decide

/-- **§ 3 Abs 6:** Die Angehörigen kommen in der Reihenfolge des Gesetzes zum Zug. -/
theorem vbg_reihenfolge :
    bestimmt (fun _ => true) = some .ehegatte ∧
    bestimmt (fun a => a != .ehegatte) = some .partner ∧
    bestimmt (fun a => a != .ehegatte && a != .partner) = some .lebensgefaehrte ∧
    bestimmt (fun a => a == .nachkomme || a == .vorfahre) = some .nachkomme ∧
    bestimmt (fun a => a == .vorfahre || a == .geschwister) = some .vorfahre ∧
    reihenfolge = [.ehegatte, .partner, .lebensgefaehrte, .nachkomme, .vorfahre, .geschwister] := by decide

/-- **§ 25 Abs 7 lit b und c:** Jeder der beiden Fälle genügt für sich. -/
theorem vbg_urne_faelle :
    urneAussenW ⟨false, false, false, false, true, false⟩ = .ja ∧
    urneAussenW ⟨false, false, false, false, false, true⟩ = .ja ∧
    urneAussenW ⟨false, false, false, true, false, false⟩ = .offen := by decide

end AustrianLawLean.VbgBestG.Bestimmung
