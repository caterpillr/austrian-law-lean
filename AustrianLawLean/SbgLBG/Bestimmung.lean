import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Wer bestimmt Art und Ort, Urne außerhalb des Friedhofs

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 25. Dezember 2026,
CC BY 4.0: § 15 (`LSB40020416`), § 21 (`LSB40010907`), § 21a (`LSB40010908`), § 19 (`LSB12005880`) und die Salzburger Leichen- und Bestattungsverordnung, Gesetzesnummer 20000376, § 2 (`LSB40006521`).

**§ 15 Abs 1:** „Liegt eine ausdrückliche Willenserklärung des Verstorbenen nicht vor und ist sein Wille auch sonst nicht
eindeutig erkennbar, steht dem Ehegatten oder eingetragenen Partner, den großjährigen Kindern, den Eltern und den
Geschwistern des Verstorbenen das Recht zu, die Bestattungsart zu bestimmen“, den später Genannten nur, wenn die vorher
Genannten „nicht vorhanden oder geschäftsunfähig sind oder wenn sie dieses Recht nicht ausüben“. Abs 2: Kommt unter mehreren
Berechtigten desselben Rangs „innerhalb von vier Tagen nach Eintritt des Todes“ kein Einvernehmen zustande, stellt der
Bürgermeister die Bestattungsart fest. Abs 3: „Auf die Bestimmung des Bestattungsortes finden die Abs. 1 und 2 sinngemäß
Anwendung.“

**§ 21 Abs 3:** „Mit Bewilligung des Bürgermeisters kann die die Asche enthaltende Urne auch außerhalb eines Friedhofes,
eines Urnenhaines oder einer Urnenhalle beigesetzt bzw. verwahrt werden. Die Bewilligung darf nur erteilt werden, wenn die
beabsichtigte Beisetzungs- bzw. Verwahrungsart nicht gegen den öffentlichen Anstand verstößt.“

**§ 21 Abs 2:** „Anderen Personen, insbesondere Angehörigen des Verstorbenen, darf die Urne außer in den Fällen des Abs. 3 nur
zur Beisetzung im Ausland ausgefolgt werden.“

**§ 21a Abs 2:** „Außerhalb eines Friedhofes darf die Asche nicht verstreut, jedoch mit Bewilligung des Bürgermeisters in einen
festen Gegenstand eingebracht werden.“

**§ 2 Abs 5 der Verordnung:** „Die Mindestruhefrist für Erdgräber beträgt zehn Jahre.“

**Befund:** Außerhalb eines Friedhofs darf die Asche nicht verstreut werden (`sbg_kein_verstreuen_aussen`), und Angehörige
bekommen die Urne nur mit Bewilligung oder fürs Ausland (`sbg_ausfolgung`).

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung ausgewertet; wer ohne Landesregel entscheidet, siehe `Bestattung.Uebersicht`.

## Nicht modelliert

* Die Bewilligung nach § 21a Abs 2 für feste Gegenstände, die Ausgrabung. Die Überführung (§ 22) steht in `SbgLBG/Ueberfuehrung.lean`.
* Eine Teilmenge der Asche regeln Gesetz und Verordnung nicht (Negativbefund).
-/

-- Modultabelle: §§ 15, 21 Abs 3 Salzburger Leichen- und Bestattungsgesetz (Bestimmungsrecht, Urne außerhalb) | `uneinig_buergermeister`

namespace AustrianLawLean.SbgLBG.Bestimmung

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- Die Gruppen des § 15 Abs 1 in der Reihenfolge des Gesetzes. -/
inductive Gruppe where
  | ehegatteOderPartner
  | grossjaehrigeKinder
  | eltern
  | geschwister
  deriving DecidableEq, Repr

def rangfolge : List Gruppe := [.ehegatteOderPartner, .grossjaehrigeKinder, .eltern, .geschwister]

