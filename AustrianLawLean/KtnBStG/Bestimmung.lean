/-!
# Kärntner Bestattungsgesetz: Wer bestimmt Art und Ort, Asche nur in Bestattungsanlagen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz (K-BStG), Gesetzesnummer 10000046, Fassung vom 25. Dezember 2026, CC BY 4.0:
§ 13 (`LKT40013037`), § 14 (`LKT40017354`), § 17 (`LKT40009201`), § 23a (`LKT40013042`).

**§ 13 Abs 5:** „Liegt eine ausdrückliche Willenserklärung des Verstorbenen nicht vor und ist sein Wille auch sonst nicht
bestimmbar, steht den Angehörigen im Sinne des § 14 Abs. 3 das Recht zu, die Bestattungsart und den Bestattungsort zu
bestimmen. Dieses Recht kommt den Angehörigen in der in § 14 Abs. 3 zweiter Satz bestimmten Reihenfolge zu“, den später
Genannten nur, „wenn die vorher Genannten nicht geschäftsfähig sind oder wenn sie dieses Recht nicht ausüben“.

**§ 17 Abs 1:** „Die Bestattung oder Beisetzung einer Leiche oder von Leichenasche darf nur in einer Bestattungsanlage
erfolgen.“ Abs 2: „Bestattungsanlagen sind: Friedhöfe, Urnenstätten und Sonderbestattungsanlagen.“ Sonderbestattungsanlagen
dienen „ausschließlich der Bestattung von Leichen oder der Beisetzung oder Verwahrung von Leichenasche von Angehörigen eines
bestimmten, begrenzten Personenkreises“; ihre Errichtung braucht die Bewilligung des Bürgermeisters (§ 20).

**§ 14 Abs 3:** Die Verpflichtungen treffen Ehegatten oder Partner vor den Verwandten, „die volljährigen Nachkommen dem Alter
nach vor den Vorfahren“ und die Verwandten in gerader Linie „vor den volljährigen nach dem Alter gereihten Geschwistern“.

**§ 23a Abs 2a:** „Falls der Verstorbene nicht eine gegenteilige Willenserklärung abgegeben hat, darf auf Verlangen eines
Angehörigen im Sinne des § 14 Abs. 3 erster Satz“ eine kleine symbolische Menge entnommen werden; insgesamt nur eine kleine
Teilmenge, „die weniger als die Hälfte der Aschenmenge betragen muss“.

**Befund:** Unter mehreren Kindern hat das älteste Vorrang (`ktn_das_aelteste`). Die Urne darf nur in einer
Bestattungsanlage sein, nicht einfach daheim (`garten_ohne_anlage`).

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung ausgewertet; wer ohne Landesregel entscheidet, siehe `Bestattung.Uebersicht`.

## Nicht modelliert

* Ob eine Urne in einer Familienanlage daheim aufbewahrt werden kann, hängt an der Bewilligung des Bürgermeisters (§ 20);
  die Bewilligung selbst ist nicht modelliert. Verwahrung ist nur in Sonderbestattungsanlagen (§ 17 Abs 5) genannt.
* Ausfolgung der Urne (§ 23a Abs 3), Überführung (§ 16), Friedhofsordnung (§ 26).
* Eine feste Höchstfrist und eine Zahl zur Ruhezeit nennt das Gesetz nicht (Negativbefund; § 26 Abs 4 legt nur die
  Benützungsdauer fest).
-/

-- Modultabelle: §§ 13 Abs 5, 17 Kärntner Bestattungsgesetz (Bestimmungsrecht, Asche nur in Bestattungsanlagen) | `garten_ohne_anlage`

namespace AustrianLawLean.KtnBStG.Bestimmung

/-- Die Angehörigen in der Reihenfolge des § 14 Abs 3 zweiter Satz. -/
inductive Stufe where
  | ehegatteOderPartner
  | volljaehrigeNachkommen
  | vorfahren
  | volljaehrigeGeschwister
  deriving DecidableEq, Repr

def reihenfolge : List Stufe :=
  [.ehegatteOderPartner, .volljaehrigeNachkommen, .vorfahren, .volljaehrigeGeschwister]

/-- § 13 Abs 5: die erste Stufe, die vorhanden, geschäftsfähig ist und ihr Recht ausübt. `none`: keine; wer dann
    bestimmt, regelt § 13 nicht. -/
def bestimmt (vorhanden : Stufe → Bool) : Option Stufe := reihenfolge.find? vorhanden

/-- Ort, an dem eine Urne beigesetzt oder verwahrt werden soll. -/
inductive Ort where
  | friedhof
  | urnenstaette
  /-- Sonderbestattungsanlage mit Bewilligung des Bürgermeisters. -/
  | sonderbestattungsanlage
  /-- Sonst: Wohnung, Garten, Natur. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 2: Nur in einer Bestattungsanlage. -/
def ortStehtNichtEntgegen : Ort → Bool
  | .sonst => false
  | _ => true

/-- § 14 Abs 3: Unter mehreren Kindern oder Geschwistern geht das an Jahren älteste vor; `alterTage`: Alter in Tagen. -/
def aeltestes (alterTage : List Nat) : Option Nat := alterTage.max?

/-- § 23a Abs 2a: Teilasche: ohne gegenteilige Willenserklärung, auf Verlangen eines Angehörigen, insgesamt weniger als die
    Hälfte der Asche. `entnommen` und `gesamt` in Gramm. -/
def teilascheZulaessig (gegenteil angehoerig : Bool) (entnommen gesamt : Nat) : Bool :=
  !gegenteil && angehoerig && decide (2 * entnommen < gesamt)

/-- **§ 14 Abs 3:** Das älteste geht vor. -/
theorem ktn_das_aelteste :
    aeltestes [9000, 12000, 11000] = some 12000 ∧ aeltestes [] = none := by decide

/-- **§ 23a Abs 2a:** Weniger als die Hälfte, nicht gegen den Willen, nur auf Verlangen eines Angehörigen. -/
theorem ktn_teilasche :
    teilascheZulaessig false true 999 2000 = true ∧ teilascheZulaessig false true 1000 2000 = false ∧
    teilascheZulaessig true true 1 2000 = false ∧ teilascheZulaessig false false 1 2000 = false := by decide

/-- **§ 17 Abs 1:** Wohnung und Garten sind keine Bestattungsanlage. -/
theorem garten_ohne_anlage : ortStehtNichtEntgegen .sonst = false := rfl

/-- **§ 13 Abs 5:** Die Stufen kommen in der Reihenfolge des § 14 Abs 3 zum Zug. -/
theorem ktn_reihenfolge :
    bestimmt (fun _ => true) = some .ehegatteOderPartner ∧
    bestimmt (fun s => s != .ehegatteOderPartner) = some .volljaehrigeNachkommen ∧
    bestimmt (fun s => s == .vorfahren || s == .volljaehrigeGeschwister) = some .vorfahren ∧
    bestimmt (fun s => s == .volljaehrigeGeschwister) = some .volljaehrigeGeschwister ∧
    reihenfolge = [.ehegatteOderPartner, .volljaehrigeNachkommen, .vorfahren, .volljaehrigeGeschwister] := by decide

/-- **§ 17 Abs 2:** Friedhof, Urnenstätte und Sonderbestattungsanlage sind Bestattungsanlagen. -/
theorem ktn_bestattungsanlagen :
    ortStehtNichtEntgegen .friedhof = true ∧ ortStehtNichtEntgegen .urnenstaette = true ∧
    ortStehtNichtEntgegen .sonderbestattungsanlage = true := by decide

end AustrianLawLean.KtnBStG.Bestimmung
