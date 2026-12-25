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

/-- § 25 Abs 7: Antrag auf Beisetzung oder Aufbewahrung außerhalb eines Friedhofs. -/
structure Antrag where
  /-- Eigenhändige, unterfertigte Anordnung an eine bestimmte angehörige Person, und diese stimmt zu. -/
  anordnung : Bool
  /-- Eine Teilmenge der Asche wird in einer separaten Urne auf einem Friedhof beigesetzt. -/
  teilAufFriedhof : Bool
  /-- Die Voraussetzungen des § 24 Abs 2 liegen vor. -/
  fall24 : Bool
  /-- Mitnahme beim Zuzug oder Erwerb im Erbweg. -/
  mitgebracht : Bool

/-- § 25 Abs 7: `ja` in den drei Fällen, in denen zu genehmigen ist, sonst `offen` (die Genehmigung ist „nur
    ausnahmsweise“ möglich). -/
def urneAussenW (a : Antrag) : Wertung :=
  if (a.anordnung && a.teilAufFriedhof) || a.fall24 || a.mitgebracht then .ja else .offen

/-- **§ 25 Abs 7:** Die Anordnung genügt nur, wenn ein Teil der Asche auf den Friedhof kommt. -/
theorem teil_auf_friedhof_noetig :
    urneAussenW ⟨true, true, false, false⟩ = .ja ∧ urneAussenW ⟨true, false, false, false⟩ = .offen := by decide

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
    urneAussenW ⟨false, false, true, false⟩ = .ja ∧ urneAussenW ⟨false, false, false, true⟩ = .ja ∧
    urneAussenW ⟨false, true, false, false⟩ = .offen := by decide

end AustrianLawLean.VbgBestG.Bestimmung