inductive Ergebnis where
  | gruppe (g : Gruppe)
  /-- Feststellung durch Bescheid des Bürgermeisters (Abs 2). -/
  | buergermeister
  /-- Niemand aus Abs 1; § 15 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2: `vorhanden` nennt die vorhandenen, geschäftsfähigen und ihr Recht ausübenden Gruppen; `einig` ist
    das Einvernehmen mehrerer desselben Rangs binnen vier Tagen (bei nur einer Person `true`). -/
def bestimmung (vorhanden : Gruppe → Bool) (einig : Bool) : Ergebnis :=
  match rangfolge.find? vorhanden with
  | some g => if einig then .gruppe g else .buergermeister
  | none => .nichtGeregelt

/-- § 21 Abs 3: Darf die Bewilligung erteilt werden? `nein` bei Verstoß gegen den öffentlichen Anstand, sonst Ermessen
    („kann“): `offen`. -/
def urneBewilligungW (verstoesst : Wertung) : Wertung :=
  if verstoesst = .ja then .nein else .offen

/-- § 21a Abs 1 und 2: Steht das Verstreuen dem Gesetz nicht entgegen? Nur auf einer dafür vorgesehenen Friedhofsfläche. -/
def verstreuenStehtNichtEntgegen (vorgeseheneFriedhofsflaeche : Bool) : Bool := vorgeseheneFriedhofsflaeche

/-- § 21 Abs 2 und 3: Darf die Urne an Angehörige ausgefolgt werden? -/
def ausfolgungStehtNichtEntgegen (bewilligung auslandsBeisetzung : Bool) : Bool := bewilligung || auslandsBeisetzung

/-- § 2 Abs 5 der Salzburger Leichen- und Bestattungsverordnung: Mindestruhefrist der Erdgräber in Jahren. -/
def ruhejahreErdgrab : Nat := 10

/-- **§ 2 Abs 5 der Verordnung:** Erdgräber haben mindestens zehn Jahre Ruhefrist. -/
theorem sbg_ruhejahre_erdgrab : ruhejahreErdgrab = 10 := rfl

/-- **§ 21a Abs 2:** Außerhalb vorgesehener Friedhofsflächen kein Verstreuen. -/
theorem sbg_kein_verstreuen_aussen :
    verstreuenStehtNichtEntgegen false = false ∧ verstreuenStehtNichtEntgegen true = true := by decide

/-- **§ 21 Abs 2:** Ausfolgung an Angehörige nur mit Bewilligung oder zur Beisetzung im Ausland. -/
theorem sbg_ausfolgung :
    ausfolgungStehtNichtEntgegen false false = false ∧ ausfolgungStehtNichtEntgegen true false = true ∧
    ausfolgungStehtNichtEntgegen false true = true := by decide

/-- **§ 15 Abs 2:** Ohne Einvernehmen entscheidet der Bürgermeister. -/
theorem uneinig_buergermeister : bestimmung (fun g => g == .grossjaehrigeKinder) false = .buergermeister := by decide

/-- **§ 15 Abs 1:** Die Gruppen kommen in der Reihenfolge des Gesetzes zum Zug. -/
theorem sbg_reihenfolge :
    bestimmung (fun _ => true) true = .gruppe .ehegatteOderPartner ∧
    bestimmung (fun g => g != .ehegatteOderPartner) true = .gruppe .grossjaehrigeKinder ∧
    bestimmung (fun g => g == .eltern || g == .geschwister) true = .gruppe .eltern ∧
    bestimmung (fun g => g == .geschwister) true = .gruppe .geschwister ∧
    bestimmung (fun _ => false) true = .nichtGeregelt ∧
    rangfolge = [.ehegatteOderPartner, .grossjaehrigeKinder, .eltern, .geschwister] := by decide

/-- **§ 21 Abs 3:** Bei Verstoß gegen den Anstand keine Bewilligung, sonst Ermessen. -/
theorem sbg_urne_ermessen :
    urneBewilligungW .ja = .nein ∧ urneBewilligungW .nein = .offen ∧ urneBewilligungW .offen = .offen := by decide

end AustrianLawLean.SbgLBG.Bestimmung
